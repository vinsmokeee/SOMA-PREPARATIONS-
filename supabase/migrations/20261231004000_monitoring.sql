-- Production readiness phase 5 (7 Dec 2026): monitoring and alerts, no paid service.
--  * app_errors: server errors (Next.js onRequestError) and browser CSP reports. Only the page path (no query
--    string), the error type/message (cut to 500 characters) and a fingerprint are kept; no headers, cookies, IPs
--    or user ids. Kept 30 days. A flood guard keeps at most 300 rows per 10 minutes.
--  * system_health(): one cheap check of database, AI queue, scheduled jobs, error rate and database size. Used by
--    /api/health (for a free uptime monitor) and by system_alerts_check() which notifies super admins.
--  * Settings `monitoring.config` (thresholds). Additive only. Undo: drop the new objects and the cron job.

insert into public.app_settings (key, value, is_public)
values ('monitoring.config', '{"errors_per_hour": 20, "ai_failures_per_hour": 5, "queue_stuck_minutes": 30, "db_size_warn_mb": 6000}'::jsonb, false)
on conflict (key) do nothing;

create table if not exists public.app_errors (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  source text not null check (source in ('server', 'csp')),
  route text,
  method text,
  route_type text,
  digest text,
  message text,
  fingerprint text not null
);
create index if not exists app_errors_created_idx on public.app_errors (created_at desc);
create index if not exists app_errors_fp_idx on public.app_errors (fingerprint, created_at desc);
alter table public.app_errors enable row level security;
revoke all on table public.app_errors from anon, authenticated;

create or replace function public.monitoring_config()
returns jsonb language sql stable security definer set search_path = '' as $$
  select '{"errors_per_hour": 20, "ai_failures_per_hour": 5, "queue_stuck_minutes": 30, "db_size_warn_mb": 6000}'::jsonb
    || coalesce((select value from public.app_settings where key = 'monitoring.config'), '{}'::jsonb)
$$;

-- Server only. Returns false when the row was dropped by the flood guard or bad input.
create or replace function public.log_app_error(_source text, _route text, _method text, _route_type text, _digest text, _message text)
returns boolean language plpgsql security definer set search_path = '' as $$
declare _r text := left(split_part(coalesce(_route, ''), '?', 1), 200); _m text := left(coalesce(_message, ''), 500);
begin
  if _source not in ('server', 'csp') then return false; end if;
  if (select count(*) from public.app_errors where created_at > now() - interval '10 minutes') >= 300 then return false; end if;
  insert into public.app_errors (source, route, method, route_type, digest, message, fingerprint)
  values (_source, nullif(_r, ''), left(_method, 10), left(_route_type, 20), left(_digest, 100), nullif(_m, ''),
          md5(_source || '|' || coalesce(nullif(_r, ''), '-') || '|' || left(regexp_replace(_m, '[0-9a-f-]{8,}|[0-9]+', '#', 'g'), 120)));
  return true;
end;
$$;

-- Helper: scheduled job health (the cron schema exists only on the live database).
create or replace function public.monitoring_cron_problems()
returns text[] language plpgsql stable security definer set search_path = '' as $$
declare _p text[] := '{}'; _n int; _last timestamptz;
begin
  if to_regclass('cron.job_run_details') is null then return _p; end if;
  execute $q$select count(*) from cron.job_run_details where status = 'failed' and start_time > now() - interval '1 hour'$q$ into _n;
  if _n > 0 then _p := array_append(_p, 'scheduled_job_failed'::text); end if;
  execute $q$select max(d.start_time) from cron.job_run_details d join cron.job j using (jobid) where j.jobname = 'soma-ai-worker' and d.status = 'succeeded'$q$ into _last;
  if exists (select 1 from pg_catalog.pg_namespace where nspname = 'cron') and (_last is null or _last < now() - interval '10 minutes') then
    _p := array_append(_p, 'ai_worker_not_running'::text);
  end if;
  execute $q$select max(d.start_time) from cron.job_run_details d join cron.job j using (jobid) where j.jobname = 'soma-current-affairs' and d.status = 'succeeded'$q$ into _last;
  if _last is null or _last < now() - interval '4 hours' then _p := array_append(_p, 'news_job_not_running'::text); end if;
  return _p;
end;
$$;

-- One health check. Problems are short codes (see docs/MONITORING.md).
create or replace function public.system_health()
returns jsonb language plpgsql stable security definer set search_path = '' as $$
declare _c jsonb := public.monitoring_config(); _l jsonb := public.ai_limits(); _p text[] := '{}';
  _errors int; _failed int; _stuck int; _size_mb int; _stuck_min int;
begin
  _stuck_min := (_c ->> 'queue_stuck_minutes')::int;
  if coalesce((_l ->> 'paused')::boolean, false) then _p := array_append(_p, 'ai_paused'::text); end if;
  select count(*) into _stuck from public.evaluations
  where method = 'ai_feedback' and status = 'queued' and assigned_at < now() - make_interval(mins => _stuck_min)
    and (next_attempt_at is null or next_attempt_at < now() - make_interval(mins => 15));
  select _stuck + count(*) into _stuck from public.attempt_answers
  where transcript_status = 'reading' and transcript_started_at is null
    and coalesce(transcript_next_at, saved_at) < now() - make_interval(mins => _stuck_min);
  if _stuck > 0 and not coalesce((_l ->> 'paused')::boolean, false) then _p := array_append(_p, 'ai_queue_stuck'::text); end if;
  select count(*) into _failed from public.ai_jobs where created_at > now() - interval '1 hour' and status = 'failed';
  if _failed >= (_c ->> 'ai_failures_per_hour')::int then _p := array_append(_p, 'ai_failures_high'::text); end if;
  select count(*) into _errors from public.app_errors where created_at > now() - interval '1 hour' and source = 'server';
  if _errors >= (_c ->> 'errors_per_hour')::int then _p := array_append(_p, 'server_errors_high'::text); end if;
  _size_mb := (pg_database_size(current_database()) / 1048576)::int;
  if _size_mb >= (_c ->> 'db_size_warn_mb')::int then _p := array_append(_p, 'database_size_high'::text); end if;
  _p := _p || public.monitoring_cron_problems();
  return jsonb_build_object('ok', cardinality(_p) = 0, 'problems', to_jsonb(_p), 'checked_at', now(),
    'details', jsonb_build_object('server_errors_last_hour', _errors, 'ai_failures_last_hour', _failed,
      'ai_waiting_too_long', _stuck, 'database_mb', _size_mb));
end;
$$;

-- Run by the scheduler every 15 minutes: notify super admins once per problem per Bhutan day; daily cleanup.
create or replace function public.system_alerts_check()
returns jsonb language plpgsql security definer set search_path = '' as $$
declare _h jsonb := public.system_health(); _code text; _u uuid; _day text := to_char(now() at time zone 'Asia/Thimphu', 'YYYY-MM-DD');
  _text jsonb := '{
    "ai_paused": "AI marking is paused. Students'' requests wait in the queue. See Admin > Written-answer evaluation > Settings.",
    "ai_queue_stuck": "Some AI marking requests have waited more than 30 minutes. Check Admin > Written-answer evaluation.",
    "ai_failures_high": "Many AI requests failed in the last hour. Check Admin > Status and the AI account.",
    "server_errors_high": "Many website errors in the last hour. See Admin > Status > Recent errors.",
    "database_size_high": "The database is getting big. Check the plan before it reaches its limit.",
    "scheduled_job_failed": "A scheduled job failed in the last hour (AI worker, news or cleanup).",
    "ai_worker_not_running": "The AI worker has not run for 10 minutes, so AI marking may not start.",
    "news_job_not_running": "The current-affairs job has not run for 4 hours."
  }'::jsonb;
begin
  for _code in select jsonb_array_elements_text(_h -> 'problems') loop
    for _u in select distinct user_id from public.user_roles where role = 'super_admin' loop
      perform public.notify(_u, 'system', 'Website alert: ' || replace(_code, '_', ' '),
        coalesce(_text ->> _code, _code), '/admin/status', 'alert-' || _code || '-' || _day, true);
    end loop;
  end loop;
  delete from public.app_errors where created_at < now() - interval '30 days';
  return _h;
end;
$$;

-- Staff view of recent errors (Admin > Status).
create or replace function public.app_errors_summary(_days int default 7)
returns jsonb language plpgsql stable security definer set search_path = '' as $$
begin
  if not ((select public.has_permission('settings.manage')) or (select public.has_permission('reports.view'))) then
    raise exception 'Missing permission' using errcode = '42501';
  end if;
  return jsonb_build_object(
    'last_hour', (select count(*) from public.app_errors where created_at > now() - interval '1 hour'),
    'groups', coalesce((select jsonb_agg(g order by g.last_seen desc) from (
      select fingerprint, source, max(route) route, max(route_type) route_type, max(message) message, max(digest) digest,
             count(*) n, max(created_at) last_seen
      from public.app_errors where created_at > now() - make_interval(days => _days)
      group by fingerprint, source order by max(created_at) desc limit 30) g), '[]'::jsonb));
end;
$$;

-- Cleanup of the scheduler's own run log, which grows by about 1,500 rows a day (AI worker every minute).
create or replace function public.monitoring_cron_cleanup()
returns int language plpgsql security definer set search_path = '' as $$
declare _n int := 0;
begin
  if to_regclass('cron.job_run_details') is null then return 0; end if;
  execute $q$delete from cron.job_run_details where end_time < now() - interval '7 days'$q$;
  get diagnostics _n = row_count;
  return _n;
end;
$$;

revoke all on function public.monitoring_config(), public.log_app_error(text, text, text, text, text, text),
  public.monitoring_cron_problems(), public.system_health(), public.system_alerts_check(), public.app_errors_summary(int),
  public.monitoring_cron_cleanup() from public, anon, authenticated;
grant execute on function public.monitoring_config(), public.log_app_error(text, text, text, text, text, text),
  public.monitoring_cron_problems(), public.system_health(), public.system_alerts_check(), public.monitoring_cron_cleanup()
  to service_role;
grant execute on function public.app_errors_summary(int) to authenticated, service_role;

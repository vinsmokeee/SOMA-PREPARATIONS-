-- Production readiness phase 6 (7 Dec 2026): off-site backup record and alert.
-- The nightly backup job (scripts/backup/backup.sh + verify.sh, GitHub Action in the private backup repository)
-- calls record_backup() after the restore drill. system_health() reports `backup_missing` when the last good
-- backup is older than 36 hours (only after the first backup has run). Additive. Undo: drop table/function and
-- re-run the phase 5 versions of system_health / system_alerts_check from 20261231004000_monitoring.sql.

create table if not exists public.backup_runs (
  id bigint generated always as identity primary key,
  finished_at timestamptz not null default now(),
  ok boolean not null,
  tables int,
  table_rows bigint,
  files int,
  size_bytes bigint,
  note text
);
create index if not exists backup_runs_finished_idx on public.backup_runs (finished_at desc);
alter table public.backup_runs enable row level security;
revoke all on table public.backup_runs from anon, authenticated;

create or replace function public.record_backup(_ok boolean, _tables int, _rows bigint, _files int, _size bigint, _note text default null)
returns void language sql security definer set search_path = '' as $$
  insert into public.backup_runs (ok, tables, table_rows, files, size_bytes, note) values (_ok, _tables, _rows, _files, _size, left(_note, 300));
  delete from public.backup_runs where finished_at < now() - interval '180 days';
$$;

create or replace function public.backup_status()
returns jsonb language plpgsql stable security definer set search_path = '' as $$
begin
  if not ((select public.has_permission('settings.manage')) or (select public.has_permission('reports.view'))) then
    raise exception 'Missing permission' using errcode = '42501';
  end if;
  return coalesce((select to_jsonb(b) from (select finished_at, ok, tables, table_rows, files, size_bytes, note
    from public.backup_runs order by finished_at desc limit 1) b), '{}'::jsonb)
    || jsonb_build_object('last_ok_at', (select max(finished_at) from public.backup_runs where ok));
end;
$$;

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
  -- Off-site backup (phase 6): once the first backup has run, a missing one for 36 hours is a problem.
  if exists (select 1 from public.backup_runs) and not exists (
    select 1 from public.backup_runs where ok and finished_at > now() - interval '36 hours') then
    _p := array_append(_p, 'backup_missing'::text);
  end if;
  return jsonb_build_object('ok', cardinality(_p) = 0, 'problems', to_jsonb(_p), 'checked_at', now(),
    'details', jsonb_build_object('server_errors_last_hour', _errors, 'ai_failures_last_hour', _failed,
      'ai_waiting_too_long', _stuck, 'database_mb', _size_mb));
end;
$$;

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
    "news_job_not_running": "The current-affairs job has not run for 4 hours.",
    "backup_missing": "No successful off-site backup in the last 36 hours. Check the backup repository on GitHub (Actions tab)."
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

revoke all on function public.record_backup(boolean, int, bigint, int, bigint, text), public.backup_status() from public, anon, authenticated;
grant execute on function public.record_backup(boolean, int, bigint, int, bigint, text) to service_role;
grant execute on function public.backup_status() to authenticated, service_role;

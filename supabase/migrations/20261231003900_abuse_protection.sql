-- Production readiness phase 4 (6 Dec 2026): abuse and bot protection.
--  * Rate limits stored in the database (no new paid service). The server asks `rate_limit_check` before sign-in,
--    sign-up, password reset, device e-mail, contact form, coupon check and order creation. Keys are hashes (no
--    e-mail addresses or IPs are stored). Starts in LOG mode (setting abuse.config): it records what it WOULD
--    block but blocks nothing; switch to "enforce" after a few days of reading the log.
--  * Per-student daily AI spending limit (founder, 6 Dec 2026: use per-student, not only the global budget).
-- Additive only. Undo: scripts/me/session-tools/prod/undo/phase4_before.sql.

insert into public.app_settings (key, value, is_public)
values ('abuse.config', '{"mode": "log"}'::jsonb, false)
on conflict (key) do nothing;

create table if not exists public.rate_limit_hits (
  id bigint generated always as identity primary key,
  key text not null,
  hit_at timestamptz not null default now()
);
create index if not exists rate_limit_hits_key_idx on public.rate_limit_hits (key, hit_at desc);
create index if not exists rate_limit_hits_at_idx on public.rate_limit_hits (hit_at);

create table if not exists public.abuse_events (
  id bigint generated always as identity primary key,
  rule text not null,
  mode text not null,
  blocked boolean not null,
  created_at timestamptz not null default now()
);
create index if not exists abuse_events_at_idx on public.abuse_events (created_at desc);

alter table public.rate_limit_hits enable row level security;
alter table public.abuse_events enable row level security;
revoke all on table public.rate_limit_hits, public.abuse_events from anon, authenticated;

create or replace function public.abuse_mode()
returns text language sql stable security definer set search_path = '' as $$
  select case when (select value ->> 'mode' from public.app_settings where key = 'abuse.config') = 'enforce' then 'enforce' else 'log' end
$$;

-- Checks and (unless _record is false) records one hit. Never blocks in log mode.
-- Returns {allowed, over, mode, retry_after}. A blocked attempt is not recorded, so a wait always ends.
create or replace function public.rate_limit_check(_rule text, _key text, _limit int, _window_seconds int, _record boolean default true)
returns jsonb language plpgsql security definer set search_path = '' as $$
declare _mode text := public.abuse_mode(); _n int; _oldest timestamptz; _over boolean; _wait int := 0;
begin
  if _key is null or length(_key) > 200 or _limit < 1 or _window_seconds < 1 then
    return jsonb_build_object('allowed', true, 'over', false, 'mode', _mode, 'retry_after', 0);
  end if;
  perform pg_advisory_xact_lock(hashtextextended('rl:' || _key, 0));
  select count(*), min(hit_at) into _n, _oldest from public.rate_limit_hits
  where key = _key and hit_at > now() - make_interval(secs => _window_seconds);
  _over := _n >= _limit;
  if _over then
    _wait := greatest(1, ceil(extract(epoch from (_oldest + make_interval(secs => _window_seconds) - now())))::int);
    insert into public.abuse_events (rule, mode, blocked) values (left(_rule, 60), _mode, _mode = 'enforce');
  elsif _record then
    insert into public.rate_limit_hits (key) values (_key);
  end if;
  return jsonb_build_object('allowed', not (_over and _mode = 'enforce'), 'over', _over, 'mode', _mode, 'retry_after', _wait);
end;
$$;

-- Records a hit without checking (failed sign-ins are recorded after they happen).
create or replace function public.rate_limit_record(_key text)
returns void language sql security definer set search_path = '' as $$
  insert into public.rate_limit_hits (key) select _key where _key is not null and length(_key) <= 200
$$;

-- Daily housekeeping (called by the scheduler): hits older than 2 days and events older than 30 days.
create or replace function public.abuse_cleanup()
returns jsonb language plpgsql security definer set search_path = '' as $$
declare _a int; _b int;
begin
  delete from public.rate_limit_hits where hit_at < now() - interval '2 days';
  get diagnostics _a = row_count;
  delete from public.abuse_events where created_at < now() - interval '30 days';
  get diagnostics _b = row_count;
  return jsonb_build_object('hits', _a, 'events', _b);
end;
$$;

-- Admin summary: what the rules blocked or would have blocked.
create or replace function public.abuse_summary(_days int default 7)
returns jsonb language plpgsql stable security definer set search_path = '' as $$
begin
  if not ((select public.has_permission('settings.manage')) or (select public.has_permission('reports.view'))) then
    raise exception 'Missing permission' using errcode = '42501';
  end if;
  return jsonb_build_object('mode', public.abuse_mode(),
    'rules', coalesce((select jsonb_agg(jsonb_build_object('rule', rule, 'events', n, 'blocked', b) order by n desc)
      from (select rule, count(*) n, count(*) filter (where blocked) b from public.abuse_events
            where created_at > now() - make_interval(days => _days) group by rule) x), '[]'::jsonb));
end;
$$;

revoke all on function public.abuse_mode(), public.rate_limit_check(text, text, int, int, boolean), public.rate_limit_record(text),
  public.abuse_cleanup(), public.abuse_summary(int) from public, anon, authenticated;
grant execute on function public.abuse_mode(), public.rate_limit_check(text, text, int, int, boolean), public.rate_limit_record(text),
  public.abuse_cleanup() to service_role;
grant execute on function public.abuse_summary(int) to authenticated, service_role;

-- Per-student daily AI spending limit.
update public.app_settings set value = '{"per_student_daily_usd": 0.5}'::jsonb || value where key = 'ai.limits';

create or replace function public.ai_limits()
returns jsonb language sql stable security definer set search_path = '' as $$
  select jsonb_build_object('per_student_daily', 15, 'per_student_daily_usd', 0.5, 'per_active_student_usd', 0.35, 'min_daily_usd', 5,
    'max_concurrent', 6, 'max_attempts', 3, 'input_usd_per_mtok', 4, 'output_usd_per_mtok', 20, 'unknown_job_usd', 0.05, 'paused', false)
    || coalesce((select value from public.app_settings where key = 'ai.limits'), '{}'::jsonb)
$$;

create or replace function public.ai_student_spend_today(_user uuid)
returns numeric language sql stable security definer set search_path = '' as $$
  with l as (select public.ai_limits() v)
  select coalesce(sum(case
      when j.input_tokens is not null or j.output_tokens is not null then
        coalesce(j.input_tokens, 0) * (l.v ->> 'input_usd_per_mtok')::numeric / 1e6
        + coalesce(j.output_tokens, 0) * (l.v ->> 'output_usd_per_mtok')::numeric / 1e6
      when j.status = 'running' or j.error_message like 'abandoned%' then (l.v ->> 'unknown_job_usd')::numeric
      else 0 end), 0)::numeric(12, 4)
  from public.ai_jobs j cross join l
  where j.requested_by = _user and j.created_at >= public.ai_day_start() and j.kind in ('answer_transcription', 'answer_feedback')
$$;
revoke all on function public.ai_student_spend_today(uuid) from public, anon, authenticated;
grant execute on function public.ai_student_spend_today(uuid) to service_role;

create or replace function public.ai_gate(_user uuid, _kind text)
returns jsonb language plpgsql stable security definer set search_path = '' as $$
declare _l jsonb := public.ai_limits(); _day timestamptz := public.ai_day_start(); _n int;
begin
  if coalesce((_l ->> 'paused')::boolean, false) then
    return jsonb_build_object('reason', 'paused', 'next_at', null);
  end if;
  if _kind = 'evaluation' then
    select count(*) into _n from public.evaluations
    where requested_by = _user and method = 'ai_feedback' and status in ('in_progress', 'completed') and started_at >= _day;
    if _n >= (_l ->> 'per_student_daily')::int then
      return jsonb_build_object('reason', 'daily_limit', 'next_at', _day + interval '1 day');
    end if;
  end if;
  -- One student cannot use more than their share of the day's AI money (counts every kind of AI work).
  if public.ai_student_spend_today(_user) >= (_l ->> 'per_student_daily_usd')::numeric then
    return jsonb_build_object('reason', 'student_spend', 'next_at', _day + interval '1 day');
  end if;
  if public.ai_spend_today() >= public.ai_daily_cap_usd() then
    return jsonb_build_object('reason', 'spend_cap', 'next_at', _day + interval '1 day');
  end if;
  if public.ai_running_now() >= (_l ->> 'max_concurrent')::int then
    return jsonb_build_object('reason', 'busy', 'next_at', now() + interval '1 minute');
  end if;
  return null;
end;
$$;

create or replace function public.request_improved_answer(_evaluation_id uuid)
returns boolean language plpgsql security definer set search_path = '' as $$
declare _ev public.evaluations%rowtype; _g jsonb;
begin
  if auth.uid() is null then raise exception 'EVALUATION_NOT_FOUND' using errcode = 'P0002'; end if;
  perform pg_advisory_xact_lock(hashtextextended('soma-ai-user:' || auth.uid()::text, 0));
  select * into _ev from public.evaluations where id = _evaluation_id for update;
  if _ev.id is null or not public.owns_answer(_ev.answer_id) then
    raise exception 'EVALUATION_NOT_FOUND' using errcode = 'P0002';
  end if;
  if _ev.status <> 'completed' or _ev.method <> 'ai_feedback' then raise exception 'NOT_READY' using errcode = 'P0001'; end if;
  if _ev.details ? 'improved_answer' then return false; end if;
  if _ev.improved_requested_at is not null and _ev.improved_requested_at > now() - interval '5 minutes' then return false; end if;
  -- Paused, over today's budget or over this student's daily share: nothing is charged, try again later.
  _g := public.ai_gate(auth.uid(), 'improved');
  if _g is not null and _g ->> 'reason' in ('paused', 'spend_cap', 'student_spend') then
    raise exception 'AI_BUSY' using errcode = 'P0001';
  end if;
  if not exists (select 1 from public.ai_allowance_uses where evaluation_id = _evaluation_id and kind = 'improved_answer') then
    if (public.my_evaluation_allowance() ->> 'remaining')::int <= 0 then
      raise exception 'NO_EVALUATIONS_LEFT' using errcode = 'P0001';
    end if;
    insert into public.ai_allowance_uses (user_id, kind, answer_id, evaluation_id)
    values (auth.uid(), 'improved_answer', _ev.answer_id, _evaluation_id);
  end if;
  update public.evaluations set improved_requested_at = now() where id = _evaluation_id;
  return true;
end;
$$;

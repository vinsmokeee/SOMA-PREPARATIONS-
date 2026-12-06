-- Production readiness phase 3 (6 Dec 2026): AI reliability and cost protection.
--  * No double charge: one lock per student around every allowance check, and the answer row is locked
--    while a handwriting reading starts, so double clicks and parallel tabs charge once.
--  * A queue: requests are stored first and only then "claimed" by the server. A claim checks
--    the pause switch, the per-student daily limit (evaluations), the daily spending cap for all students
--    and how many AI calls are running at once. If a limit is reached the request waits (not lost, not
--    charged) and the scheduler runs it later.
--  * Recovery: work stuck for more than 10 minutes is put back in the queue; after 3 tries it fails and
--    the student's allowance is given back (failed evaluations never count; a paid re-read is refunded).
--  * Provider problems (credit exhausted, key rejected) pause the queue and alert the super admins.
-- Additive only: new columns (nullable or constant defaults), new functions, replaced functions keep their
-- signatures and behaviour for the student. Undo: scripts/me/session-tools/prod/undo/phase3_before.sql.

-- 1. Settings (changeable in admin: Written-answer evaluation > Settings).
insert into public.app_settings (key, value, is_public)
values ('ai.limits', jsonb_build_object(
  'per_student_daily', 15,          -- AI evaluations a student can start per day (Bhutan time)
  'per_active_student_usd', 0.35,   -- daily AI budget per active ME Premium student
  'min_daily_usd', 5,               -- the daily budget is never below this
  'max_concurrent', 6,              -- AI calls for students running at the same time
  'max_attempts', 3,                -- tries before a job finally fails (and is refunded)
  'input_usd_per_mtok', 4, 'output_usd_per_mtok', 20, 'unknown_job_usd', 0.05,
  'paused', false, 'pause_reason', null, 'paused_at', null), false)
on conflict (key) do nothing;

create or replace function public.ai_limits()
returns jsonb language sql stable security definer set search_path = '' as $$
  select jsonb_build_object('per_student_daily', 15, 'per_active_student_usd', 0.35, 'min_daily_usd', 5, 'max_concurrent', 6,
    'max_attempts', 3, 'input_usd_per_mtok', 4, 'output_usd_per_mtok', 20, 'unknown_job_usd', 0.05, 'paused', false)
    || coalesce((select value from public.app_settings where key = 'ai.limits'), '{}'::jsonb)
$$;
revoke all on function public.ai_limits() from public, anon, authenticated;

-- 2. Queue columns. The old rule "an AI evaluation without an AI job must be queued, failed or withdrawn" silently
-- blocked the "in progress" step, so running work could not be told apart from waiting work (found 6 Dec 2026).
-- "In progress" is now allowed too; completed evaluations still need their AI job.
alter table public.evaluations drop constraint if exists evaluations_ai_job_check;
alter table public.evaluations add constraint evaluations_ai_job_check
  check (method <> 'ai_feedback' or ai_job_id is not null or status in ('queued', 'in_progress', 'failed', 'withdrawn'));
alter table public.evaluations
  add column if not exists attempts smallint not null default 0,
  add column if not exists started_at timestamptz,
  add column if not exists next_attempt_at timestamptz,
  add column if not exists queue_reason text;
alter table public.attempt_answers
  add column if not exists transcript_started_at timestamptz,
  add column if not exists transcript_attempts smallint not null default 0,
  add column if not exists transcript_next_at timestamptz,
  add column if not exists transcript_charge_id uuid;
create index if not exists evaluations_ai_queue_idx on public.evaluations (status, next_attempt_at)
  where method = 'ai_feedback' and status in ('queued', 'in_progress');
create index if not exists attempt_answers_reading_idx on public.attempt_answers (transcript_started_at)
  where transcript_status = 'reading';

-- 3. Helpers.
create or replace function public.ai_day_start()
returns timestamptz language sql stable set search_path = '' as $$
  select (date_trunc('day', now() at time zone 'Asia/Thimphu')) at time zone 'Asia/Thimphu'
$$;

-- Estimated AI spend today for student work (handwriting reading, marking, improved answers).
create or replace function public.ai_spend_today()
returns numeric language sql stable security definer set search_path = '' as $$
  with l as (select public.ai_limits() v)
  select coalesce(sum(case
      when j.input_tokens is not null or j.output_tokens is not null then
        coalesce(j.input_tokens, 0) * (l.v ->> 'input_usd_per_mtok')::numeric / 1e6
        + coalesce(j.output_tokens, 0) * (l.v ->> 'output_usd_per_mtok')::numeric / 1e6
      when j.status = 'running' or j.error_message like 'abandoned%' then (l.v ->> 'unknown_job_usd')::numeric
      else 0 end), 0)::numeric(12, 4)
  from public.ai_jobs j cross join l
  where j.created_at >= public.ai_day_start() and j.kind in ('answer_transcription', 'answer_feedback')
$$;

-- Daily budget: per active ME Premium student, never below the minimum.
create or replace function public.ai_daily_cap_usd()
returns numeric language sql stable security definer set search_path = '' as $$
  with l as (select public.ai_limits() v),
  n as (select count(distinct e.user_id) c from public.entitlements e join public.packages p on p.id = e.package_id
        where e.revoked_at is null and e.status = 'active' and p.includes_me and e.starts_at <= now()
          and (e.ends_at is null or e.ends_at > now()))
  select greatest((l.v ->> 'min_daily_usd')::numeric, (l.v ->> 'per_active_student_usd')::numeric * n.c)::numeric(12, 2) from l, n
$$;

create or replace function public.ai_running_now()
returns int language sql stable security definer set search_path = '' as $$
  select ((select count(*) from public.evaluations where method = 'ai_feedback' and status = 'in_progress'
             and started_at > now() - interval '10 minutes')
        + (select count(*) from public.attempt_answers where transcript_status = 'reading'
             and transcript_started_at > now() - interval '10 minutes'))::int
$$;

-- Why a new AI call may not start now (null = it may). _user is the student, _kind 'evaluation' or 'transcription'.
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
  if public.ai_spend_today() >= public.ai_daily_cap_usd() then
    return jsonb_build_object('reason', 'spend_cap', 'next_at', _day + interval '1 day');
  end if;
  if public.ai_running_now() >= (_l ->> 'max_concurrent')::int then
    return jsonb_build_object('reason', 'busy', 'next_at', now() + interval '1 minute');
  end if;
  return null;
end;
$$;

-- Pause / resume the queue (pause also alerts every super admin once a day).
create or replace function public.ai_pause(_reason text)
returns void language plpgsql security definer set search_path = '' as $$
declare _u uuid;
begin
  update public.app_settings
  set value = value || jsonb_build_object('paused', true, 'pause_reason', left(_reason, 300), 'paused_at', now())
  where key = 'ai.limits' and not coalesce((value ->> 'paused')::boolean, false);
  if found then
    for _u in select distinct user_id from public.user_roles where role = 'super_admin' loop
      perform public.notify(_u, 'system', 'AI marking is paused',
        'AI work for students stopped: ' || left(_reason, 300) || '. Requests are kept in the queue. Fix the cause, then switch AI back on in Admin > Written-answer evaluation > Settings.',
        '/admin/evaluations?tab=settings', 'ai-paused-' || to_char(now() at time zone 'Asia/Thimphu', 'YYYY-MM-DD'), true);
    end loop;
  end if;
end;
$$;

-- 4. Claims (server only). The global lock makes the concurrency and budget checks exact.
create or replace function public.ai_claim_evaluation(_id uuid)
returns jsonb language plpgsql security definer set search_path = '' as $$
declare _ev public.evaluations%rowtype; _g jsonb;
begin
  perform pg_advisory_xact_lock(hashtextextended('soma-ai-claim', 0));
  select * into _ev from public.evaluations where id = _id for update;
  if _ev.id is null or _ev.method <> 'ai_feedback' or _ev.status <> 'queued' then
    return jsonb_build_object('ok', false, 'reason', 'not_queued');
  end if;
  if _ev.next_attempt_at is not null and _ev.next_attempt_at > now() then
    return jsonb_build_object('ok', false, 'reason', 'later');
  end if;
  _g := public.ai_gate(_ev.requested_by, 'evaluation');
  if _g is not null then
    update public.evaluations set next_attempt_at = (_g ->> 'next_at')::timestamptz, queue_reason = _g ->> 'reason' where id = _id;
    return jsonb_build_object('ok', false, 'reason', _g ->> 'reason');
  end if;
  update public.evaluations
  set status = 'in_progress', started_at = now(), attempts = attempts + 1, next_attempt_at = null, queue_reason = null
  where id = _id;
  return jsonb_build_object('ok', true, 'attempt', _ev.attempts + 1);
end;
$$;

create or replace function public.ai_claim_transcription(_answer_id uuid)
returns jsonb language plpgsql security definer set search_path = '' as $$
declare _aa public.attempt_answers%rowtype; _owner uuid; _g jsonb; _paths text[];
begin
  perform pg_advisory_xact_lock(hashtextextended('soma-ai-claim', 0));
  select * into _aa from public.attempt_answers where id = _answer_id for update;
  if _aa.id is null or _aa.transcript_status is distinct from 'reading' or _aa.transcript_started_at is not null then
    return jsonb_build_object('ok', false, 'reason', 'not_queued');
  end if;
  if _aa.transcript_next_at is not null and _aa.transcript_next_at > now() then
    return jsonb_build_object('ok', false, 'reason', 'later');
  end if;
  select user_id into _owner from public.exam_attempts where id = _aa.attempt_id;
  _g := public.ai_gate(_owner, 'transcription');
  if _g is not null then
    update public.attempt_answers set transcript_next_at = (_g ->> 'next_at')::timestamptz,
      transcript_notes = jsonb_build_object('queued', _g ->> 'reason')
    where id = _answer_id;
    return jsonb_build_object('ok', false, 'reason', _g ->> 'reason');
  end if;
  select array_agg(storage_path order by position) into _paths from public.answer_pages where answer_id = _answer_id;
  if _paths is null then
    update public.attempt_answers set transcript_status = 'failed', transcript_notes = jsonb_build_object('message', 'Upload your answer pages again, then read them.')
    where id = _answer_id;
    if _aa.transcript_charge_id is not null then delete from public.ai_allowance_uses where id = _aa.transcript_charge_id; end if;
    return jsonb_build_object('ok', false, 'reason', 'no_pages');
  end if;
  update public.attempt_answers
  set transcript_started_at = now(), transcript_attempts = transcript_attempts + 1, transcript_next_at = null
  where id = _answer_id;
  return jsonb_build_object('ok', true, 'paths', to_jsonb(_paths), 'attempt', _aa.transcript_attempts + 1);
end;
$$;

-- 5. Releases after a failure (server only): back to the queue with a growing wait, or finally failed (refunded).
-- _pause: a provider problem that needs the founder (credit exhausted, key rejected): the queue pauses and
-- this try is not counted.
create or replace function public.ai_release_evaluation(_id uuid, _error text, _retry boolean, _pause text default null)
returns text language plpgsql security definer set search_path = '' as $$
declare _ev public.evaluations%rowtype; _max int := (public.ai_limits() ->> 'max_attempts')::int;
begin
  select * into _ev from public.evaluations where id = _id for update;
  if _ev.id is null or _ev.status <> 'in_progress' then return 'ignored'; end if;
  if _pause is not null then
    perform public.ai_pause(_pause);
    update public.evaluations set status = 'queued', started_at = null, attempts = greatest(attempts - 1, 0),
      next_attempt_at = null, queue_reason = 'paused' where id = _id;
    return 'queued';
  end if;
  if _retry and _ev.attempts < _max then
    update public.evaluations set status = 'queued', started_at = null,
      next_attempt_at = now() + make_interval(mins => power(2, _ev.attempts)::int), queue_reason = 'retry' where id = _id;
    return 'queued';
  end if;
  -- Failed evaluations do not count towards the allowance (my_evaluation_allowance), so this is the refund.
  update public.evaluations set status = 'failed', error_message = left(coalesce(_error, 'The evaluation could not be completed. You can try again.'), 500),
    completed_at = now(), queue_reason = null, next_attempt_at = null where id = _id;
  return 'failed';
end;
$$;

create or replace function public.ai_release_transcription(_answer_id uuid, _error text, _retry boolean, _pause text default null)
returns text language plpgsql security definer set search_path = '' as $$
declare _aa public.attempt_answers%rowtype; _max int := (public.ai_limits() ->> 'max_attempts')::int;
begin
  select * into _aa from public.attempt_answers where id = _answer_id for update;
  if _aa.id is null or _aa.transcript_status is distinct from 'reading' then return 'ignored'; end if;
  if _pause is not null then
    perform public.ai_pause(_pause);
    update public.attempt_answers set transcript_started_at = null, transcript_attempts = greatest(transcript_attempts - 1, 0),
      transcript_next_at = null, transcript_notes = jsonb_build_object('queued', 'paused') where id = _answer_id;
    return 'queued';
  end if;
  if _retry and _aa.transcript_attempts < _max then
    update public.attempt_answers set transcript_started_at = null,
      transcript_next_at = now() + make_interval(mins => power(2, _aa.transcript_attempts)::int),
      transcript_notes = jsonb_build_object('queued', 'retry') where id = _answer_id;
    return 'queued';
  end if;
  update public.attempt_answers set transcript_status = 'failed', transcript_next_at = null,
    transcript_notes = jsonb_build_object('message', left(coalesce(_error, 'Your handwriting could not be read right now. Please try again in a minute.'), 500))
  where id = _answer_id;
  -- A re-read that used an AI evaluation is given back.
  if _aa.transcript_charge_id is not null then delete from public.ai_allowance_uses where id = _aa.transcript_charge_id; end if;
  return 'failed';
end;
$$;

-- 6. Recovery of work left behind by a crash or timeout (run by the scheduler every minute).
create or replace function public.ai_recover_stale()
returns jsonb language plpgsql security definer set search_path = '' as $$
declare _jobs int; _ev int := 0; _tr int := 0; _r record; _max int := (public.ai_limits() ->> 'max_attempts')::int;
begin
  update public.ai_jobs set status = 'failed', completed_at = now(), error_message = 'abandoned: no result within 15 minutes'
  where status = 'running' and kind in ('answer_transcription', 'answer_feedback') and created_at < now() - interval '15 minutes';
  get diagnostics _jobs = row_count;
  for _r in select id, attempts from public.evaluations
            where method = 'ai_feedback' and status = 'in_progress' and coalesce(started_at, assigned_at) < now() - interval '10 minutes'
            for update skip locked loop
    if _r.attempts >= _max then
      update public.evaluations set status = 'failed', completed_at = now(), queue_reason = null,
        error_message = 'The evaluation could not be completed. You can try again.' where id = _r.id;
    else
      update public.evaluations set status = 'queued', started_at = null, next_attempt_at = null, queue_reason = 'retry' where id = _r.id;
    end if;
    _ev := _ev + 1;
  end loop;
  for _r in select id from public.attempt_answers
            where transcript_status = 'reading' and transcript_started_at < now() - interval '10 minutes'
            for update skip locked loop
    perform public.ai_release_transcription(_r.id, null, true);
    _tr := _tr + 1;
  end loop;
  return jsonb_build_object('jobs', _jobs, 'evaluations', _ev, 'transcriptions', _tr);
end;
$$;

-- Work that can start now (oldest first). Empty while paused.
create or replace function public.ai_due_work(_limit int default 10)
returns jsonb language sql stable security definer set search_path = '' as $$
  select case when coalesce((public.ai_limits() ->> 'paused')::boolean, false) then '[]'::jsonb else coalesce((
    select jsonb_agg(jsonb_build_object('kind', kind, 'id', id) order by t) from (
      (select 'evaluation' kind, id, assigned_at t from public.evaluations
       where method = 'ai_feedback' and status = 'queued' and (next_attempt_at is null or next_attempt_at <= now())
       order by assigned_at limit _limit)
      union all
      (select 'transcription', id, coalesce(transcript_next_at, saved_at) from public.attempt_answers
       where transcript_status = 'reading' and transcript_started_at is null and (transcript_next_at is null or transcript_next_at <= now())
       order by saved_at limit _limit)
    ) x), '[]'::jsonb) end
$$;

-- Cheap check for the scheduler: is there anything for the worker to do?
create or replace function public.ai_work_pending()
returns boolean language sql stable security definer set search_path = '' as $$
  select jsonb_array_length(public.ai_due_work(1)) > 0
$$;

-- Admin view of the queue and spending.
create or replace function public.ai_status()
returns jsonb language plpgsql stable security definer set search_path = '' as $$
begin
  if not ((select public.has_permission('evaluations.assign')) or (select public.has_permission('reports.view'))) then
    raise exception 'Missing permission' using errcode = '42501';
  end if;
  return jsonb_build_object(
    'limits', public.ai_limits(), 'spend_today', public.ai_spend_today(), 'cap_today', public.ai_daily_cap_usd(),
    'running', public.ai_running_now(),
    'queued', (select count(*) from public.evaluations where method = 'ai_feedback' and status = 'queued')
            + (select count(*) from public.attempt_answers where transcript_status = 'reading' and transcript_started_at is null),
    'oldest_queued_at', least(
      (select min(assigned_at) from public.evaluations where method = 'ai_feedback' and status = 'queued'),
      (select min(saved_at) from public.attempt_answers where transcript_status = 'reading' and transcript_started_at is null)));
end;
$$;

revoke all on function public.ai_day_start(), public.ai_spend_today(), public.ai_daily_cap_usd(), public.ai_running_now(),
  public.ai_gate(uuid, text), public.ai_pause(text), public.ai_claim_evaluation(uuid), public.ai_claim_transcription(uuid),
  public.ai_release_evaluation(uuid, text, boolean, text), public.ai_release_transcription(uuid, text, boolean, text),
  public.ai_recover_stale(), public.ai_due_work(int), public.ai_work_pending(), public.ai_status() from public, anon, authenticated;
grant execute on function public.ai_limits(), public.ai_day_start(), public.ai_spend_today(), public.ai_daily_cap_usd(), public.ai_running_now(),
  public.ai_gate(uuid, text), public.ai_pause(text), public.ai_claim_evaluation(uuid), public.ai_claim_transcription(uuid),
  public.ai_release_evaluation(uuid, text, boolean, text), public.ai_release_transcription(uuid, text, boolean, text),
  public.ai_recover_stale(), public.ai_due_work(int), public.ai_work_pending() to service_role;
grant execute on function public.ai_status() to authenticated, service_role;

-- 7. Student requests: one lock per student around the allowance check.
create or replace function public.begin_transcription(_answer_id uuid)
returns jsonb language plpgsql security definer set search_path = '' as $$
declare _aa public.attempt_answers%rowtype; _owner uuid; _paths text[]; _reads int; _done int; _free int; _charge uuid;
begin
  if auth.uid() is null then raise exception 'ANSWER_NOT_FOUND' using errcode = 'P0002'; end if;
  perform pg_advisory_xact_lock(hashtextextended('soma-ai-user:' || auth.uid()::text, 0));
  select aa.* into _aa from public.attempt_answers aa where aa.id = _answer_id for update;
  select a.user_id into _owner from public.exam_attempts a where a.id = _aa.attempt_id;
  if _aa.id is null or _owner is distinct from auth.uid() then
    raise exception 'ANSWER_NOT_FOUND' using errcode = 'P0002';
  end if;
  if public.question_not_chosen(_aa.attempt_id, _aa.exam_question_id) then
    raise exception 'QUESTION_NOT_CHOSEN' using errcode = 'P0001';
  end if;
  if exists (select 1 from public.evaluations ev where ev.answer_id = _answer_id and ev.status in ('queued', 'in_progress', 'completed')) then
    raise exception 'ANSWER_LOCKED' using errcode = 'P0001';
  end if;
  if _aa.transcript_status = 'reading' then raise exception 'ALREADY_READING' using errcode = 'P0001'; end if;
  select array_agg(storage_path order by position) into _paths from public.answer_pages where answer_id = _answer_id;
  if _paths is null then raise exception 'NO_PAGES' using errcode = 'P0001'; end if;
  -- Cost guard: at most 30 handwriting reads per student per day.
  select count(*) into _reads from public.ai_jobs where requested_by = auth.uid() and kind = 'answer_transcription'
    and created_at > now() - interval '1 day';
  if _reads >= 30 then raise exception 'RATE_LIMIT' using errcode = 'P0001'; end if;
  -- The first reading and a few re-reads of an answer are free; further re-reads use one AI evaluation.
  _free := coalesce((public.evaluation_config() ->> 'free_rereads')::int, 2);
  _done := public.answer_reads(_answer_id);
  if _done > _free then
    if (public.my_evaluation_allowance() ->> 'remaining')::int <= 0 then
      raise exception 'NO_REREADS_LEFT' using errcode = 'P0001';
    end if;
    insert into public.ai_allowance_uses (user_id, kind, answer_id) values (auth.uid(), 'reread', _answer_id) returning id into _charge;
  end if;
  update public.attempt_answers
  set transcript_status = 'reading', transcript_started_at = null, transcript_attempts = 0, transcript_next_at = null,
      transcript_charge_id = _charge, transcript_notes = null
  where id = _answer_id;
  return jsonb_build_object('answer_id', _answer_id, 'paths', to_jsonb(_paths), 'charge_id', _charge);
end;
$$;

create or replace function public.request_answer_evaluation(_answer_id uuid)
returns uuid language plpgsql security definer set search_path = '' as $$
declare
  _aa public.attempt_answers%rowtype;
  _a public.exam_attempts%rowtype;
  _q public.questions%rowtype;
  _allow jsonb;
  _id uuid;
begin
  if auth.uid() is null then raise exception 'ANSWER_NOT_FOUND' using errcode = 'P0002'; end if;
  perform pg_advisory_xact_lock(hashtextextended('soma-ai-user:' || auth.uid()::text, 0));
  select * into _aa from public.attempt_answers where id = _answer_id;
  select * into _a from public.exam_attempts where id = _aa.attempt_id;
  if _aa.id is null or _a.user_id is distinct from auth.uid() then
    raise exception 'ANSWER_NOT_FOUND' using errcode = 'P0002';
  end if;
  if public.question_not_chosen(_aa.attempt_id, _aa.exam_question_id) then
    raise exception 'QUESTION_NOT_CHOSEN' using errcode = 'P0001';
  end if;
  perform public.close_if_expired(_a.id);
  select * into _a from public.exam_attempts where id = _aa.attempt_id;
  if _a.status = 'in_progress' then raise exception 'SUBMIT_FIRST' using errcode = 'P0001'; end if;
  select q.* into _q from public.exam_questions eq join public.questions q on q.id = eq.question_id where eq.id = _aa.exam_question_id;
  if _q.question_type = 'mcq' then raise exception 'INVALID_ANSWER_TYPE' using errcode = 'P0001'; end if;
  if _aa.answer_mode = 'handwritten' and _aa.transcript_status <> 'confirmed' then
    raise exception 'CONFIRM_TRANSCRIPT_FIRST' using errcode = 'P0001';
  end if;
  if coalesce(btrim(_aa.text_answer), '') = '' then raise exception 'EMPTY_ANSWER' using errcode = 'P0001'; end if;
  select id into _id from public.evaluations where answer_id = _answer_id and method = 'ai_feedback'
    and status in ('queued', 'in_progress', 'completed');
  if _id is not null then return _id; end if;   -- idempotent
  _allow := public.my_evaluation_allowance();
  if (_allow ->> 'remaining')::int <= 0 then raise exception 'NO_EVALUATIONS_LEFT' using errcode = 'P0001'; end if;
  begin
    insert into public.evaluations (answer_id, method, status, max_score, requested_by)
    values (_answer_id, 'ai_feedback', 'queued', coalesce((select marks from public.exam_questions where id = _aa.exam_question_id), _q.marks), auth.uid())
    returning id into _id;
  exception when unique_violation then
    select id into _id from public.evaluations where answer_id = _answer_id and method = 'ai_feedback'
      and status in ('queued', 'in_progress', 'completed');
  end;
  return _id;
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
  -- Paused or over today's budget: nothing is charged, the student tries again later.
  _g := public.ai_gate(auth.uid(), 'improved');
  if _g is not null and _g ->> 'reason' in ('paused', 'spend_cap') then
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

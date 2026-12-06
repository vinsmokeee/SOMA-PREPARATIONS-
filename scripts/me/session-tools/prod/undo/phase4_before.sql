-- Live definitions before production phase 4 (6 Dec 2026). Run to undo the AI parts; the new tables can stay.
-- ai_gate
CREATE OR REPLACE FUNCTION public.ai_gate(_user uuid, _kind text)
 RETURNS jsonb
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO ''
AS $function$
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
$function$;

-- ai_limits
CREATE OR REPLACE FUNCTION public.ai_limits()
 RETURNS jsonb
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO ''
AS $function$
  select jsonb_build_object('per_student_daily', 15, 'per_active_student_usd', 0.35, 'min_daily_usd', 5, 'max_concurrent', 6,
    'max_attempts', 3, 'input_usd_per_mtok', 4, 'output_usd_per_mtok', 20, 'unknown_job_usd', 0.05, 'paused', false)
    || coalesce((select value from public.app_settings where key = 'ai.limits'), '{}'::jsonb)
$function$;

-- request_improved_answer
CREATE OR REPLACE FUNCTION public.request_improved_answer(_evaluation_id uuid)
 RETURNS boolean
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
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
$function$;

-- Fairer AI marking limits (founder, 15 Dec 2026: "go").
-- 1. A submitted examination is marked in full: once one of its answers has started marking today, the student's own daily
--    limits no longer hold back the rest (ai_claim_evaluation). Before, a mock could stop half-marked until midnight.
-- 2. The "15 a day" count is lifted to 200 (the most the admin page allows) and one student's daily AI money share is raised
--    from US$0.50 to US$1 (about two full mocks a day). The 100 markings per package are unchanged: they cap the cost.
-- 3. my_ai_limit_reached(): true when the student's own daily limit would hold a new answer, so the mock screen can say so.

-- The checks every student shares (pause, whole-platform budget, 6 at a time), without the personal ones.
create or replace function public.ai_gate_global()
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
declare _l jsonb := public.ai_limits(); _day timestamptz := public.ai_day_start();
begin
  if coalesce((_l ->> 'paused')::boolean, false) then
    return jsonb_build_object('reason', 'paused', 'next_at', null);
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
revoke all on function public.ai_gate_global() from public, anon, authenticated;

CREATE OR REPLACE FUNCTION public.ai_claim_evaluation(_id uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare _ev public.evaluations%rowtype; _g jsonb; _att uuid;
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
  -- Finish what was started (founder, 15 Dec 2026): once one answer of a submitted examination has started marking today,
  -- the rest of that examination is not held by the student's own daily limits. The pause, the whole-platform budget and
  -- the 6-at-a-time limit still apply.
  if _g is not null and _g ->> 'reason' in ('daily_limit', 'student_spend') then
    select aa.attempt_id into _att from public.attempt_answers aa where aa.id = _ev.answer_id;
    if exists (select 1 from public.evaluations s join public.attempt_answers sa on sa.id = s.answer_id
               where sa.attempt_id = _att and s.id <> _ev.id and s.method = 'ai_feedback'
                 and s.status in ('in_progress', 'completed') and s.started_at >= public.ai_day_start()) then
      _g := public.ai_gate_global();
    end if;
  end if;
  if _g is not null then
    update public.evaluations set next_attempt_at = (_g ->> 'next_at')::timestamptz, queue_reason = _g ->> 'reason' where id = _id;
    return jsonb_build_object('ok', false, 'reason', _g ->> 'reason');
  end if;
  update public.evaluations
  set status = 'in_progress', started_at = now(), attempts = attempts + 1, next_attempt_at = null, queue_reason = null
  where id = _id;
  return jsonb_build_object('ok', true, 'attempt', _ev.attempts + 1);
end;
$function$;

create or replace function public.my_ai_limit_reached()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select auth.uid() is not null and coalesce(public.ai_gate(auth.uid(), 'evaluation') ->> 'reason', '') in ('daily_limit', 'student_spend');
$$;
revoke all on function public.my_ai_limit_reached() from public, anon;
grant execute on function public.my_ai_limit_reached() to authenticated;

insert into public.app_settings (key, value) values ('ai.limits', '{"per_student_daily": 200, "per_student_daily_usd": 1}')
on conflict (key) do update set value = public.app_settings.value || excluded.value;

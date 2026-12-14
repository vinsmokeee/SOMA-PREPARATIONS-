-- Automatic marking when a student submits (founder, 14 Dec 2026: "As soon as the exam is submitted, give a loading sign
-- ... saying Evaluating your answers. And after that show them the total marks of that whole paper.").
--
-- 1. start_attempt_marking(attempt): run AS THE STUDENT by the results page. Puts every written answer of the attempt that
--    is ready (typed text, or handwritten text the student has confirmed) and has no evaluation yet in the AI queue, through
--    request_answer_evaluation, so every existing rule still holds: own attempt, submitted, question chosen, not empty,
--    allowance (stops at the first NO_EVALUATIONS_LEFT), one evaluation per answer. Failed evaluations are NOT retried
--    automatically (the student keeps the "Try again" button). Uses the same AI markings as pressing Evaluate.
-- 2. attempt_score_summary: two more states so the page can say what is happening:
--      to_check  handwritten answer whose text the student has not confirmed yet (needs upload / check);
--      delayed   in the queue but held by the daily limit, the daily budget or a paused queue (marked later).

create or replace function public.start_attempt_marking(_attempt_id uuid)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  _a public.exam_attempts%rowtype;
  _r record;
  _id uuid;
  _ids uuid[] := '{}';
  _no_allowance boolean := false;
begin
  select * into _a from public.exam_attempts where id = _attempt_id;
  if not found or _a.user_id is distinct from (select auth.uid()) then
    raise exception 'ATTEMPT_NOT_FOUND' using errcode = 'P0002';
  end if;
  if _a.status = 'in_progress' then return jsonb_build_object('queued', '[]'::jsonb, 'no_allowance', false); end if;
  for _r in
    select aa.id
    from public.attempt_answers aa
    join public.exam_questions eq on eq.id = aa.exam_question_id
    join public.questions q on q.id = eq.question_id
    where aa.attempt_id = _attempt_id and q.question_type <> 'mcq'
      and coalesce(btrim(aa.text_answer), '') <> ''
      and (aa.answer_mode is distinct from 'handwritten' or aa.transcript_status = 'confirmed')
      and not exists (select 1 from public.evaluations ev where ev.answer_id = aa.id and ev.status <> 'withdrawn')
      and not public.question_not_chosen(_attempt_id, aa.exam_question_id)
    order by eq.position
  loop
    begin
      _id := public.request_answer_evaluation(_r.id);
      _ids := _ids || _id;
    exception when others then
      if sqlerrm like '%NO_EVALUATIONS_LEFT%' then _no_allowance := true; exit; end if;
      -- any other refusal (e.g. empty after trimming): skip this answer, the student can still open it
    end;
  end loop;
  return jsonb_build_object('queued', to_jsonb(_ids), 'no_allowance', _no_allowance);
end;
$$;
revoke all on function public.start_attempt_marking(uuid) from public, anon;
grant execute on function public.start_attempt_marking(uuid) to authenticated;

create or replace function public.attempt_score_summary(_attempt_id uuid)
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  _a public.exam_attempts%rowtype;
  _items jsonb; _mcq_max numeric; _w_max numeric; _w_score numeric; _max numeric; _exam_total numeric;
begin
  select * into _a from public.exam_attempts where id = _attempt_id;
  if not found or (_a.user_id is distinct from auth.uid()
                   and not public.has_permission('reports.view')
                   and not public.has_permission('evaluations.assign')) then
    return null;
  end if;
  with eqs as (
    select eq.id, eq.section, eq.section_order, eq.choice_group, eq.choose_any, coalesce(eq.marks, q.marks) as marks,
           q.question_type as qtype
    from public.exam_questions eq join public.questions q on q.id = eq.question_id
    where eq.exam_id = _a.exam_id
  ), w as (  -- written questions with the student's answer and latest evaluation
    select e.*, aa.id as answer_id, aa.answer_mode, aa.transcript_status, ev.queue_reason,
           (coalesce(btrim(aa.text_answer), '') <> '' or exists (select 1 from public.answer_pages ap where ap.answer_id = aa.id)) as has_content,
           ev.status as ev_status, ev.scored, ev.score as ev_score
    from eqs e
    left join public.attempt_answers aa on aa.attempt_id = _a.id and aa.exam_question_id = e.id
    left join lateral (
      select x.status, x.scored, x.score, x.queue_reason from public.evaluations x
      where x.answer_id = aa.id and x.status <> 'withdrawn'
      order by (x.status = 'completed') desc, x.completed_at desc nulls last, x.assigned_at desc nulls last
      limit 1) ev on true
    where e.qtype <> 'mcq'
  ), st as (
    select w.*,
           case when not coalesce(w.has_content, false) then 'not_answered'
                when w.ev_status = 'completed' and coalesce(w.scored, true) and w.ev_score is not null then 'marked'
                when w.ev_status = 'completed' then 'feedback_only'
                when w.ev_status = 'queued' and w.queue_reason in ('daily_limit', 'spend_cap', 'paused') then 'delayed'
                when w.ev_status in ('queued', 'assigned', 'in_progress') then 'marking'
                when w.ev_status = 'failed' then 'failed'
                when w.answer_mode = 'handwritten' and coalesce(w.transcript_status, '') <> 'confirmed' then 'to_check'
                else 'to_evaluate' end as state,
           case when coalesce(w.has_content, false) and w.ev_status = 'completed' and coalesce(w.scored, true) and w.ev_score is not null
                then least(w.ev_score, w.marks) else 0 end as got
    from w
  ), grp as (  -- one row per question group (a case with parts = one group)
    select coalesce(st.choice_group, st.id::text) as g, st.section_order, max(st.choose_any) as choose_any,
           sum(st.marks) as gmarks, sum(st.got) as ggot, bool_or(st.state <> 'not_answered') as answered
    from st group by 1, 2
  ), ranked as (
    select grp.*,
           row_number() over (partition by grp.section_order order by grp.answered desc, grp.ggot desc, grp.g) as rk,
           row_number() over (partition by grp.section_order order by grp.gmarks desc, grp.g) as rk_marks
    from grp
  ), counted as (
    select r.g from ranked r
    where r.choose_any is null
       or (_a.chosen_groups is not null and r.g = any (_a.chosen_groups))
       or (_a.chosen_groups is null and r.rk <= r.choose_any)
  ), sec as (  -- marks each section is worth: compulsory groups in full, "any N" sections N of their groups
    select r.section_order, sum(r.gmarks) filter (where r.choose_any is null or r.rk_marks <= r.choose_any) as smax
    from ranked r group by r.section_order
  )
  select
    coalesce((select jsonb_agg(jsonb_build_object('exam_question_id', st.id, 'state',
              case when coalesce(st.choice_group, st.id::text) in (select g from counted) then st.state else 'not_counted' end,
              'score', st.got, 'max', st.marks)) from st), '[]'::jsonb),
    coalesce((select sum(marks) from eqs where qtype = 'mcq'), 0),
    coalesce((select sum(smax) from sec), 0),
    coalesce((select sum(st.got) from st where coalesce(st.choice_group, st.id::text) in (select g from counted)), 0)
  into _items, _mcq_max, _w_max, _w_score;
  -- The paper's full marks: the mock's own total (as printed on the RCSC paper); otherwise what its questions add up to,
  -- counting "answer any N" sections once (exam_attempts.max_score adds up every alternative, so it is not used).
  select e.total_marks into _exam_total from public.exams e where e.id = _a.exam_id;
  _max := coalesce(nullif(_exam_total, 0), _mcq_max + _w_max);
  return jsonb_build_object(
    'max', _max,
    'mcq_max', _mcq_max, 'mcq_score', coalesce(_a.score, 0),
    'written_max', greatest(_max - _mcq_max, 0), 'written_score', _w_score,
    'total', coalesce(_a.score, 0) + _w_score,
    'waiting', (select count(*) from jsonb_array_elements(_items) i where i ->> 'state' = 'to_evaluate'),
    'marking', (select count(*) from jsonb_array_elements(_items) i where i ->> 'state' = 'marking'),
    'delayed', (select count(*) from jsonb_array_elements(_items) i where i ->> 'state' = 'delayed'),
    'to_check', (select count(*) from jsonb_array_elements(_items) i where i ->> 'state' = 'to_check'),
    'failed', (select count(*) from jsonb_array_elements(_items) i where i ->> 'state' = 'failed'),
    'feedback_only', (select count(*) from jsonb_array_elements(_items) i where i ->> 'state' = 'feedback_only'),
    'marked', (select count(*) from jsonb_array_elements(_items) i where i ->> 'state' = 'marked'),
    'not_answered', (select count(*) from jsonb_array_elements(_items) i where i ->> 'state' = 'not_answered'),
    'final', not exists (select 1 from jsonb_array_elements(_items) i where i ->> 'state' in ('to_evaluate', 'to_check', 'marking', 'delayed', 'failed')),
    'items', _items);
end;
$$;
revoke all on function public.attempt_score_summary(uuid) from public, anon;
grant execute on function public.attempt_score_summary(uuid) to authenticated;

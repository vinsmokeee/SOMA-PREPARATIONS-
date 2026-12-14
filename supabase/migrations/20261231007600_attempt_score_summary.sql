-- One score out of the paper's full marks (founder, 14 Dec 2026: "As per your recommendation, but I want it perfect").
-- A mock with written questions showed only its multiple-choice marks ("0 / 10" on a 100-mark paper). This works out:
--   * the multiple-choice score (exam_attempts.score, already marked at submit, with any negative marking);
--   * every written question that counts: compulsory ones, and in "answer any N" sections the questions the student chose
--     (no saved choice, as in older mocks: the N best-marked of the section);
--   * each counted written question's state: marked (latest completed, scored evaluation; capped at its marks), not
--     answered (0 straight away), not marked yet (student has not pressed Evaluate), being marked, could not be marked,
--     or feedback only (no marking guide, so no mark);
--   * "final" once no counted, answered question is still waiting, being marked or failed.
-- Read-only. The student's own attempt, or staff who can see reports / assign evaluations.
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
    select e.*, aa.id as answer_id,
           (coalesce(btrim(aa.text_answer), '') <> '' or exists (select 1 from public.answer_pages ap where ap.answer_id = aa.id)) as has_content,
           ev.status as ev_status, ev.scored, ev.score as ev_score
    from eqs e
    left join public.attempt_answers aa on aa.attempt_id = _a.id and aa.exam_question_id = e.id
    left join lateral (
      select x.status, x.scored, x.score from public.evaluations x
      where x.answer_id = aa.id and x.status <> 'withdrawn'
      order by (x.status = 'completed') desc, x.completed_at desc nulls last, x.assigned_at desc nulls last
      limit 1) ev on true
    where e.qtype <> 'mcq'
  ), st as (
    select w.*,
           case when not coalesce(w.has_content, false) then 'not_answered'
                when w.ev_status = 'completed' and coalesce(w.scored, true) and w.ev_score is not null then 'marked'
                when w.ev_status = 'completed' then 'feedback_only'
                when w.ev_status in ('queued', 'assigned', 'in_progress') then 'marking'
                when w.ev_status = 'failed' then 'failed'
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
    'failed', (select count(*) from jsonb_array_elements(_items) i where i ->> 'state' = 'failed'),
    'feedback_only', (select count(*) from jsonb_array_elements(_items) i where i ->> 'state' = 'feedback_only'),
    'marked', (select count(*) from jsonb_array_elements(_items) i where i ->> 'state' = 'marked'),
    'not_answered', (select count(*) from jsonb_array_elements(_items) i where i ->> 'state' = 'not_answered'),
    'final', not exists (select 1 from jsonb_array_elements(_items) i where i ->> 'state' in ('to_evaluate', 'marking', 'failed')),
    'items', _items);
end;
$$;
revoke all on function public.attempt_score_summary(uuid) from public, anon;
grant execute on function public.attempt_score_summary(uuid) to authenticated;

-- The test history list: the same total for each of the student's own finished attempts (at most 100 at a time).
create or replace function public.my_attempt_totals(_ids uuid[])
returns table (attempt_id uuid, total numeric, max numeric, final boolean, has_written boolean)
language sql
stable
security definer
set search_path = ''
as $$
  select a.id, (s ->> 'total')::numeric, (s ->> 'max')::numeric, (s ->> 'final')::boolean,
         jsonb_array_length(s -> 'items') > 0
  from public.exam_attempts a
  cross join lateral public.attempt_score_summary(a.id) s
  where a.id = any (_ids[1:100]) and a.user_id = (select auth.uid()) and a.status <> 'in_progress';
$$;
revoke all on function public.my_attempt_totals(uuid[]) from public, anon;
grant execute on function public.my_attempt_totals(uuid[]) to authenticated;

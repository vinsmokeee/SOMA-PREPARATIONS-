-- Production readiness phase 7 (7 Dec 2026): speed. practice_pool() checked every published MCQ of the stage with
-- entry_fits() one row at a time (about 30 microseconds each), and the training plan builds the pool 4-6 times, so
-- `my_training` took 0.9-1.2 s on the live database (limit 0.6 s). The pool now reads the student's entry once and
-- applies the SAME rules as entry_fits() as plain conditions, so Postgres checks all rows in one pass.
-- Rules (unchanged, copied from entry_fits in 20261231002300):
--   * not signed in, or PE: every question fits;
--   * ME question with no paper, category, specialisation or subject group: never fits;
--   * a set category / specialisation / subject group must equal the student's (a student without one never fits);
--   * a set paper must be linked to the student's category, and a specialisation-scoped paper needs a
--     specialisation, a subject-group-scoped paper needs a specialisation or a subject group.
-- Access rule unchanged: free samples, or stage access, or staff with exams.manage. The test
-- 99_practice_pool_speed.sql compares the new pool with the old row-by-row check for many kinds of students.
-- Undo: re-run the practice_pool definition from 20261123000100_exam_architecture.sql.

create or replace function public.practice_pool(_stage public.exam_stage)
returns setof uuid
language sql
stable
security definer
set search_path = ''
as $$
  with me as materialized (
    select (select auth.uid()) as uid,
           p.entry_category_id as c, p.specialisation_id as s, coalesce(p.subject_group_id, sp.subject_group_id) as g
    from (select 1) one
    left join public.profiles p on p.id = (select auth.uid())
    left join public.specialisations sp on sp.id = p.specialisation_id
  ), ok_papers as materialized (
    select pc.paper_id
    from me
    join public.exam_paper_categories pc on pc.category_id = me.c
    left join public.exam_papers ep on ep.id = pc.paper_id
    where not (coalesce(ep.bank_scope, '') = 'specialisation' and me.s is null)
      and not (coalesce(ep.bank_scope, '') = 'subject_group' and me.s is null and me.g is null)
  )
  select q.id
  from public.questions q, me
  where q.status = 'published' and q.question_type = 'mcq' and q.stage = _stage
    and (q.is_free_sample or (select public.has_stage_access(_stage)) or (select public.has_permission('exams.manage')))
    and (
      me.uid is null or _stage = 'PE'
      or (
        (q.paper_id is not null or q.category_id is not null or q.specialisation_id is not null or q.subject_group_id is not null)
        and (q.category_id is null or q.category_id = me.c) is true
        and (q.specialisation_id is null or q.specialisation_id = me.s) is true
        and (q.subject_group_id is null or q.subject_group_id = me.g) is true
        and (q.paper_id is null or q.paper_id in (select paper_id from ok_papers))
      )
    );
$$;
revoke all on function public.practice_pool(public.exam_stage) from public, anon, authenticated;

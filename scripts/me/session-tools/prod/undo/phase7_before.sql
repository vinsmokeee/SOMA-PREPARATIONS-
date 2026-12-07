-- Undo for phase 7 (7 Dec 2026): restores practice_pool as it was (row-by-row entry check) and drops the new count function.
create or replace function public.practice_pool(_stage public.exam_stage)
returns setof uuid language sql stable security definer set search_path = '' as $$
  select q.id from public.questions q
  where q.status = 'published' and q.question_type = 'mcq' and q.stage = _stage
    and (q.is_free_sample or public.has_stage_access(_stage) or public.has_permission('exams.manage'))
    and public.entry_fits(q.stage, q.paper_id, q.category_id, q.specialisation_id, q.subject_group_id);
$$;
revoke all on function public.practice_pool(public.exam_stage) from public, anon, authenticated;
drop function if exists public.question_status_counts();

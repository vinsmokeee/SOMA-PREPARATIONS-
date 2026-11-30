-- Speed (performance audit, 1 Dec 2026): practice_options() re-ran the practice pool (every published MCQ checked
-- against the student's entry) once for the total, once for mistakes, once for the subject counts and again for every
-- subject's topic list. ME took ~0.9 s. Now the pool is built once per call and reused; the result is the same JSON.
create or replace function public.practice_options(_stage public.exam_stage)
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
declare _out jsonb;
begin
  if auth.uid() is null then
    raise exception 'NOT_SIGNED_IN' using errcode = '42501';
  end if;
  with pool as materialized (
    select p.id from public.practice_pool(_stage) p(id)
  ), qs as materialized (
    select q.id, q.subject_id, q.topic_id from public.questions q join pool on pool.id = q.id
  )
  select jsonb_build_object(
    'full_access', public.has_stage_access(_stage) or public.has_permission('exams.manage'),
    'total', (select count(*) from pool),
    'mistakes', (select count(*) from public.my_latest_answers() la
                 where la.is_correct is false and la.question_id in (select id from pool)),
    'subjects', coalesce((
      select jsonb_agg(jsonb_build_object(
        'id', s.id, 'name', s.name, 'available', s.n,
        'topics', coalesce((
          select jsonb_agg(jsonb_build_object('id', t.id, 'name', t.name, 'available', t.n) order by t.sort_order, t.name)
          from (
            select tp.id, tp.name, tp.sort_order, count(*) as n
            from public.topics tp join qs on qs.topic_id = tp.id
            where tp.subject_id = s.id
            group by tp.id, tp.name, tp.sort_order
          ) t), '[]'::jsonb)
      ) order by s.sort_order)
      from (
        select sb.id, sb.name, sb.sort_order, count(*) as n
        from public.subjects sb join qs on qs.subject_id = sb.id
        where sb.stage = _stage
        group by sb.id, sb.name, sb.sort_order
      ) s), '[]'::jsonb)
  ) into _out;
  return _out;
end;
$$;
revoke execute on function public.practice_options(public.exam_stage) from public, anon;
grant execute on function public.practice_options(public.exam_stage) to authenticated;

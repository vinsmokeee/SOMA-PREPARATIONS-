-- Read-only (rolled back): new practice_pool vs the live one for every student profile and both stages, with timings.
begin;
create function pg_temp.new_pool(_stage public.exam_stage) returns setof uuid language sql stable set search_path = '' as $$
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
create temp table r (uid uuid, stage text, same boolean, n_old int, n_new int, ms_old numeric, ms_new numeric) on commit drop;
do $d$
declare u uuid; st public.exam_stage; a uuid[]; b uuid[]; t0 timestamptz; t1 numeric;
begin
  for u in select id from public.profiles loop
    perform set_config('request.jwt.claims', json_build_object('sub', u, 'role', 'authenticated')::text, true);
    foreach st in array array['ME','PE']::public.exam_stage[] loop
      perform set_config('soma.entry_memo', '', true); perform set_config('soma.paper_memo', '', true);
      t0 := clock_timestamp(); a := array(select x from public.practice_pool(st) x order by 1); t1 := extract(epoch from clock_timestamp()-t0)*1000;
      perform set_config('soma.entry_memo', '', true); perform set_config('soma.paper_memo', '', true);
      t0 := clock_timestamp(); b := array(select x from pg_temp.new_pool(st) x order by 1);
      insert into r values (u, st, a = b, cardinality(a), cardinality(b), t1, extract(epoch from clock_timestamp()-t0)*1000);
    end loop;
  end loop;
end $d$;
select stage, count(*) students, count(*) filter (where not same) different, sum(n_old) rows_old, sum(n_new) rows_new,
       round(avg(ms_old)) avg_ms_old, round(avg(ms_new),1) avg_ms_new, round(max(ms_old)) max_ms_old, round(max(ms_new),1) max_ms_new
from r group by stage;
rollback;

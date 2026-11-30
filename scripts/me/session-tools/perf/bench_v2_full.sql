begin;
create temp table t_res (step text, ms numeric, info text) on commit drop;
grant all on t_res to authenticated;
-- old results for every profile (to prove identical answers)
create temp table t_old on commit drop as
  select pr.id uid, q.id qid from public.profiles pr cross join lateral (
    select q.id from public.questions q where false) q;
do $$
declare r record; t0 timestamptz; n bigint; x jsonb;
begin
  for r in select id from public.profiles loop
    perform set_config('request.jwt.claims', json_build_object('sub', r.id, 'role', 'authenticated')::text, true);
    insert into t_old select r.id, q.id from public.questions q where public.entry_fits(q.stage, q.paper_id, q.category_id, q.specialisation_id, q.subject_group_id);
  end loop;
end $$;
create or replace function public.entry_fits(_stage public.exam_stage, _paper uuid, _category uuid, _spec uuid, _group uuid)
returns boolean
language sql
stable
as $$
  select coalesce(
    auth.uid() is null
    or _stage is not distinct from 'PE'::public.exam_stage
    or (
      not (_paper is null and _category is null and _spec is null and _group is null)
      and (_category is null or _category is not distinct from
            (select p.entry_category_id from public.profiles p where p.id = auth.uid()))
      and (_spec is null or _spec is not distinct from
            (select p.specialisation_id from public.profiles p where p.id = auth.uid()))
      and (_group is null or _group is not distinct from
            (select coalesce(p.subject_group_id, sp.subject_group_id) from public.profiles p
               left join public.specialisations sp on sp.id = p.specialisation_id where p.id = auth.uid()))
      and (_paper is null or (
            exists (select 1 from public.exam_paper_categories pc
                    where pc.paper_id = _paper
                      and pc.category_id = (select p.entry_category_id from public.profiles p where p.id = auth.uid()))
            and coalesce((
              select case x.bank_scope
                       when 'specialisation' then
                         (select p.specialisation_id from public.profiles p where p.id = auth.uid()) is not null
                       when 'subject_group' then
                         (select coalesce(p.specialisation_id, p.subject_group_id, sp.subject_group_id) from public.profiles p
                            left join public.specialisations sp on sp.id = p.specialisation_id where p.id = auth.uid()) is not null
                       else true end
              from public.exam_papers x where x.id = _paper), true)))
    ), false);
$$;

do $$
declare r record; t0 timestamptz; n bigint; x jsonb; diff bigint := 0; uid uuid;
begin
  for r in select id from public.profiles loop
    perform set_config('request.jwt.claims', json_build_object('sub', r.id, 'role', 'authenticated')::text, true);
    select count(*) into n from (
      (select q.id from public.questions q where public.entry_fits(q.stage, q.paper_id, q.category_id, q.specialisation_id, q.subject_group_id)
       except select qid from t_old where t_old.uid = r.id)
      union all
      (select qid from t_old where t_old.uid = r.id
       except select q.id from public.questions q where public.entry_fits(q.stage, q.paper_id, q.category_id, q.specialisation_id, q.subject_group_id))) d;
    diff := diff + n;
  end loop;
  insert into t_res values ('rows that differ old vs new (all profiles)', 0, diff::text);
  select p.id into uid from public.profiles p join public.exam_categories c on c.id = p.entry_category_id
   where c.code = 'technical' and p.specialisation_id is not null order by p.created_at limit 1;
  perform set_config('request.jwt.claims', json_build_object('sub', uid, 'role', 'authenticated')::text, true);
  t0 := clock_timestamp(); select count(*) into n from public.questions q where public.entry_fits(q.stage, q.paper_id, q.category_id, q.specialisation_id, q.subject_group_id); insert into t_res values ('NEW entry_fits over all questions', extract(epoch from clock_timestamp()-t0)*1000, n::text);
  perform set_config('role', 'authenticated', true);
  t0 := clock_timestamp(); x := public.practice_options('ME'); insert into t_res values ('practice_options(ME)', extract(epoch from clock_timestamp()-t0)*1000, '');
  t0 := clock_timestamp(); x := public.practice_options('PE'); insert into t_res values ('practice_options(PE)', extract(epoch from clock_timestamp()-t0)*1000, '');
  t0 := clock_timestamp(); x := public.my_me_progress(); insert into t_res values ('my_me_progress()', extract(epoch from clock_timestamp()-t0)*1000, '');
  t0 := clock_timestamp(); x := public.my_training(); insert into t_res values ('my_training()', extract(epoch from clock_timestamp()-t0)*1000, '');
  perform set_config('role', 'postgres', true);
end $$;
select step, round(ms,1) ms, info from t_res;
rollback;

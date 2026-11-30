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
\i NEWFN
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

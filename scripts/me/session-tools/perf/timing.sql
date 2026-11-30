begin;
create temp table t_res (step text, ms numeric, info text) on commit drop;
grant all on t_res to authenticated;
do $$
declare uid uuid; t0 timestamptz; x jsonb; n bigint;
begin
  -- a technical-category account with a specialisation (any one; nothing is read out or changed)
  select p.id into uid from public.profiles p join public.exam_categories c on c.id = p.entry_category_id
   where c.code = 'technical' and p.specialisation_id is not null order by p.created_at limit 1;
  perform set_config('request.jwt.claims', json_build_object('sub', uid, 'role', 'authenticated')::text, true);
  t0 := clock_timestamp(); select count(*) into n from public.questions; insert into t_res values ('count questions (baseline)', extract(epoch from clock_timestamp()-t0)*1000, n::text);
  t0 := clock_timestamp(); select count(*) into n from public.questions q where public.entry_fits(q.stage, q.paper_id, q.category_id, q.specialisation_id, q.subject_group_id); insert into t_res values ('entry_fits over all questions', extract(epoch from clock_timestamp()-t0)*1000, n::text);
  t0 := clock_timestamp(); select count(*) into n from public.practice_pool('ME'); insert into t_res values ('practice_pool(ME)', extract(epoch from clock_timestamp()-t0)*1000, n::text);
  t0 := clock_timestamp(); select count(*) into n from public.practice_pool('PE'); insert into t_res values ('practice_pool(PE)', extract(epoch from clock_timestamp()-t0)*1000, n::text);
  perform set_config('role', 'authenticated', true);
  t0 := clock_timestamp(); x := public.practice_options('PE'); insert into t_res values ('practice_options(PE)', extract(epoch from clock_timestamp()-t0)*1000, length(x::text)::text||' bytes');
  t0 := clock_timestamp(); x := public.practice_options('ME'); insert into t_res values ('practice_options(ME)', extract(epoch from clock_timestamp()-t0)*1000, length(x::text)::text||' bytes');
  t0 := clock_timestamp(); x := public.my_me_progress(); insert into t_res values ('my_me_progress()', extract(epoch from clock_timestamp()-t0)*1000, length(x::text)::text||' bytes');
  t0 := clock_timestamp(); x := public.my_training(); insert into t_res values ('my_training()', extract(epoch from clock_timestamp()-t0)*1000, length(x::text)::text||' bytes');
  t0 := clock_timestamp(); x := public.my_performance(null); insert into t_res values ('my_performance(null)', extract(epoch from clock_timestamp()-t0)*1000, length(x::text)::text||' bytes');
  t0 := clock_timestamp(); perform public.my_permissions(); insert into t_res values ('my_permissions()', extract(epoch from clock_timestamp()-t0)*1000, '');
  perform set_config('role', 'postgres', true);
end $$;
select step, round(ms,1) ms, info from t_res;

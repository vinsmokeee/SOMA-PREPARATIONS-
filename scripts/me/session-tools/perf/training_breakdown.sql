-- Read-only (rolled back): where does my_training spend its time? Runs as a real technical ME student.
begin;
create temp table t (step text, ms numeric) on commit drop;
grant all on t to authenticated;
do $$
declare uid uuid; t0 timestamptz; x jsonb; n bigint; a uuid[];
begin
  select p.id into uid from public.profiles p join public.exam_categories c on c.id = p.entry_category_id
   where c.code = 'technical' and p.specialisation_id is not null order by p.created_at limit 1;
  perform set_config('request.jwt.claims', json_build_object('sub', uid, 'role', 'authenticated')::text, true);
  t0 := clock_timestamp(); select count(*) into n from public.practice_pool('ME'); insert into t values ('practice_pool ME count='||n, extract(epoch from clock_timestamp()-t0)*1000);
  t0 := clock_timestamp(); select count(*) into n from public.practice_pool('ME'); insert into t values ('practice_pool ME again', extract(epoch from clock_timestamp()-t0)*1000);
  t0 := clock_timestamp(); select count(*) into n from public.training_subject_stats('ME', public.bhutan_today()-5); insert into t values ('training_subject_stats', extract(epoch from clock_timestamp()-t0)*1000);
  t0 := clock_timestamp(); a := public.training_pick('ME', null, null, 15, '{}', false); insert into t values ('training_pick 15', extract(epoch from clock_timestamp()-t0)*1000);
  t0 := clock_timestamp(); select count(*) into n from public.my_latest_answers(); insert into t values ('my_latest_answers n='||n, extract(epoch from clock_timestamp()-t0)*1000);
  t0 := clock_timestamp(); select count(*) into n from public.written_practice_questions(); insert into t values ('written_practice_questions n='||n, extract(epoch from clock_timestamp()-t0)*1000);
  t0 := clock_timestamp(); x := public.my_training(); insert into t values ('my_training first (makes plan)', extract(epoch from clock_timestamp()-t0)*1000);
  t0 := clock_timestamp(); x := public.my_training(); insert into t values ('my_training again (plan exists)', extract(epoch from clock_timestamp()-t0)*1000);
end $$;
select step, round(ms) ms from t;
rollback;

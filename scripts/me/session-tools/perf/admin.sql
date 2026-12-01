begin;
create temp table t_res (step text, ms numeric, info text) on commit drop;
grant all on t_res to authenticated;
do $$
declare uid uuid; t0 timestamptz; n bigint; x jsonb;
begin
  select user_id into uid from public.user_roles where role = 'super_admin' limit 1;
  perform set_config('request.jwt.claims', json_build_object('sub', uid, 'role', 'authenticated')::text, true);
  t0 := clock_timestamp(); select count(*) into n from public.question_batches_waiting(); insert into t_res values ('batches_waiting as db owner (no RLS)', extract(epoch from clock_timestamp()-t0)*1000, n::text);
  t0 := clock_timestamp(); select count(*) into n from public.questions where status in ('draft','awaiting_review') and ai_review->>'batch' is null; insert into t_res values ('admin draft count as db owner', extract(epoch from clock_timestamp()-t0)*1000, n::text);
  perform set_config('role', 'authenticated', true);
  t0 := clock_timestamp(); select count(*) into n from public.question_batches_waiting(); insert into t_res values ('batches_waiting as staff (RLS)', extract(epoch from clock_timestamp()-t0)*1000, n::text);
  t0 := clock_timestamp(); select count(*) into n from public.questions where status in ('draft','awaiting_review') and ai_review->>'batch' is null; insert into t_res values ('admin draft count as staff (RLS)', extract(epoch from clock_timestamp()-t0)*1000, n::text);
  t0 := clock_timestamp(); select count(*) into n from public.questions; insert into t_res values ('count all questions as staff (RLS)', extract(epoch from clock_timestamp()-t0)*1000, n::text);
  t0 := clock_timestamp(); x := public.my_me_progress(); insert into t_res values ('my_me_progress as staff', extract(epoch from clock_timestamp()-t0)*1000, '');
  t0 := clock_timestamp(); x := public.practice_options('ME'); insert into t_res values ('practice_options(ME) as staff', extract(epoch from clock_timestamp()-t0)*1000, '');
  t0 := clock_timestamp(); x := public.my_training(); insert into t_res values ('my_training as staff', extract(epoch from clock_timestamp()-t0)*1000, '');
  perform set_config('role', 'postgres', true);
end $$;
select step, round(ms,1) ms, info from t_res;

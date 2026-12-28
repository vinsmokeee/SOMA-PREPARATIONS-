-- Weekly performance health check (founder, 1 Dec 2026). Read-only: everything runs inside a transaction that is rolled back.
-- Times each heavy page query as a real technical student (no data is kept), checks growth, and compares with limits.
-- Baselines measured 1 Dec 2026 on Supabase Micro (free plan): practice_options 80 ms, my_me_progress 130-350 ms fresh / 4 ms cached,
-- my_training 100-160 ms, entry_fits over all questions 140 ms, staff draft count 11 ms. Limits are ~4-5x the baseline.
begin;
create temp table h (metric text, value numeric, lim numeric, unit text) on commit drop;
grant all on h to authenticated;
do $$
declare uid uuid; t0 timestamptz; x jsonb; n bigint; p3 uuid;
begin
  select p.id into uid from public.profiles p join public.exam_categories c on c.id = p.entry_category_id
   where c.code = 'technical' and p.specialisation_id is not null order by p.created_at limit 1;
  select id into p3 from public.exam_papers where code = 'me-technical-3';
  perform set_config('request.jwt.claims', json_build_object('sub', uid, 'role', 'authenticated')::text, true);
  t0 := clock_timestamp(); select count(*) into n from public.questions q where public.entry_fits(q.stage, q.paper_id, q.category_id, q.specialisation_id, q.subject_group_id);
  insert into h values ('subject check over all questions', extract(epoch from clock_timestamp()-t0)*1000, 800, 'ms');
  t0 := clock_timestamp(); x := public.practice_options_fresh('ME'); insert into h values ('practice menu ME (computed fresh)', extract(epoch from clock_timestamp()-t0)*1000, 400, 'ms');
  t0 := clock_timestamp(); x := public.my_me_progress_fresh(null); insert into h values ('ME progress all papers (computed fresh)', extract(epoch from clock_timestamp()-t0)*1000, 1000, 'ms');
  t0 := clock_timestamp(); x := public.my_me_progress_fresh(p3); insert into h values ('open one paper (computed fresh)', extract(epoch from clock_timestamp()-t0)*1000, 600, 'ms');
  perform set_config('role', 'authenticated', true);  -- the *_fresh functions are not callable by students, so they ran above as the owner
  t0 := clock_timestamp(); x := public.my_training(); insert into h values ('training plan', extract(epoch from clock_timestamp()-t0)*1000, 600, 'ms');
  t0 := clock_timestamp(); x := public.my_performance(null); insert into h values ('performance summary', extract(epoch from clock_timestamp()-t0)*1000, 300, 'ms');
  perform set_config('role', 'postgres', true);
end $$;
insert into h select 'database size', round(pg_database_size(current_database()) / 1024.0 / 1024), 6000, 'MB';  -- Pro plan (8 GB disk); was 400 on the Free plan
insert into h select 'audit log size', round(pg_total_relation_size('public.audit_logs') / 1024.0 / 1024), 250, 'MB';
insert into h select 'questions', count(*), 60000, 'rows' from public.questions;
insert into h select 'student answers', count(*), 2000000, 'rows' from public.attempt_answers;
insert into h select 'slowest app query (avg, calls>=20)', coalesce(round(max(s.mean_exec_time)::numeric), 0), 800, 'ms'
  from pg_stat_statements s join pg_roles r on r.oid = s.userid
  where r.rolname in ('authenticated', 'anon') and s.calls >= 20 and s.query not ilike '%question_batches_waiting%' and s.query not ilike '%publish_question_batch%'
    and s.query not ilike '%questions%ai_review%' and s.query not ilike '%pg_timezone_names%';
-- The worst single wait of a student page call (the average hides a slow first visit; found 28 Dec 2026: 8 s against 50 ms warm).
insert into h select 'slowest single student call', coalesce(round(max(s.max_exec_time)::numeric), 0), 2000, 'ms'
  from pg_stat_statements s join pg_roles r on r.oid = s.userid
  where r.rolname = 'authenticated' and s.query ~ '"(my_[a-z_]+|practice_options|written_practice_questions)"';
-- How much of the question table is tidy (index-only reads need it) and whether the keep-in-memory job runs.
insert into h select 'question table not tidy', round(100 - 100.0 * relallvisible / greatest(relpages, 1)), 20, '%' from pg_class where oid = 'public.questions'::regclass;
insert into h select 'keep-in-memory job missing', case when exists (select 1 from cron.job where jobname = 'soma-keep-warm' and active) then 0 else 1 end, 0, 'job';
select metric, round(value) value, lim as "limit", unit, case when value > lim then 'OVER LIMIT' else 'ok' end status from h order by 1;
rollback;

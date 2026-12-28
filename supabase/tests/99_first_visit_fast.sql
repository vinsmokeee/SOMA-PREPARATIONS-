-- The first visit after a quiet time must not read the texts of the question bank (28 Dec 2026).
begin;
select tests.assert((select count(*) from pg_indexes where schemaname = 'public' and indexname in
  ('questions_slim_idx', 'questions_id_slim_idx', 'questions_passage_status_idx', 'questions_needs_answer_idx')) = 4, 'the small question indexes exist');
select tests.assert(not exists (select 1 from pg_proc p join pg_namespace n on n.oid = p.pronamespace
  where n.nspname = 'public' and p.prosrc ~ 'me_group_key\(q\)'), 'no function reads whole question rows only for the group name (use coalesce(q.passage_group, q.id::text))');
select tests.assert((select prosrc !~ 'written_practice_questions\(\)' from pg_proc where proname = 'ensure_today_plan'), 'the daily plan picks its written question without reading every text');
select tests.assert(public.keep_warm() >= 0, 'the keep-in-memory job runs');
set local role authenticated;
select tests.assert_fails('select public.keep_warm()', 'students cannot run the job');
rollback;

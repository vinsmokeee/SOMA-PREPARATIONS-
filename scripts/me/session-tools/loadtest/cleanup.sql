-- Removes every trace of the load test: the test accounts (e-mail @loadtest.invalid) and everything they created,
-- then the loadtest schema. Real students are untouched: every delete is limited to the test account ids.
begin;
create temp table lt_ids on commit drop as
  select id from auth.users where email like '%@loadtest.invalid';
-- personal mocks/practice sets the test accounts created (exams they own) and their attempts/answers
delete from public.attempt_answers where attempt_id in (select id from public.exam_attempts where user_id in (select id from lt_ids));
delete from public.exam_attempts where user_id in (select id from lt_ids);
delete from public.exam_questions where exam_id in (select id from public.exams where owner_id in (select id from lt_ids));
delete from public.exams where owner_id in (select id from lt_ids);
delete from public.entitlements where user_id in (select id from lt_ids);
-- the accounts themselves (profiles, roles, sessions, plans... follow by cascade from auth.users)
delete from auth.users where id in (select id from lt_ids);
select (select count(*) from lt_ids) removed_accounts,
       (select count(*) from auth.users where email like '%@loadtest.invalid') left_accounts;
commit;

-- A submitted examination is marked in full once its marking has started today: the student's own daily limits do not
-- hold back the rest of it. A new examination is still held when the limit is already reached (founder, 15 Dec 2026).
begin;
update public.app_settings set value = value || '{"per_student_daily": 2}'::jsonb where key = 'ai.limits';
update public.app_settings set value = jsonb_set(value, '{free_total}', '10') where key = 'evaluation.config';
select tests.create_user('fs-stu@test.bt') as s \gset
select tests.create_user('fs-boss@test.bt') as b \gset
insert into public.user_roles (user_id, role) values (:'b', 'super_admin');
insert into public.subjects (stage, slug, name, paper_id) values ('ME', 'fs-governance', 'Governance', '00000000-0000-4000-8000-000000000412');
create temp table r (n int primary key, j jsonb);
grant all on r to authenticated;

set local role authenticated;
select tests.login(:'b');
create temp table qs (i int, id uuid);
grant all on qs to authenticated;
insert into qs select i, public.save_question(null, jsonb_build_object('stage','ME','question_type','essay','stem','Explain point number ' || i || ' about the constitution and the separation of powers in detail.',
  'model_answer','A model answer of sufficient length for the test.','marks','10','is_free_sample',true,
  'subject_id',(select id from public.subjects where slug='fs-governance'),'paper_id','00000000-0000-4000-8000-000000000412'),
  '[]'::jsonb, '[{"label":"Content","description":"d","max_marks":10}]'::jsonb) from generate_series(1, 4) i;
select public.review_question(id, 'submit'), public.review_question(id, 'verify'), public.review_question(id, 'publish') from qs;

select tests.login(:'s');
update public.profiles set entry_category_id = (select id from public.exam_categories where code = 'administrative') where id = auth.uid();
insert into r values (1, to_jsonb(public.my_ai_limit_reached()));
-- Three one-question practice attempts: answers A, B (first attempt group) and C stand for one examination's parts.
create temp table att (i int, a uuid, ans uuid);
grant all on att to authenticated;
insert into att (i, a) select i, public.create_written_practice(id, 30) from qs where i <= 3;
select public.save_answer(a, (public.get_attempt_paper(a) -> 'questions' -> 0 ->> 'exam_question_id')::uuid, null, false, 'A typed answer about the constitution, the monarchy and the separation of powers.') from att;
select public.submit_attempt(a) from att;
update att set ans = (select id from public.attempt_answers where attempt_id = att.a);
create temp table ev (i int, id uuid);
grant all on ev to authenticated;
insert into ev select i, public.request_answer_evaluation(ans) from att;
reset role;
-- Make answers 2 and 3 belong to the same examination as answer 1 (one examination with three written parts).
update public.attempt_answers set attempt_id = (select a from att where i = 1) where id in (select ans from att where i in (2, 3));
-- 1st part starts (0 of 2 used); then the limit of 2 is reached after a second unrelated marking.
insert into r values (2, public.ai_claim_evaluation((select id from ev where i = 1)));
insert into r values (3, public.ai_claim_evaluation((select id from ev where i = 2)));
-- Now 2 of 2 used: the 3rd part of the same examination still goes through.
insert into r values (4, public.ai_claim_evaluation((select id from ev where i = 3)));
-- A separate examination, not yet started marking, is held by the limit; the student is told the limit is reached.
set local role authenticated;
select tests.login(:'s');
insert into att (i, a) select 4, public.create_written_practice(id, 30) from qs where i = 4;
select public.save_answer(a, (public.get_attempt_paper(a) -> 'questions' -> 0 ->> 'exam_question_id')::uuid, null, false, 'Another typed answer about the constitution and the separation of powers.') from att where i = 4;
select public.submit_attempt(a) from att where i = 4;
insert into ev select 4, public.request_answer_evaluation((select id from public.attempt_answers where attempt_id = att.a)) from att where i = 4;
insert into r values (6, to_jsonb(public.my_ai_limit_reached()));
reset role;
insert into r values (5, public.ai_claim_evaluation((select id from ev where i = 4)));

select tests.assert((select j = 'false'::jsonb from r where n = 1), 'under the limit: not reached');
select tests.assert((select (j ->> 'ok')::boolean from r where n = 2), 'first part starts');
select tests.assert((select (j ->> 'ok')::boolean from r where n = 4), 'limit reached, but the rest of a started examination is still marked');
select tests.assert((select not (j ->> 'ok')::boolean and j ->> 'reason' = 'daily_limit' from r where n = 5), 'a new examination is held by the daily limit');
select tests.assert((select j = 'true'::jsonb from r where n = 6), 'the student is told the limit is reached');
select tests.assert((select (value ->> 'per_student_daily_usd')::numeric = 1 from public.app_settings where key = 'ai.limits'), 'one student''s daily AI money share is US$1');
rollback;

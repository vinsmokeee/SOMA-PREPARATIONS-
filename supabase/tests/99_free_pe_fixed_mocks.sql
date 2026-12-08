-- Free PE accounts get fixed free mocks (same 25 questions for everyone), one test a day, a new set released weekly.
begin;
select tests.create_user('fp-boss@test.bt') as b \gset
select tests.create_user('fp-free1@test.bt', 'Free one') as f1 \gset
select tests.create_user('fp-free2@test.bt', 'Free two') as f2 \gset
select tests.create_user('fp-paid@test.bt', 'Paid') as p \gset
insert into public.user_roles (user_id, role) values (:'b', 'super_admin');
set local role authenticated;
select tests.login(:'b');
do $$
declare i int; qid uuid;
begin
  for i in 1..70 loop
    qid := public.save_question(null,
      jsonb_build_object('stage','PE','question_type','mcq','stem','Fixed free mock test question ' || i,'explanation','x',
        'subject_id',(select id from public.subjects where slug = case when i % 2 = 0 then 'english-communication' else 'data-interpretation' end)),
      '[{"body":"right","is_correct":true},{"body":"wrong","is_correct":false}]'::jsonb);
    perform public.review_question(qid, 'submit'); perform public.review_question(qid, 'verify'); perform public.review_question(qid, 'publish');
  end loop;
end $$;
select public.admin_grant_subscription(:'p', (select id from public.packages where slug = 'pe-premium'), 45, 'complimentary', 'test');

select tests.login(:'f1');
select public.create_mock_test('PE') as a1 \gset
reset role;
select exam_id as ex1 from public.exam_attempts where id = :'a1' \gset
select tests.assert(exists (select 1 from public.free_pe_mocks where exam_id = :'ex1'), 'a free student gets a fixed free mock, not a personal random one');
select tests.assert((select count(*) from public.exam_questions where exam_id = :'ex1') = 25, 'the free mock has 25 questions');
-- the same day, once the first test is handed in: one test a day
update public.exam_attempts set status = 'submitted', submitted_at = now() where id = :'a1';
set local role authenticated; select tests.login(:'f1');
select tests.assert_fails($$select public.create_mock_test('PE')$$, 'a second free test the same day asks for Premium');
-- another free student gets exactly the same set
select tests.login(:'f2');
select public.create_mock_test('PE') as a2 \gset
reset role;
select tests.assert((select exam_id from public.exam_attempts where id = :'a2') = :'ex1', 'every free student gets the same 25 questions');
-- "tomorrow": the first test was finished yesterday
update public.exam_attempts set status = 'submitted', started_at = now() - interval '1 day 2 hours', deadline_at = now() - interval '1 day 1 hour', submitted_at = now() - interval '1 day' where id = :'a1';
set local role authenticated; select tests.login(:'f1');
select public.create_mock_test('PE') as a3 \gset
reset role;
select tests.assert((select exam_id from public.exam_attempts where id = :'a3') = :'ex1', 'tomorrow the same 25 questions again (only one set exists)');
-- the weekly job: not a Sunday -> nothing new; a new set built by hand shares no questions with the first
select tests.assert(public.free_pe_weekly_mock() is null or extract(dow from (now() at time zone 'Asia/Thimphu')::date) = 0, 'no new set outside Sunday');
select public.build_free_pe_mock((now() at time zone 'Asia/Thimphu')::date + 1) as ex2 \gset
select tests.assert((select count(*) from public.exam_questions where exam_id = :'ex2') = 25, 'the new weekly set has 25 questions');
select tests.assert((select count(*) from public.exam_questions a join public.exam_questions b on b.question_id = a.question_id and b.exam_id = :'ex2' where a.exam_id = :'ex1') = 0, 'the new set avoids the first set''s questions');
update public.exam_attempts set status = 'submitted', started_at = now() - interval '1 day 2 hours', deadline_at = now() - interval '1 day 1 hour', submitted_at = now() - interval '1 day' where id = :'a3';
-- the new set is not yet released until its date
set local role authenticated; select tests.login(:'f1');
select public.create_mock_test('PE') as a4 \gset
reset role;
select tests.assert((select exam_id from public.exam_attempts where id = :'a4') = :'ex1', 'a set is not given before its release date');
update public.free_pe_mocks set release_on = (now() at time zone 'Asia/Thimphu')::date where exam_id = :'ex2';
update public.exam_attempts set status = 'submitted', started_at = now() - interval '1 day 2 hours', deadline_at = now() - interval '1 day 1 hour', submitted_at = now() - interval '1 day' where id = :'a4';
set local role authenticated; select tests.login(:'f1');
select public.create_mock_test('PE') as a5 \gset
reset role;
select tests.assert((select exam_id from public.exam_attempts where id = :'a5') = :'ex2', 'once released, a new set comes first');
-- premium is untouched and the full-draw function cannot be called directly
set local role authenticated; select tests.login(:'p');
select public.create_mock_test('PE') as ap \gset
reset role;
select tests.assert(not exists (select 1 from public.free_pe_mocks where exam_id = (select exam_id from public.exam_attempts where id = :'ap')), 'premium still gets its own fresh mock test');
set local role authenticated; select tests.login(:'f1');
select tests.assert_fails($$select public.create_mock_test_full('PE')$$, 'the old whole-bank draw cannot be called directly');
rollback;

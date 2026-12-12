begin;
-- Questions shown in an earlier mock (even unanswered) are used again only when nothing new is left.
select tests.create_user('nr-paid@test.bt', 'Paid') as p \gset
select tests.create_user('nr-boss@test.bt') as b \gset
insert into public.user_roles (user_id, role) values (:'b', 'super_admin');
set local role authenticated;
select tests.login(:'b');
do $$
declare i int; qid uuid;
begin
  for i in 1..400 loop
    qid := public.save_question(null,
      jsonb_build_object('stage','PE','question_type','mcq','stem','No repeat test question ' || i,'explanation','x',
        'subject_id',(select id from public.subjects where slug = 'english-communication')),
      '[{"body":"right","is_correct":true},{"body":"wrong","is_correct":false}]'::jsonb);
    perform public.review_question(qid, 'submit'); perform public.review_question(qid, 'verify'); perform public.review_question(qid, 'publish');
  end loop;
end $$;
select public.admin_grant_subscription(:'p', (select id from public.packages where slug = 'pe-premium'), 45, 'complimentary', 'test');
select tests.login(:'p');
select public.create_mock_test('PE') as a \gset
select public.create_mock_test('PE') as c \gset
reset role;
select tests.assert((
  select count(*) from (
    select eq.question_id from public.exam_attempts at join public.exam_questions eq on eq.exam_id = at.exam_id where at.id = :'a'
    intersect
    select eq.question_id from public.exam_attempts at join public.exam_questions eq on eq.exam_id = at.exam_id where at.id = :'c') z
  where exists (select 1 from public.questions q where q.id = z.question_id and q.stem like 'No repeat test question%')) = 0,
  'a second mock repeats none of the test questions the first mock showed');
rollback;

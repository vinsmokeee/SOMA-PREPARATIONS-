begin;
-- A reading passage goes into a full mock only when all its questions are published.
select tests.create_user('wp-paid@test.bt', 'Paid') as p \gset
select tests.create_user('wp-boss@test.bt') as b \gset
insert into public.user_roles (user_id, role) values (:'b', 'super_admin');
set local role authenticated;
select tests.login(:'b');
do $$
declare i int; qid uuid;
begin
  for i in 1..40 loop
    qid := public.save_question(null,
      jsonb_build_object('stage','PE','question_type','mcq','stem','Whole passage test question ' || i,'explanation','x',
        'subject_id',(select id from public.subjects where slug = 'english-communication')),
      '[{"body":"right","is_correct":true},{"body":"wrong","is_correct":false}]'::jsonb);
    perform public.review_question(qid, 'submit'); perform public.review_question(qid, 'verify'); perform public.review_question(qid, 'publish');
  end loop;
end $$;
reset role;
update public.questions set passage_group = 'test-whole-a', passage_position = (regexp_replace(stem, '\D', '', 'g'))::int
where stem ~ '^Whole passage test question ([1-5])$';
set local role authenticated;
select tests.login(:'b');
select public.review_question((select id from public.questions where stem = 'Whole passage test question 5'), 'unpublish');
select public.admin_grant_subscription(:'p', (select id from public.packages where slug = 'pe-premium'), 45, 'complimentary', 'test');
select tests.login(:'p');
select public.create_mock_test('PE') as a \gset
reset role;
select tests.assert(not exists (
  select 1 from public.exam_attempts at join unnest(at.question_order) as o(eq_id) on true
  join public.exam_questions eq on eq.id = o.eq_id join public.questions q on q.id = eq.question_id
  where at.id = :'a' and q.passage_group = 'test-whole-a'), 'a passage with one question not published is left out of the mock');
rollback;

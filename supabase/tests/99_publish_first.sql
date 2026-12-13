begin;
-- "Publish first": picks only what a first mock lacks, whole passage groups, unflagged first, staff only.
select tests.create_user('pf-boss@test.bt') as b \gset
select tests.create_user('pf-student@test.bt') as s \gset
insert into public.user_roles (user_id, role) values (:'b', 'super_admin');
select id as p from public.exam_papers where code = 'me-general-2' \gset
delete from public.paper_blueprint_sections where paper_id = :'p';
insert into public.paper_blueprint_sections (paper_id, sort_order, title, question_type, question_count, marks_each, answer_any, source)
values (:'p', 1, 'Short', 'short_answer', 2, 5, null, 'test');
insert into public.questions (stage, question_type, stem, marks, paper_id, status, origin, flagged) values
  ('ME', 'short_answer', 'pf one', 5, :'p', 'awaiting_review', 'original', false),
  ('ME', 'short_answer', 'pf two', 5, :'p', 'awaiting_review', 'original', false),
  ('ME', 'short_answer', 'pf flagged', 5, :'p', 'awaiting_review', 'original', true),
  ('ME', 'short_answer', 'pf rejected', 5, :'p', 'rejected', 'original', false);
set local role authenticated;
select tests.login(:'b');
select tests.assert(public.refresh_publish_first() = 2, 'a layout needing 2 picks exactly 2 questions');
select tests.assert((select count(*) = 2 from public.publish_first_picks pf join public.questions q on q.id = pf.question_id where q.stem in ('pf one', 'pf two')), 'unflagged questions are picked before flagged ones');
select tests.assert((select count(*) = 0 from public.publish_first_picks pf join public.questions q on q.id = pf.question_id where q.stem in ('pf flagged', 'pf rejected')), 'flagged and rejected are not picked while enough others exist');
select tests.login(:'s');
select tests.assert_fails($$select public.refresh_publish_first()$$, 'a student cannot build the list');
select tests.assert((select count(*) = 0 from public.publish_first_picks), 'a student cannot read the list');
reset role;
rollback;

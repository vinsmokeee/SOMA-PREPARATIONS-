begin;
-- A mock's total follows the sum of its sections (layout adds to 105 -> out of 105, never above 100%).
select tests.create_user('mt-a@test.bt', 'A') as a \gset
update public.profiles set entry_category_id = (select id from public.exam_categories where code = 'administrative'), entry_confirmed_at = now() where id = :'a';
insert into public.entitlements (user_id, package_id) values (:'a', (select id from public.packages where slug = 'me-premium'));
select id as p from public.exam_papers where code = 'me-general-2' \gset
update public.exam_papers set max_marks = 100 where id = :'p';
delete from public.paper_blueprint_sections where paper_id = :'p';
insert into public.paper_blueprint_sections (paper_id, sort_order, title, question_type, question_count, marks_each, answer_any, source)
values (:'p', 1, 'Short', 'short_answer', 21, 5, null, 'test');
insert into public.questions (stage, question_type, stem, marks, paper_id, status, origin, verified_by, verified_at)
select 'ME', 'short_answer', 'mt q ' || g, 5, :'p', 'verified', 'original', :'a', now() from generate_series(1, 21) g;
update public.questions set status = 'published' where stem like 'mt q %';
set local role authenticated;
select tests.login(:'a');
select public.start_paper_mock(:'p') as m \gset
reset role;
select tests.assert((select e.total_marks = 105 from public.exam_attempts a join public.exams e on e.id = a.exam_id where a.id = :'m'), 'the mock total is the sum of its sections');
rollback;

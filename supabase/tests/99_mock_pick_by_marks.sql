begin;
-- A layout row asking for 4-mark questions gets the 4-mark questions when the pool has them, and still builds when it does not.
select tests.create_user('pm-a@test.bt', 'A') as a \gset
update public.profiles set entry_category_id = (select id from public.exam_categories where code = 'administrative'), entry_confirmed_at = now() where id = :'a';
insert into public.entitlements (user_id, package_id) values (:'a', (select id from public.packages where slug = 'me-premium'));
select id as p from public.exam_papers where code = 'me-general-2' \gset
delete from public.paper_blueprint_sections where paper_id = :'p';
insert into public.paper_blueprint_sections (paper_id, sort_order, title, question_type, question_count, marks_each, answer_any, source)
values (:'p', 1, 'Four marks', 'descriptive', 2, 4, null, 'test'), (:'p', 2, 'Three marks', 'descriptive', 3, 3, null, 'test');
insert into public.questions (stage, question_type, stem, marks, paper_id, status, origin, verified_by, verified_at)
select 'ME', 'descriptive', 'pm q4 ' || g, 4, :'p', 'verified', 'original', :'a', now() from generate_series(1, 2) g;
insert into public.questions (stage, question_type, stem, marks, paper_id, status, origin, verified_by, verified_at)
select 'ME', 'descriptive', 'pm q3 ' || g, 3, :'p', 'verified', 'original', :'a', now() from generate_series(1, 3) g;
update public.questions set status = 'published' where stem like 'pm q%';
set local role authenticated;
select tests.login(:'a');
select public.start_paper_mock(:'p') as m \gset
reset role;
select tests.assert((select count(*) = 2 from public.exam_attempts a join public.exam_questions eq on eq.exam_id = a.exam_id where a.id = :'m' and eq.marks = 4), 'the 4-mark section got the two 4-mark questions');
select tests.assert((select count(*) = 3 from public.exam_attempts a join public.exam_questions eq on eq.exam_id = a.exam_id where a.id = :'m' and eq.marks = 3), 'the 3-mark section got the three 3-mark questions');
select tests.assert((select sum(eq.marks) = 17 from public.exam_attempts a join public.exam_questions eq on eq.exam_id = a.exam_id where a.id = :'m'), 'the mock adds up to the layout');
rollback;

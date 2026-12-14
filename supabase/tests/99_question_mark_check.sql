begin;
-- The question page warns when a question's marks do not match the subject's RCSC layout.
select tests.create_user('mc-admin@test.bt', 'Admin') as a \gset
select tests.create_user('mc-student@test.bt', 'Student') as s \gset
select tests.create_user('mc-editor@test.bt', 'Editor') as e \gset
insert into public.user_roles (user_id, role) values (:'a', 'super_admin');
select id as p from public.exam_papers where code = 'me-general-2' \gset
delete from public.paper_blueprint_sections where paper_id = :'p';
insert into public.paper_blueprint_sections (paper_id, sort_order, title, question_type, question_count, marks_each, answer_any, source)
values (:'p', 1, 'Five marks', 'descriptive', 2, 5, null, 'test'), (:'p', 2, 'Twenty marks', 'descriptive', 1, 20, null, 'test');
insert into public.questions (id, stage, question_type, stem, marks, paper_id, status, origin)
values ('00000000-0000-4000-8000-0000000c0001', 'ME', 'descriptive', 'mc fits five', 5, :'p', 'draft', 'original'),
       ('00000000-0000-4000-8000-0000000c0002', 'ME', 'descriptive', 'mc seven marks', 7, :'p', 'draft', 'original'),
       ('00000000-0000-4000-8000-0000000c0003', 'ME', 'short_answer', 'mc wrong type', 5, :'p', 'draft', 'original');
insert into public.questions (id, stage, question_type, stem, marks, paper_id, status, origin, passage_group, passage_position)
values ('00000000-0000-4000-8000-0000000c0004', 'ME', 'descriptive', 'mc case part a', 10, :'p', 'draft', 'original', 'mc-case', 1),
       ('00000000-0000-4000-8000-0000000c0005', 'ME', 'descriptive', 'mc case part b', 6, :'p', 'draft', 'original', 'mc-case', 2);
set local role authenticated;
select tests.login(:'a');
select tests.assert((public.question_mark_check('00000000-0000-4000-8000-0000000c0001') ->> 'ok')::boolean, '5 marks fits a 5-mark row');
select tests.assert(not (public.question_mark_check('00000000-0000-4000-8000-0000000c0002') ->> 'ok')::boolean, '7 marks does not fit');
select tests.assert(public.question_mark_check('00000000-0000-4000-8000-0000000c0002') -> 'allowed' = '[5, 20]'::jsonb, 'lists the marks the paper uses');
select tests.assert(public.question_mark_check('00000000-0000-4000-8000-0000000c0003') -> 'allowed' = '[]'::jsonb, 'a type not in the layout has no allowed marks');
select tests.assert((public.question_mark_check('00000000-0000-4000-8000-0000000c0004') ->> 'total')::numeric = 16
  and not (public.question_mark_check('00000000-0000-4000-8000-0000000c0004') ->> 'ok')::boolean, 'a case is checked on all its parts together (16, not 20)');
reset role;
update public.questions set marks = 10 where id = '00000000-0000-4000-8000-0000000c0005';
set local role authenticated;
select tests.login(:'a');
select tests.assert((public.question_mark_check('00000000-0000-4000-8000-0000000c0005') ->> 'ok')::boolean, 'case adds up to 20: fits');
select tests.login(:'s');
select tests.assert(public.question_mark_check('00000000-0000-4000-8000-0000000c0002') is null, 'students get nothing');
reset role;
-- A subject editor (no staff role) sees it for questions on their own desk only.
update public.questions set subject_group_id = null, specialisation_id = null where stem like 'mc %';
insert into public.editor_assignments (user_id, desk, granted_by) values (:'e', 'drungtsho', :'a');
set local role authenticated;
select tests.login(:'e');
select tests.assert(public.question_mark_check('00000000-0000-4000-8000-0000000c0002') is null, 'not for a question that is not on the editor''s desk');
reset role;
update public.questions set desks = '{drungtsho}' where id = '00000000-0000-4000-8000-0000000c0002';
set local role authenticated;
select tests.login(:'e');
select tests.assert(public.question_mark_check('00000000-0000-4000-8000-0000000c0002') is not null
  or (select not ('drungtsho' = any (desks)) from public.questions where id = '00000000-0000-4000-8000-0000000c0002'),
  'the desk editor sees the marks check on their own desk');
reset role;
rollback;

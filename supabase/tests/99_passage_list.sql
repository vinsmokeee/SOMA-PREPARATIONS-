begin;
select tests.create_user('pl-ed@test.bt', 'English editor') as e \gset
select tests.create_user('pl-stu@test.bt', 'Student') as s \gset
select id as pe_en from public.subjects where slug = 'english-communication' \gset
insert into public.questions (id, stage, question_type, stem, model_answer, marks, subject_id, status, origin, passage_group)
values ('00000000-0000-4000-8000-0000000f2001', 'PE', 'short_answer', E'Read.\n\nPassage one.\n\nQ1?', 'a', 1, :'pe_en', 'awaiting_review', 'ai_variation', 'zz-test-passage'),
       ('00000000-0000-4000-8000-0000000f2002', 'PE', 'short_answer', E'Read.\n\nPassage one.\n\nQ2?', 'a', 1, :'pe_en', 'awaiting_review', 'ai_variation', 'zz-test-passage');
insert into public.editor_assignments (user_id, desk) values (:'e', 'english');
set local role authenticated;
select tests.login(:'e');
select tests.assert((select total = 2 and waiting = 2 and not is_dzongkha from public.passage_list() where passage_group = 'zz-test-passage'), 'editor sees the passage of their desk with its question count');
select tests.login(:'s');
select tests.assert(not exists (select 1 from public.passage_list() where passage_group = 'zz-test-passage'), 'a student sees no passages');
reset role;
rollback;

begin;
-- Undo for question edits: an editor keeps and reads the history of questions on their desk only; students see nothing.
select tests.create_user('eh-ed@test.bt', 'English editor') as e \gset
select tests.create_user('eh-other@test.bt', 'Other editor') as o \gset
select tests.create_user('eh-stu@test.bt', 'Student') as s \gset
select id as pe_en from public.subjects where slug = 'english-communication' \gset
insert into public.questions (id, stage, question_type, stem, model_answer, marks, subject_id, status, origin)
values ('00000000-0000-4000-8000-0000000f1001', 'PE', 'short_answer', 'Edit history test question.', 'A model answer.', 1, :'pe_en', 'awaiting_review', 'ai_variation');
insert into public.editor_assignments (user_id, desk) values (:'e', 'english'), (:'o', 'dzongkha');

set local role authenticated;
select tests.login(:'e');
insert into public.question_edit_history (question_id, editor_id, snapshot) values ('00000000-0000-4000-8000-0000000f1001', :'e', '{"stem":"old"}');
select tests.assert((select count(*) from public.question_edit_history) = 1, 'desk editor keeps and reads history of a question on their desk');
-- cannot write history in someone else's name
do $$ begin
  insert into public.question_edit_history (question_id, editor_id, snapshot) values ('00000000-0000-4000-8000-0000000f1001', gen_random_uuid(), '{}');
  raise exception 'wrote history as someone else';
exception when others then if sqlerrm = 'wrote history as someone else' then raise; end if; end $$;
select tests.login(:'o');
select tests.assert((select count(*) from public.question_edit_history) = 0, 'an editor of another desk cannot read it');
select tests.login(:'s');
select tests.assert((select count(*) from public.question_edit_history) = 0, 'a student cannot read it');
reset role;
rollback;

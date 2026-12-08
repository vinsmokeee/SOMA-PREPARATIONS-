begin;
-- A desk editor can send an AI-written question for review and verify it (used by "edit, save, ready to publish").
select tests.create_user('av-admin@test.bt', 'Admin') as a \gset
select tests.create_user('av-ed@test.bt', 'English editor') as e \gset
insert into public.user_roles (user_id, role) values (:'a', 'super_admin');
select id as pe_en from public.subjects where slug = 'english-communication' \gset
insert into public.questions (id, stage, question_type, stem, model_answer, marks, subject_id, status, origin)
values ('00000000-0000-4000-8000-0000000f0001', 'PE', 'short_answer', 'Auto-verify test, AI written.', 'A model answer.', 1, :'pe_en', 'ai_generated', 'ai_variation'),
       ('00000000-0000-4000-8000-0000000f0002', 'PE', 'short_answer', 'Auto-verify test, no answer yet.', null, 1, :'pe_en', 'revision_requested', 'ai_variation');
insert into public.editor_assignments (user_id, desk) values (:'e', 'english');

set local role authenticated;
select tests.login(:'e');
select tests.assert(public.review_question('00000000-0000-4000-8000-0000000f0001', 'submit') = 'awaiting_review', 'editor sends an AI-written question for review');
select tests.assert(public.review_question('00000000-0000-4000-8000-0000000f0001', 'verify') = 'verified', 'editor verifies it, so it waits for the founder');
select tests.assert((select verified_by = :'e'::uuid from public.questions where id = '00000000-0000-4000-8000-0000000f0001'), 'verified by the editor');
-- an incomplete question cannot be verified
select public.review_question('00000000-0000-4000-8000-0000000f0002', 'submit');
do $$ begin
  perform public.review_question('00000000-0000-4000-8000-0000000f0002', 'verify');
  raise exception 'incomplete question was verified';
exception when others then
  if sqlerrm <> 'MODEL_ANSWER_REQUIRED' then raise; end if;
end $$;
reset role;
rollback;

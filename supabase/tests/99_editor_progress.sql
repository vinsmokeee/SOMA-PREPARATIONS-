begin;
-- Editor progress counter: numbers per desk and per editor, founder / user managers only.
select tests.create_user('ep-admin@test.bt', 'Admin') as a \gset
select tests.create_user('ep-editor@test.bt', 'Editor') as e \gset
select tests.create_user('ep-student@test.bt', 'Student') as s \gset
insert into public.user_roles (user_id, role) values (:'a', 'super_admin');
select id as pe_en from public.subjects where slug = 'english-communication' \gset
insert into public.questions (id, stage, question_type, stem, model_answer, marks, subject_id, status, origin, verified_by)
values ('00000000-0000-4000-8000-0000000e0001', 'PE', 'short_answer', 'Progress test one (English).', 'A model answer.', 1, :'pe_en', 'awaiting_review', 'original', null),
       ('00000000-0000-4000-8000-0000000e0002', 'PE', 'short_answer', 'Progress test two (English).', 'A model answer.', 1, :'pe_en', 'verified', 'original', :'e');
insert into public.editor_assignments (user_id, desk) values (:'e', 'english');
insert into public.content_reviews (entity_type, entity_id, reviewer_id, action, from_status, to_status)
values ('question', '00000000-0000-4000-8000-0000000e0002', :'e', 'approve', 'awaiting_review', 'verified');

set local role authenticated;
select tests.login(:'a');
select tests.assert(jsonb_array_length(public.admin_editor_progress() -> 'desks') = 6, 'progress lists all six desks');
select tests.assert((select (d ->> 'review')::int >= 1 and (d ->> 'verified')::int >= 1
                       from jsonb_array_elements(public.admin_editor_progress() -> 'desks') d where d ->> 'desk' = 'english'), 'english desk counts review and verified');
select tests.assert((select (x ->> 'reviewed')::int = 1 and (x ->> 'reviewed_7d')::int = 1
                       from jsonb_array_elements(public.admin_editor_progress() -> 'editors') x where x ->> 'email' = 'ep-editor@test.bt'), 'editor review is counted');
select tests.assert((public.admin_editor_progress() ->> 'no_desk_waiting')::int >= 0, 'no-desk count is returned');

-- an editor or a student gets nothing
select tests.login(:'e');
select tests.assert(public.admin_editor_progress() = '{}'::jsonb, 'an editor cannot see the progress of others');
select tests.login(:'s');
select tests.assert(public.admin_editor_progress() = '{}'::jsonb, 'a student gets nothing');
reset role;
rollback;

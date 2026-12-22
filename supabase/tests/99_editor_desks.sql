begin;
-- Editor desks: an editor sees and reviews only the questions on their desk; access is given by e-mail.
select tests.create_user('ed-admin@test.bt', 'Admin') as a \gset
select tests.create_user('ed-dz@test.bt', 'Dzongkha editor') as e \gset
select tests.create_user('ed-none@test.bt', 'Student') as s \gset
insert into public.user_roles (user_id, role) values (:'a', 'super_admin');
select id as pe_dz from public.subjects where slug = 'dzongkha-communication' \gset
select id as pe_en from public.subjects where slug = 'english-communication' \gset
select id as t3 from public.exam_papers where code = 'me-technical-3' \gset
select id as micro from public.specialisations where code = 'microbiology' \gset

insert into public.questions (id, stage, question_type, stem, model_answer, marks, subject_id, status, origin)
values ('00000000-0000-4000-8000-0000000d0001', 'PE', 'short_answer', 'ཚིག་འདི་གི་དོན་ག་ཅི་སྨོ? (desk test)', 'དཔེ།', 1, :'pe_dz', 'awaiting_review', 'original'),
       ('00000000-0000-4000-8000-0000000d0002', 'PE', 'short_answer', 'Explain the word (desk test, English).', 'A model answer.', 1, :'pe_en', 'awaiting_review', 'original');
insert into public.questions (id, stage, question_type, stem, marks, paper_id, specialisation_id, status, origin, flagged, flag_note)
values ('00000000-0000-4000-8000-0000000d0003', 'ME', 'short_answer', 'Name the stain used for bacteria (desk test).', 5, :'t3', :'micro', 'draft', 'historical_official', true, 'Claude was not sure');

select tests.assert((select desks = '{dzongkha,pe}' from public.questions where id = '00000000-0000-4000-8000-0000000d0001'), 'PE Dzongkha question is on the Dzongkha and PE desks');
select tests.assert((select desks = '{english,pe}' from public.questions where id = '00000000-0000-4000-8000-0000000d0002'), 'PE English question is on the English and PE desks');
select tests.assert((select desks = '{english,microbiology}' from public.questions where id = '00000000-0000-4000-8000-0000000d0003'), 'English-written Microbiology question is on the Microbiology and English desks');

-- access by e-mail: existing account -> granted; unknown e-mail -> invitation, claimed at sign-up
set local role authenticated;
select tests.login(:'a');
select tests.assert(public.grant_editor_desk(' ED-dz@test.bt ', 'dzongkha') = 'granted', 'existing account is granted the desk');
select tests.assert(public.grant_editor_desk('later@test.bt', 'microbiology') = 'invited', 'unknown e-mail becomes an invitation');
select tests.assert((select count(*) = 2 from public.list_editors()), 'admin lists editors and invitations');
reset role;
select tests.create_user('later@test.bt', 'Later') as l \gset
select tests.assert((select count(*) = 1 from public.editor_assignments where user_id = :'l' and desk = 'microbiology'), 'invitation is claimed when the account is created');
select tests.assert((select count(*) = 0 from public.editor_invites where email = 'later@test.bt'), 'claimed invitation is removed');

-- a student cannot give access
set local role authenticated;
select tests.login(:'s');
do $$ begin
  perform public.grant_editor_desk('x@test.bt', 'pe');
  raise exception 'student was able to grant a desk';
exception when insufficient_privilege then null;
end $$;
select tests.assert((select count(*) = 0 from public.questions where id::text like '00000000-0000-4000-8000-0000000d%'), 'a student sees none of these questions');
select tests.assert((public.desk_counts('pe') ->> 'all')::int = 0 and (public.desk_counts('dzongkha') ->> 'all')::int = 0, 'a student gets no desk counts');

-- the Dzongkha editor sees only the Dzongkha question and can edit, flag and verify it
select tests.login(:'e');
select tests.assert(public.my_desks() = '{dzongkha}', 'editor desks');
select tests.assert(not public.is_staff(), 'an editor is not staff');
select tests.assert((select array_agg(id::text order by id) from public.questions where id::text like '00000000-0000-4000-8000-0000000d%')
                    = array['00000000-0000-4000-8000-0000000d0001'], 'editor sees only the question on their desk');
with u as (update public.questions set model_answer = 'དཔེ་ཅིག' where id = '00000000-0000-4000-8000-0000000d0002' returning 1)
select tests.assert((select count(*) = 0 from u), 'editor cannot change a question on another desk');
with u as (update public.questions set model_answer = 'དཔེ་ཅིག།' where id = '00000000-0000-4000-8000-0000000d0001' returning 1)
select tests.assert((select count(*) = 1 from u), 'editor can edit a question on their desk');
select public.set_question_flag('00000000-0000-4000-8000-0000000d0001', true, 'check the meaning');
select tests.assert((select flagged from public.questions where id = '00000000-0000-4000-8000-0000000d0001'), 'editor can flag');
select tests.assert((public.desk_counts('dzongkha') ->> 'flagged')::int = 1, 'flagged count');
select tests.assert(jsonb_array_length(public.desk_questions('dzongkha', 'flagged') -> 'rows') = 1, 'flagged list');
select tests.assert((public.desk_counts('microbiology') ->> 'all')::int = 0, 'editor sees nothing on another desk');
select public.set_question_flag('00000000-0000-4000-8000-0000000d0001', false);
select tests.assert(public.review_question('00000000-0000-4000-8000-0000000d0001', 'verify') = 'verified', 'editor can verify a question on their desk');
do $$ begin
  perform public.review_question('00000000-0000-4000-8000-0000000d0001', 'publish');
  raise exception 'editor was able to publish';
exception when others then
  if sqlerrm like '%editor was able%' then raise; end if;
end $$;
select tests.assert((select status = 'verified' from public.questions where id = '00000000-0000-4000-8000-0000000d0001'), 'publishing stays with the founder');

-- the super administrator sees every desk and publishes
select tests.login(:'a');
select tests.assert((select count(*) from unnest(public.my_desks()) d where d !~ '^(sp|gr)-') = 6, 'super admin has all six main desks');
select tests.assert((public.desk_counts('microbiology') ->> 'needs_answers')::int = 1, 'question without an answer is listed under Needs answers');
select tests.assert(public.review_question('00000000-0000-4000-8000-0000000d0001', 'publish') = 'published', 'super admin publishes');

-- a flagged PUBLISHED question is listed and counted under Flagged too (founder, 22 Dec 2026)
select public.set_question_flag('00000000-0000-4000-8000-0000000d0001', true, 'check again');
select tests.assert((public.desk_counts('dzongkha') ->> 'flagged')::int = 1, 'published flagged question is counted');
select tests.assert(public.desk_questions('dzongkha', 'flagged') -> 'rows' -> 0 ->> 'status' = 'published', 'published flagged question is listed');
select public.set_question_flag('00000000-0000-4000-8000-0000000d0001', false);

-- a desk editor can re-edit a question after it was published (founder, 12 Dec 2026)
select tests.login(:'e');
update public.questions set stem = stem || ' (edited again)' where id = '00000000-0000-4000-8000-0000000d0001';
select tests.assert((select stem like '%(edited again)' and status = 'published' from public.questions where id = '00000000-0000-4000-8000-0000000d0001'), 'editor re-edits a published question on their desk; it stays published');
select tests.login(:'a');

-- access removed
select public.revoke_editor_desk('ed-dz@test.bt', 'dzongkha');
select tests.login(:'e');
select tests.assert((select count(*) = 0 from public.questions where id::text like '00000000-0000-4000-8000-0000000d%'), 'removed editor sees nothing');
reset role;

-- language desks: any subject, by the language the question is written in
select question_desks_test.d from (select public.question_desks('ME'::public.exam_stage, null, null, null, 'Explain the role of a civil servant.', 'A model answer.', null) d) question_desks_test \gset
select tests.assert(:'d' = '{english}', 'an English ME question of any subject is on the English desk');
select question_desks_test.d from (select public.question_desks('ME'::public.exam_stage, null, null, null, 'འབྲུག་གི་རྒྱལ་ཁབ་ནི་ག་ཅི་སྨོ།', null, null) d) question_desks_test \gset
select tests.assert(:'d' = '{dzongkha}', 'a question written in Dzongkha is on the Dzongkha desk');
rollback;

begin;
-- Progress follows the current subject (founder, 1 Dec 2026): a Paper III mock and marked answer from one subject must
-- not show as progress after the account switches to another subject; switching back shows them again. Students are
-- locked to one subject once confirmed, so the switcher here is staff (the founder's own case).
select tests.create_user('ps-stu@test.bt', 'Switcher') as s \gset
select tests.create_user('ps-exp@test.bt', 'Expert') as x \gset
insert into public.user_roles (user_id, role) values (:'s', 'super_admin');
select id as tech from public.exam_categories where code = 'technical' \gset
select id as s_med from public.specialisations where name = 'MBBS / Medicine' \gset
select id as s_agri from public.specialisations where name = 'Agriculture' \gset
select id as t3 from public.exam_papers where code = 'me-technical-3' \gset
update public.profiles set entry_category_id = :'tech', specialisation_id = :'s_med', entry_confirmed_at = now() where id = :'s';

insert into public.questions (id, stage, question_type, stem, marks, paper_id, specialisation_id, status, origin, verified_by, verified_at)
values ('00000000-0000-4000-8000-0000000b0001', 'ME', 'short_answer', 'PS medicine question about hypertension (progress test).', 5, :'t3', :'s_med', 'verified', 'original', :'x', now());
update public.questions set status = 'published' where id = '00000000-0000-4000-8000-0000000b0001';
insert into public.exams (id, slug, title, stage, kind, paper_id, duration_minutes, total_marks, status)
values ('00000000-0000-4000-8000-0000000b0002', 'ps-mock', 'Paper III mock', 'ME', 'mock', :'t3', 60, 5, 'draft');
insert into public.exam_questions (id, exam_id, question_id, position) values ('00000000-0000-4000-8000-0000000b0003', '00000000-0000-4000-8000-0000000b0002', '00000000-0000-4000-8000-0000000b0001', 1);
update public.exams set status = 'published' where id = '00000000-0000-4000-8000-0000000b0002';
insert into public.exam_attempts (id, exam_id, user_id, status, submitted_at, deadline_at)
values ('00000000-0000-4000-8000-0000000b0004', '00000000-0000-4000-8000-0000000b0002', :'s', 'submitted', now(), now() + interval '1 hour');
insert into public.attempt_answers (id, attempt_id, exam_question_id, text_answer)
values ('00000000-0000-4000-8000-0000000b0005', '00000000-0000-4000-8000-0000000b0004', '00000000-0000-4000-8000-0000000b0003', 'An answer.');
insert into public.evaluations (answer_id, method, evaluator_id, status, score, max_score, completed_at)
values ('00000000-0000-4000-8000-0000000b0005', 'expert', :'x', 'completed', 3, 5, now());

set local role authenticated;
select tests.login(:'s');
select tests.assert((select (p ->> 'marked')::int = 1 and (p ->> 'recent')::numeric = 60 and jsonb_array_length(p -> 'mocks') = 1
  from jsonb_array_elements(public.my_me_progress()) p where (p ->> 'number')::int = 3), 'Medicine: own mock and marked answer count');

reset role;
update public.profiles set specialisation_id = :'s_agri' where id = :'s';
set local role authenticated;
select tests.login(:'s');
select tests.assert((select (p ->> 'marked')::int = 0 and p ->> 'recent' is null and jsonb_array_length(p -> 'mocks') = 0
  from jsonb_array_elements(public.my_me_progress()) p where (p ->> 'number')::int = 3), 'after switching to Agriculture, Paper III progress starts at zero');

reset role;
update public.profiles set specialisation_id = :'s_med' where id = :'s';
set local role authenticated;
select tests.login(:'s');
select tests.assert((select (p ->> 'marked')::int = 1 and jsonb_array_length(p -> 'mocks') = 1
  from jsonb_array_elements(public.my_me_progress()) p where (p ->> 'number')::int = 3), 'switching back shows the Medicine progress again (nothing deleted)');
rollback;

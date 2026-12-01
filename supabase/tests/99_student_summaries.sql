begin;
-- Precomputed summaries must never be stale: after every kind of change the cached answer equals a fresh computation.
select tests.create_user('ss-stu@test.bt', 'Cached') as s \gset
select tests.create_user('ss-exp@test.bt', 'Expert') as x \gset
insert into public.user_roles (user_id, role) values (:'s', 'super_admin');  -- staff, so the subject can be switched
select id as tech from public.exam_categories where code = 'technical' \gset
select id as s_med from public.specialisations where name = 'MBBS / Medicine' \gset
select id as s_agri from public.specialisations where name = 'Agriculture' \gset
select id as t3 from public.exam_papers where code = 'me-technical-3' \gset
update public.profiles set entry_category_id = :'tech', specialisation_id = :'s_med', entry_confirmed_at = now() where id = :'s';

insert into public.questions (id, stage, question_type, stem, marks, paper_id, specialisation_id, status, origin, verified_by, verified_at)
values ('00000000-0000-4000-8000-0000000c0001', 'ME', 'short_answer', 'SS medicine question (summary test).', 5, :'t3', :'s_med', 'verified', 'original', :'x', now());
update public.questions set status = 'published' where id = '00000000-0000-4000-8000-0000000c0001';
insert into public.exams (id, slug, title, stage, kind, paper_id, duration_minutes, total_marks, status)
values ('00000000-0000-4000-8000-0000000c0002', 'ss-mock', 'Paper III mock', 'ME', 'mock', :'t3', 60, 5, 'draft');
insert into public.exam_questions (id, exam_id, question_id, position) values ('00000000-0000-4000-8000-0000000c0003', '00000000-0000-4000-8000-0000000c0002', '00000000-0000-4000-8000-0000000c0001', 1);
update public.exams set status = 'published' where id = '00000000-0000-4000-8000-0000000c0002';

create temp table same (label text, ok boolean);
create temp table cfg as select :'t3'::uuid as p3;
grant select on cfg to authenticated;
grant all on same to authenticated;
-- cached (as the student) vs fresh (computed by the original functions for the same signed-in student)
create or replace function pg_temp.check_same(_label text) returns void language plpgsql as $$
declare c jsonb; f jsonb; p uuid := (select p3 from cfg);
begin
  c := jsonb_build_array(public.my_me_progress(), public.my_me_progress(p), public.practice_options('ME'), public.practice_options('PE'));
  perform set_config('role', 'postgres', true);
  f := jsonb_build_array(public.my_me_progress_fresh(null), public.my_me_progress_fresh(p), public.practice_options_fresh('ME'), public.practice_options_fresh('PE'));
  perform set_config('role', 'authenticated', true);
  insert into same values (_label, c = f);
end $$;

set local role authenticated;
select tests.login(:'s');
select pg_temp.check_same('first call');
select pg_temp.check_same('second call (from cache)');

-- an attempt and a marked answer
reset role;
insert into public.exam_attempts (id, exam_id, user_id, status, submitted_at, deadline_at)
values ('00000000-0000-4000-8000-0000000c0004', '00000000-0000-4000-8000-0000000c0002', :'s', 'submitted', now(), now() + interval '1 hour');
insert into public.attempt_answers (id, attempt_id, exam_question_id, text_answer)
values ('00000000-0000-4000-8000-0000000c0005', '00000000-0000-4000-8000-0000000c0004', '00000000-0000-4000-8000-0000000c0003', 'An answer.');
set local role authenticated;
select tests.login(:'s');
select pg_temp.check_same('after an answer');
select tests.assert((select (p ->> 'marked')::int = 0 from jsonb_array_elements(public.my_me_progress()) p where (p ->> 'number')::int = 3), 'not marked yet');

reset role;
insert into public.evaluations (answer_id, method, evaluator_id, status, score, max_score, completed_at)
values ('00000000-0000-4000-8000-0000000c0005', 'expert', :'x', 'completed', 4, 5, now());
set local role authenticated;
select tests.login(:'s');
select pg_temp.check_same('after marking');
select tests.assert((select (p ->> 'marked')::int = 1 and (p ->> 'recent')::numeric = 80 from jsonb_array_elements(public.my_me_progress()) p where (p ->> 'number')::int = 3), 'marked answer shows at once (80%)');

-- a new question published by staff (content change)
reset role;
insert into public.questions (stage, question_type, stem, marks, paper_id, specialisation_id, status, origin, verified_by, verified_at)
values ('ME', 'essay', 'SS second medicine question (summary test).', 10, :'t3', :'s_med', 'verified', 'original', :'x', now());
update public.questions set status = 'published' where stem = 'SS second medicine question (summary test).';
set local role authenticated;
select tests.login(:'s');
select pg_temp.check_same('after publishing a question');

-- subject switch, and switching back
reset role;
update public.profiles set specialisation_id = :'s_agri' where id = :'s';
set local role authenticated;
select tests.login(:'s');
select pg_temp.check_same('after switching subject');
select tests.assert((select (p ->> 'marked')::int = 0 from jsonb_array_elements(public.my_me_progress()) p where (p ->> 'number')::int = 3), 'other subject starts at zero');
reset role;
update public.profiles set specialisation_id = :'s_med' where id = :'s';
set local role authenticated;
select tests.login(:'s');
select pg_temp.check_same('after switching back');

-- premium granted (access part of the key)
reset role;
insert into public.entitlements (user_id, package_id, source) select :'s', id, 'complimentary' from public.packages where slug = 'pe-me-premium';
set local role authenticated;
select tests.login(:'s');
select pg_temp.check_same('after premium is granted');

-- another student never sees this student's summary
reset role;
select tests.create_user('ss-oth@test.bt', 'Other') as o \gset
update public.profiles set entry_category_id = :'tech', specialisation_id = :'s_med', entry_confirmed_at = now() where id = :'o';
set local role authenticated;
select tests.login(:'o');
select tests.assert((select (p ->> 'marked')::int = 0 from jsonb_array_elements(public.my_me_progress()) p where (p ->> 'number')::int = 3), 'another student sees only their own progress');

reset role;
select tests.assert((select bool_and(ok) from same), 'cached summaries equal fresh ones after every change: ' || (select string_agg(label, ', ') from same where not ok));
rollback;

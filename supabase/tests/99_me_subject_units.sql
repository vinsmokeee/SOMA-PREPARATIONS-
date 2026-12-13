begin;
select tests.create_user('su-boss@test.bt') as b \gset
select tests.create_user('su-student@test.bt') as s \gset
insert into public.user_roles (user_id, role) values (:'b', 'super_admin');
select id as p from public.exam_papers where code = 'me-general-1' \gset
insert into public.questions (stage, question_type, stem, marks, paper_id, status, origin, flagged)
values ('ME', 'short_answer', 'su one', 5, :'p', 'awaiting_review', 'original', true);
set local role authenticated;
select tests.login(:'b');
select tests.assert((select coalesce(sum(waiting), 0) >= 1 and coalesce(sum(flagged), 0) >= 1 from public.me_subject_units() where paper_code = 'me-general-1'), 'staff see waiting and flagged counts per paper');
select tests.login(:'s');
select tests.assert((select count(*) = 0 from public.me_subject_units()), 'a student gets nothing');
reset role;
rollback;

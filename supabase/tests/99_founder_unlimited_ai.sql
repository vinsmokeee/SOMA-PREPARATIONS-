-- The super administrator has no per-student AI limits; a normal student still has them (founder, 15 Dec 2026).
begin;
select tests.create_user('fu-stu@test.bt') as s \gset
select tests.create_user('fu-boss@test.bt') as b \gset
insert into public.user_roles (user_id, role) values (:'b', 'super_admin');
create temp table r (n int primary key, j jsonb);
grant all on r to authenticated;
set local role authenticated;
select tests.login(:'b');
insert into r values (1, public.my_evaluation_allowance());
select tests.login(:'s');
insert into r values (2, public.my_evaluation_allowance());
reset role;
select tests.assert((select (j ->> 'limit')::int = 100000 from r where n = 1), 'super administrator: no marking limit');
select tests.assert((select (j ->> 'limit')::int < 1000 from r where n = 2), 'student: normal limit');
select tests.assert((public.ai_gate(:'b', 'evaluation') is null or (public.ai_gate(:'b', 'evaluation') ->> 'reason') not in ('daily_limit', 'student_spend')), 'super administrator: not held by the daily or personal limit');
rollback;

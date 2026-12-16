-- desk_progress(): counts waiting and published questions per editor desk; only for people who manage users.
begin;
select tests.create_user('dp-stu@test.bt') as s \gset
select tests.create_user('dp-boss@test.bt') as b \gset
insert into public.user_roles (user_id, role) values (:'b', 'super_admin');
create temp table r (n int primary key, j jsonb);
grant all on r to authenticated;
set local role authenticated;
select tests.login(:'b');
insert into r values (1, (select coalesce(jsonb_agg(to_jsonb(p)), '[]') from public.desk_progress() p));
select tests.login(:'s');
insert into r values (2, (select coalesce(jsonb_agg(to_jsonb(p)), '[]') from public.desk_progress() p));
reset role;
select tests.assert((select jsonb_typeof(j) = 'array' from r where n = 1), 'super administrator gets the list');
select tests.assert((select j = '[]'::jsonb from r where n = 2), 'a student gets nothing');
rollback;

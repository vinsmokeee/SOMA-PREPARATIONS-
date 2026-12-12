begin;
-- The admin Students list: labels (PE / ME / Free), search by name or ID number, staff only.
insert into auth.users (id, email, raw_user_meta_data) values
  ('00000000-0000-4000-8000-0000000000d1', 'sl-pe@test.bt', '{"full_name":"Pema Listed","citizen_id":"20202000001"}'),
  ('00000000-0000-4000-8000-0000000000d2', 'sl-free@test.bt', '{"full_name":"Tashi Free","citizen_id":"20202000002"}');
select tests.create_user('sl-boss@test.bt') as b \gset
select tests.create_user('sl-student@test.bt') as s \gset
insert into public.user_roles (user_id, role) values (:'b', 'super_admin');
select public.admin_grant_subscription('00000000-0000-4000-8000-0000000000d1', (select id from public.packages where slug = 'pe-premium'), 30, 'complimentary', 'test') where false;
insert into public.entitlements (user_id, package_id, status, source, starts_at, ends_at)
  values ('00000000-0000-4000-8000-0000000000d1', (select id from public.packages where slug = 'pe-premium'), 'active', 'complimentary', now() - interval '1 day', now() + interval '30 days');
set local role authenticated;
select tests.login(:'b');
select tests.assert((select has_pe and not has_me from public.admin_students_list(null, 'name', 'all') where email = 'sl-pe@test.bt'), 'PE student is labelled PE');
select tests.assert((select not has_pe and not has_me from public.admin_students_list(null, 'name', 'all') where email = 'sl-free@test.bt'), 'student without a package is Free');
select tests.assert((select count(*) from public.admin_students_list('Pema', 'name', 'all')) = 1, 'search by name');
select tests.assert((select count(*) from public.admin_students_list('2020200000', 'id', 'all')) = 2, 'search by the start of the ID number');
select tests.assert((select count(*) from public.admin_students_list('20202000002', 'id', 'free')) = 1, 'ID search with the Free filter');
select tests.assert((select count(*) from public.admin_students_list('2020200', 'id', 'pe')) = 1, 'PE filter');
select tests.assert((select count(*) from public.admin_students_list('%', 'name', 'all')) = 0, 'a percent sign is not a wildcard');
select tests.login(:'s');
select tests.assert_fails($$select * from public.admin_students_list()$$, 'a student cannot list students');
reset role;
rollback;

begin;
-- Two-step login for staff (7 Dec 2026): with two-step login switched on, staff powers need a session where the
-- code was entered (aal2). Password-only sessions (aal1) are treated as a student everywhere in the database.
select tests.create_user('ts-boss@test.bt') as boss \gset
select tests.create_user('ts-editor@test.bt') as editor \gset
select tests.create_user('ts-student@test.bt') as stu \gset
insert into public.user_roles (user_id, role) values (:'boss', 'super_admin');
insert into public.user_roles (user_id, role) select :'editor', r from unnest(enum_range(null::public.app_role)) r
  where r::text not in ('student', 'super_admin') limit 1;

set local role authenticated;
-- Before two-step login: unchanged behaviour
select tests.login(:'boss');
select tests.assert(public.is_super_admin() and public.is_staff() and public.has_permission('settings.manage'), 'no two-step: super admin works with the password');
select tests.assert(not public.my_two_step_on(), 'no two-step: reported off');
select tests.assert((select count(*) from public.questions) >= 0 and exists (select 1 from public.my_permissions()), 'no two-step: permissions listed');
select tests.login(:'editor');
select tests.assert(public.is_staff(), 'editor without two-step keeps staff access');
select tests.login(:'stu');
select tests.assert(not public.is_staff() and not public.has_permission('settings.manage') and public.has_role('student'), 'student unchanged');

-- An unfinished set-up (unverified factor) changes nothing
reset role;
insert into auth.mfa_factors (user_id, status) values (:'boss', 'unverified');
set local role authenticated;
select tests.login(:'boss');
select tests.assert(public.is_super_admin(), 'unverified factor: no change');

-- Two-step login switched on
reset role;
insert into auth.mfa_factors (user_id, status) values (:'boss', 'verified');
set local role authenticated;
select tests.login(:'boss');
select tests.set_claims(jsonb_build_object('sub', :'boss', 'aal', 'aal1'));
select tests.assert(public.my_two_step_on(), 'two-step reported on');
select tests.assert(not public.is_super_admin(), 'password only: not super admin');
select tests.assert(not public.is_staff(), 'password only: not staff');
select tests.assert(not public.has_permission('settings.manage') and not public.has_permission('payments.verify'), 'password only: no permissions');
select tests.assert(not exists (select 1 from public.my_permissions()), 'password only: permission list empty');
select tests.assert(not exists (select 1 from public.questions), 'password only: question bank hidden');
select tests.assert(not exists (select 1 from public.app_settings where not is_public), 'password only: private settings hidden');
select tests.set_claims(jsonb_build_object('sub', :'boss'));
select tests.assert(not public.is_super_admin(), 'no aal claim counts as password only');
select tests.set_claims(jsonb_build_object('sub', :'boss', 'aal', 'aal2'));
select tests.assert(public.is_super_admin() and public.is_staff() and public.has_permission('settings.manage'), 'code entered (aal2): full access again');
select tests.assert(exists (select 1 from public.my_permissions()), 'code entered: permissions listed');
select tests.login(:'boss');

-- Other accounts are not affected by the founder's two-step login
select tests.login(:'editor');
select tests.assert(public.is_staff(), 'other staff unaffected');
-- A student who sets it up keeps student access with just the password
reset role;
insert into auth.mfa_factors (user_id, status) values (:'stu', 'verified');
set local role authenticated;
select tests.login(:'stu');
select tests.set_claims(jsonb_build_object('sub', :'stu', 'aal', 'aal1'));
select tests.assert(public.has_role('student'), 'student role never needs the code');
select tests.login(null);
reset role;
-- The server (no user) is unchanged
select tests.login(null);
select tests.assert(public.staff_mfa_ok(), 'server context: unchanged');
rollback;

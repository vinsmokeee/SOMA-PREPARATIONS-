-- One login per student (founder, 8 Dec 2026): a new sign-in signs the other device out; staff exempt; stale rows do not count.
begin;
select tests.create_user('od-stu@test.bt', 'Student') as s \gset
select tests.create_user('od-staff@test.bt') as b \gset
insert into public.user_roles (user_id, role) values (:'b', 'super_admin');
select tests.assert(((select value ->> 'max_concurrent_sessions' from public.app_settings where key = 'security.config')::int) = 1, 'live setting: one device at a time');
insert into auth.sessions (id, user_id) values
  ('6f000000-0000-4000-8000-000000000001', :'s'), ('6f000000-0000-4000-8000-000000000002', :'s'),
  ('6f000000-0000-4000-8000-0000000000b1', :'b'), ('6f000000-0000-4000-8000-0000000000b2', :'b');

set local role authenticated;
select tests.login(:'s');
select tests.set_claims(jsonb_build_object('session_id', '6f000000-0000-4000-8000-000000000001'));
select public.touch_session('6f000000-0000-4000-8000-000000000001', repeat('a', 64), 'Safari on iPhone', 'BT', 'Mozilla/5.0 (iPhone) Safari', true);
-- Laptop signs in: the phone is signed out.
select tests.set_claims(jsonb_build_object('session_id', '6f000000-0000-4000-8000-000000000002'));
select tests.assert(((public.touch_session('6f000000-0000-4000-8000-000000000002', repeat('b', 64), 'Chrome on Windows', 'BT', 'Mozilla/5.0 (Windows NT 10.0) Chrome', true)) ->> 'signed_out_others')::int = 1, 'laptop sign-in signs the phone out');
reset role;
select tests.assert((select revoked_at is not null from public.user_sessions where id = '6f000000-0000-4000-8000-000000000001'), 'phone session revoked');
select tests.assert((select count(*) from auth.sessions where id = '6f000000-0000-4000-8000-000000000001') = 0, 'phone login really ended');
select tests.assert((select revoked_at is null from public.user_sessions where id = '6f000000-0000-4000-8000-000000000002'), 'laptop stays signed in');
-- The phone comes back: now the laptop is signed out (works both ways).
insert into auth.sessions (id, user_id) values ('6f000000-0000-4000-8000-000000000003', :'s');
set local role authenticated; select tests.login(:'s');
select tests.set_claims(jsonb_build_object('session_id', '6f000000-0000-4000-8000-000000000003'));
select tests.assert(((public.touch_session('6f000000-0000-4000-8000-000000000003', repeat('a', 64), 'Safari on iPhone', 'BT', 'Mozilla/5.0 (iPhone) Safari', true)) ->> 'signed_out_others')::int = 1, 'phone again signs the laptop out');
select tests.assert((select count(*) from public.user_sessions where user_id = :'s' and revoked_at is null) = 1, 'exactly one live login');
-- A login that was already ended (normal sign-out) does not count and gives no false "signed out" notice.
reset role;
delete from auth.sessions where id = '6f000000-0000-4000-8000-000000000003';
insert into auth.sessions (id, user_id) values ('6f000000-0000-4000-8000-000000000004', :'s');
set local role authenticated; select tests.login(:'s');
select tests.set_claims(jsonb_build_object('session_id', '6f000000-0000-4000-8000-000000000004'));
select tests.assert(((public.touch_session('6f000000-0000-4000-8000-000000000004', repeat('a', 64), 'Safari on iPhone', 'BT', 'Mozilla/5.0 (iPhone) Safari', true)) ->> 'signed_out_others')::int = 0, 'signing out and in again on the same phone signs nobody out');

-- Staff are exempt: two devices stay signed in.
select tests.login(:'b');
select tests.set_claims(jsonb_build_object('session_id', '6f000000-0000-4000-8000-0000000000b1'));
select public.touch_session('6f000000-0000-4000-8000-0000000000b1', repeat('c', 64), 'Safari on iPhone', 'BT', 'Mozilla/5.0 (iPhone) Safari', true);
select tests.set_claims(jsonb_build_object('session_id', '6f000000-0000-4000-8000-0000000000b2'));
select public.touch_session('6f000000-0000-4000-8000-0000000000b2', repeat('d', 64), 'Chrome on Windows', 'BT', 'Mozilla/5.0 (Windows NT 10.0) Chrome', true);
select tests.assert((select count(*) from public.user_sessions where user_id = :'b' and revoked_at is null) = 2, 'staff can stay signed in on two devices');
select tests.set_claims('{}');
rollback;

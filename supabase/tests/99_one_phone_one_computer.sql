-- One phone + one computer per account (founder, 8 Dec 2026).
begin;
select tests.create_user('opc-stu@test.bt', 'Student') as s \gset
select tests.assert(public.device_kind('Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) Safari') = 'phone', 'iPhone is a phone');
select tests.assert(public.device_kind('Mozilla/5.0 (Linux; Android 14; Pixel 8) Chrome/120') = 'phone', 'Android (its UA also says Linux) is a phone');
select tests.assert(public.device_kind('Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/120') = 'computer', 'Windows is a computer');
select tests.assert(public.device_kind('Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) Safari') = 'computer', 'Mac is a computer');
select tests.assert(public.device_kind('ua') is null and public.device_kind(null) is null, 'unknown user agent has no kind');

set local role authenticated;
select tests.login(:'s');
-- Phone 1 and computer 1: both stay signed in.
select tests.set_claims(jsonb_build_object('session_id', '6f000000-0000-4000-8000-000000000001'));
select public.touch_session('6f000000-0000-4000-8000-000000000001', repeat('a', 64), 'Safari on iPhone', 'BT', 'Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) Safari', true);
select tests.set_claims(jsonb_build_object('session_id', '6f000000-0000-4000-8000-000000000002'));
select public.touch_session('6f000000-0000-4000-8000-000000000002', repeat('b', 64), 'Chrome on Windows', 'BT', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/120', true);
select tests.assert((select count(*) from public.user_sessions where user_id = :'s' and revoked_at is null) = 2, 'one phone and one computer are both allowed');
-- A second phone signs out the first phone only.
select tests.set_claims(jsonb_build_object('session_id', '6f000000-0000-4000-8000-000000000003'));
select public.touch_session('6f000000-0000-4000-8000-000000000003', repeat('c', 64), 'Chrome on Android', 'BT', 'Mozilla/5.0 (Linux; Android 14; Pixel 8) Chrome/120', true);
select tests.assert((select revoked_at is not null from public.user_sessions where id = '6f000000-0000-4000-8000-000000000001'), 'first phone signed out');
select tests.assert((select revoked_at is null from public.user_sessions where id = '6f000000-0000-4000-8000-000000000002'), 'computer stays signed in');
select tests.assert((select revoked_at is null from public.user_sessions where id = '6f000000-0000-4000-8000-000000000003'), 'new phone is signed in');
-- A second computer signs out the first computer only.
select tests.set_claims(jsonb_build_object('session_id', '6f000000-0000-4000-8000-000000000004'));
select public.touch_session('6f000000-0000-4000-8000-000000000004', repeat('d', 64), 'Safari on Mac', 'BT', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) Safari', true);
select tests.assert((select revoked_at is not null from public.user_sessions where id = '6f000000-0000-4000-8000-000000000002'), 'first computer signed out');
select tests.assert((select revoked_at is null from public.user_sessions where id = '6f000000-0000-4000-8000-000000000003'), 'phone stays signed in');
select tests.assert((select count(*) from public.user_sessions where user_id = :'s' and revoked_at is null) = 2, 'still one phone and one computer');
select tests.assert((select count(*) from public.login_events where user_id = :'s' and kind = 'session_limit') = 2, 'each sign-out is logged');
select tests.set_claims('{}');
rollback;

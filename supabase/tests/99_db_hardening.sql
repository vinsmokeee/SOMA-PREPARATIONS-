-- Production readiness phase 2 (6 Dec 2026): account-sharing checks cannot be switched off by the caller,
-- coupons cannot be held on several orders, students cannot change their own active switch.
begin;
select tests.create_user('ph2-stu@test.bt', 'Student') as s \gset
select tests.create_user('ph2-boss@test.bt') as b \gset
insert into public.user_roles (user_id, role) values (:'b', 'super_admin');
update public.packages set status = 'available', price = 500, promo_price = null, until_exam = false, access_days = 30, promo_allowed = true
where slug in ('pe-premium', 'me-premium');
select id as pe from public.packages where slug = 'pe-premium' \gset
select id as me from public.packages where slug = 'me-premium' \gset
insert into public.coupons (code, kind, value, max_redemptions, per_user_limit) values ('ONEEACH', 'percent', 10, 50, 1);
-- Device rules strict enough that a second new device needs e-mail verification.
update public.app_settings set value = value || '{"max_devices_per_window": 1}'::jsonb where key = 'security.config';

set local role authenticated;

-- 1. "Verified" comes from the login token, not from the caller.
select tests.login(:'s');
select tests.set_claims(jsonb_build_object('session_id', '6e000000-0000-4000-8000-000000000001'));
select tests.assert(((public.touch_session('6e000000-0000-4000-8000-000000000001', repeat('1', 64), 'Phone', 'BT', 'ua', false)) ->> 'status') = 'ok', 'first device is fine');
select tests.set_claims(jsonb_build_object('session_id', '6e000000-0000-4000-8000-000000000002'));
select tests.assert(((public.touch_session('6e000000-0000-4000-8000-000000000002', repeat('2', 64), 'Laptop', 'BT', 'ua', true)) ->> 'status') = 'verify',
  'claiming "verified" without an e-mail sign-in in the token does not skip the check');
select tests.assert(not (select trusted from public.user_devices where device_key = repeat('2', 64)), 'device not marked trusted by the caller''s claim');

-- An e-mail sign-in older than 24 hours does not count.
select tests.set_claims(jsonb_build_object('session_id', '6e000000-0000-4000-8000-000000000002',
  'amr', jsonb_build_array(jsonb_build_object('method', 'otp', 'timestamp', extract(epoch from now())::bigint - 90000))));
select tests.assert(((public.touch_session('6e000000-0000-4000-8000-000000000002', repeat('2', 64), 'Laptop', 'BT', 'ua', true)) ->> 'status') = 'verify', 'old e-mail sign-in does not verify');
select tests.assert(not public.jwt_verified_by_email(), 'helper: old sign-in is not verified');

-- A password sign-in does not count; a fresh e-mail link does.
select tests.set_claims(jsonb_build_object('session_id', '6e000000-0000-4000-8000-000000000002',
  'amr', jsonb_build_array(jsonb_build_object('method', 'password', 'timestamp', extract(epoch from now())::bigint))));
select tests.assert(not public.jwt_verified_by_email(), 'password sign-in is not e-mail verification');
select tests.set_claims(jsonb_build_object('session_id', '6e000000-0000-4000-8000-000000000002',
  'amr', jsonb_build_array(jsonb_build_object('method', 'magiclink', 'timestamp', extract(epoch from now())::bigint))));
select tests.assert(((public.touch_session('6e000000-0000-4000-8000-000000000002', repeat('2', 64), 'Laptop', 'BT', 'ua', false)) ->> 'status') = 'ok', 'fresh e-mail link verifies');

-- 2. The session must be the one in the token: another id is ignored and nothing is recorded.
select tests.set_claims(jsonb_build_object('session_id', '6e000000-0000-4000-8000-000000000002'));
select tests.assert(((public.touch_session('6e000000-0000-4000-8000-0000000000ff', repeat('3', 64), 'Fake', 'BT', 'ua', true)) ->> 'status') = 'none', 'foreign session id refused');
select tests.assert((select count(*) from public.user_sessions where id = '6e000000-0000-4000-8000-0000000000ff') = 0, 'no session row for a foreign id');
select tests.set_claims('{}');

-- 3. Coupons: an open order holds the student's use of a one-per-student code.
select public.create_order(:'pe', 'ONEEACH') as ord1 \gset
select tests.assert(((public.quote_order(:'me', 'ONEEACH')) ->> 'coupon_ok')::boolean = false, 'code already held on another open order');
select tests.assert_fails(format($$select public.create_order(%L, 'ONEEACH')$$, :'me'), 'second order with the same one-per-student code refused');
-- Replacing the open order for the same package still works (the old reservation is released first).
select public.create_order(:'pe', 'ONEEACH') as ord2 \gset
select tests.assert((select count(*) from public.coupon_redemptions where user_id = :'s' and status = 'reserved') = 1, 'one reservation after replacing');
-- The coupon row is locked while an order is created (parallel orders cannot both take the last use).
reset role;
select tests.assert(pg_get_functiondef('public.create_order(uuid, text)'::regprocedure) ilike '%from public.coupons where code = upper(btrim(_code)) for update%', 'create_order locks the coupon');
set local role authenticated;

-- 4. Only staff can switch an account on or off.
select tests.login(:'s');
select tests.assert_fails(format($$update public.profiles set is_active = false where id = %L$$, :'s'), 'student cannot change is_active');
update public.profiles set full_name = 'Still Editable' where id = :'s';
select tests.assert((select full_name from public.profiles where id = :'s') = 'Still Editable', 'students can still edit their own name');
select tests.login(:'b');
update public.profiles set is_active = false where id = :'s';
select tests.assert(not (select is_active from public.profiles where id = :'s'), 'staff can deactivate');
select tests.login(:'s');
select tests.assert_fails(format($$update public.profiles set is_active = true where id = %L$$, :'s'), 'a deactivated student cannot re-activate themselves');

rollback;

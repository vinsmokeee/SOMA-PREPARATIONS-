-- Outage extension: one action extends every active subscription by N days (founder, 8 Dec 2026).
begin;
select tests.create_user('out-boss@test.bt') as b \gset
select tests.create_user('out-a@test.bt', 'Student') as a \gset
select tests.create_user('out-b@test.bt', 'Student') as c \gset
select tests.create_user('out-c@test.bt', 'Student') as d \gset
select tests.create_user('out-d@test.bt', 'Student') as e \gset
select tests.create_user('out-e@test.bt', 'Student') as f \gset
insert into public.user_roles (user_id, role) values (:'b', 'super_admin');
select id as pk from public.packages order by created_at limit 1 \gset
-- a: active, ends in 5 days. c: ended 1 day ago (inside the outage window). d: ended 20 days ago (before it).
-- e: suspended. f: revoked.
insert into public.entitlements (user_id, package_id, starts_at, ends_at, status, revoked_at) values
  (:'a', :'pk', now() - interval '30 days', now() + interval '5 days', 'active', null),
  (:'c', :'pk', now() - interval '30 days', now() - interval '1 day', 'active', null),
  (:'d', :'pk', now() - interval '60 days', now() - interval '20 days', 'active', null),
  (:'e', :'pk', now() - interval '30 days', now() + interval '5 days', 'suspended', null),
  (:'f', :'pk', now() - interval '30 days', now() + interval '5 days', 'revoked', now());

-- A student cannot use it.
set local role authenticated;
select tests.login(:'a');
select tests.assert_fails($$select public.admin_extend_all_preview(now() - interval '3 days')$$, 'student cannot preview');
select tests.assert_fails($$select public.admin_extend_all(2, now() - interval '3 days', 'outage', 2)$$, 'student cannot extend everyone');

select tests.login(:'b');
select tests.assert(public.admin_extend_all_preview(now() - interval '3 days') >= 2, 'preview counts the live subscription and the one that ended during the outage');
select tests.assert_fails($$select public.admin_extend_all(0, now() - interval '3 days', 'outage', 2)$$, '0 days refused');
select tests.assert_fails($$select public.admin_extend_all(31, now() - interval '3 days', 'outage', 2)$$, 'more than 30 days refused');
select tests.assert_fails($$select public.admin_extend_all(2, now() - interval '3 days', 'x', 2)$$, 'reason required');
select tests.assert_fails($$select public.admin_extend_all(2, now() + interval '1 day', 'outage', 2)$$, 'outage start in the future refused');
select public.admin_extend_all_preview(now() - interval '3 days') as n \gset
select tests.assert_fails(format($$select public.admin_extend_all(2, now() - interval '3 days', 'Outage 6-7 Dec', %s)$$, :n + 1), 'a changed count is refused');
select public.admin_extend_all(2, now() - interval '3 days', 'Outage 6-7 Dec', :n) as done \gset
select tests.assert(:done = :n, 'extended exactly the previewed number');
reset role;
select tests.assert((select ends_at from public.entitlements where user_id = :'a') > now() + interval '6 days 23 hours', 'live subscription +2 days');
select tests.assert((select ends_at from public.entitlements where user_id = :'c') > now() - interval '1 day' + interval '1 day 23 hours', 'subscription that ended in the outage is extended');
select tests.assert((select ends_at from public.entitlements where user_id = :'d') < now() - interval '19 days', 'subscription that ended before the outage is not touched');
select tests.assert((select ends_at from public.entitlements where user_id = :'e') < now() + interval '5 days 1 minute', 'suspended is not touched');
select tests.assert((select ends_at from public.entitlements where user_id = :'f') < now() + interval '5 days 1 minute', 'revoked is not touched');
select tests.assert((select count(*) from public.subscription_events where user_id = :'a' and kind = 'extended' and detail ->> 'bulk' = 'true') = 1, 'one history row for the student');
select tests.assert((select count(*) from public.notifications where user_id = :'a' and kind = 'subscription_extended') = 1, 'the student is notified once');
-- Double click: same days + reason again is refused.
set local role authenticated;
select tests.login(:'b');
select tests.assert_fails($$select public.admin_extend_all(2, now() - interval '3 days', 'Outage 6-7 Dec', 2)$$, 'the same extension twice in a row is refused');
rollback;

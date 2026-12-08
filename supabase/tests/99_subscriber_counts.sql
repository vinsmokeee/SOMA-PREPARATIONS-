-- Admin home subscriber totals: PE and ME separately, expired ones included, revoked ones not, students only.
begin;
select tests.create_user('sc-boss@test.bt', 'Boss') as boss \gset
select tests.create_user('sc-a@test.bt', 'A') as a \gset
select tests.create_user('sc-b@test.bt', 'B') as b \gset
select tests.create_user('sc-c@test.bt', 'C') as c \gset
insert into public.user_roles (user_id, role) values (:'boss', 'super_admin');
update public.packages set includes_pe = true, includes_me = false where slug = 'pe-premium';
update public.packages set includes_pe = false, includes_me = true where slug = 'me-premium';
insert into public.entitlements (user_id, package_id, starts_at, ends_at, status) values
  (:'a', (select id from public.packages where slug = 'pe-premium'), now() - interval '1 day', now() + interval '30 days', 'active'),
  (:'b', (select id from public.packages where slug = 'pe-premium'), now() - interval '1 day', now() + interval '30 days', 'active'),
  (:'b', (select id from public.packages where slug = 'me-premium'), now() - interval '1 day', now() + interval '30 days', 'active'),
  (:'c', (select id from public.packages where slug = 'me-premium'), now() - interval '40 days', now() - interval '1 day', 'active');
set local role authenticated;
select tests.login(:'a');
select tests.assert_fails($$select public.admin_subscriber_counts()$$, 'a student cannot read the counts');
select tests.login(:'boss');
select tests.assert((public.admin_subscriber_counts() ->> 'pe')::int = 2, 'two PE subscribers');
select tests.assert((public.admin_subscriber_counts() ->> 'me')::int = 2, 'two ME subscribers in total (the expired one still counts)');
-- a revoked subscription does not count
reset role;
update public.entitlements set revoked_at = now() where user_id = :'c';
set local role authenticated; select tests.login(:'boss');
select tests.assert((public.admin_subscriber_counts() ->> 'me')::int = 1, 'a revoked subscription is not counted');
rollback;

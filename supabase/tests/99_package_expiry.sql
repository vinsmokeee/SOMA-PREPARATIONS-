begin;
-- Founder, 25 Dec 2026: PE and ME Premium last until the end of the exam (was 60 days), then lock.
select tests.assert((select bool_and(until_exam and access_days is null) from public.packages where slug in ('pe-premium', 'me-premium')), 'packages last until the end of the exam');
select tests.create_user('exp-stu@test.bt', 'Student') as s \gset
select id as pe from public.packages where slug = 'pe-premium' \gset
insert into public.entitlements (user_id, package_id, source, starts_at, ends_at)
values (:'s', :'pe', 'complimentary', now() - interval '44 days', now() + interval '1 day');
set local role authenticated;
select tests.login(:'s');
select tests.assert(public.has_stage_access('PE'), 'access on day 44');
reset role;
update public.entitlements set ends_at = now() - interval '1 minute' where user_id = :'s';
set local role authenticated;
select tests.login(:'s');
select tests.assert(not public.has_stage_access('PE'), 'locked after the end date');
reset role;
rollback;

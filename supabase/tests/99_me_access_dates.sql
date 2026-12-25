begin;
-- ME Premium ends when the ME exam ends (founder, 19 Dec 2026); until the date is set, no end date (25 Dec 2026).
select tests.assert((select until_exam and access_days is null and access_ends_at is null from public.packages where slug = 'me-premium'), 'ME package lasts until the exam, no date yet');
select cycle_id as cyc from public.packages where slug = 'me-premium' \gset
select id as me from public.packages where slug = 'me-premium' \gset
select id as pe from public.packages where slug = 'pe-premium' \gset
select tests.create_user('me-end@test.bt', 'Student') as s \gset
insert into public.entitlements (user_id, package_id, source, starts_at, ends_at) values (:'s', :'me', 'complimentary', now(), now() + interval '60 days');
select tests.create_user('me-buy@test.bt', 'Student') as b \gset
select tests.create_user('me-free@test.bt', 'Student') as f \gset
insert into public.entitlements (user_id, package_id, source, starts_at, ends_at) values (:'b', :'me', 'purchase', now() - interval '90 days', null), (:'f', :'me', 'complimentary', now(), null);
set local role authenticated;
select tests.login(:'b');
select tests.assert(public.has_stage_access('ME'), 'a buyer still has access after 90 days while the exam date is unknown');
reset role;
update public.exam_cycles set me_end_date = (current_date + 200) where id = :'cyc';
select tests.assert((select access_days is null and access_ends_at = ((current_date + 201)::timestamp at time zone 'Asia/Thimphu') from public.packages where slug = 'me-premium'), 'ME access ends at the end of the exam day');
select tests.assert((select ends_at = ((current_date + 201)::timestamp at time zone 'Asia/Thimphu') from public.entitlements where user_id = :'s'), 'existing ME buyers are extended to the exam end');
select tests.assert((select ends_at = ((current_date + 201)::timestamp at time zone 'Asia/Thimphu') from public.entitlements where user_id = :'b'), 'a buyer without a date gets the exam end');
select tests.assert((select ends_at is null from public.entitlements where user_id = :'f'), 'a free grant without an end date stays open');
select tests.assert((select access_ends_at is null from public.packages where id = :'pe'), 'PE package is not changed');
update public.exam_cycles set me_end_date = null where id = :'cyc';
select tests.assert((select access_days is null and access_ends_at is null from public.packages where slug = 'me-premium'), 'clearing the date goes back to no date');
rollback;

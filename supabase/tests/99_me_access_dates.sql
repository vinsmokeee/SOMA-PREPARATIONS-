begin;
-- ME Premium ends when the ME exam ends (founder, 19 Dec 2026); without a date it stays 60 days.
select tests.assert((select access_days = 60 and access_ends_at is null from public.packages where slug = 'me-premium'), 'ME package starts at 60 days');
select cycle_id as cyc from public.packages where slug = 'me-premium' \gset
select id as me from public.packages where slug = 'me-premium' \gset
select id as pe from public.packages where slug = 'pe-premium' \gset
select tests.create_user('me-end@test.bt', 'Student') as s \gset
insert into public.entitlements (user_id, package_id, source, starts_at, ends_at) values (:'s', :'me', 'complimentary', now(), now() + interval '60 days');
update public.exam_cycles set me_end_date = (current_date + 200) where id = :'cyc';
select tests.assert((select access_days is null and access_ends_at = ((current_date + 201)::timestamp at time zone 'Asia/Thimphu') from public.packages where slug = 'me-premium'), 'ME access ends at the end of the exam day');
select tests.assert((select ends_at = ((current_date + 201)::timestamp at time zone 'Asia/Thimphu') from public.entitlements where user_id = :'s'), 'existing ME buyers are extended to the exam end');
select tests.assert((select access_days = 60 from public.packages where id = :'pe'), 'PE package is not changed');
update public.exam_cycles set me_end_date = null where id = :'cyc';
select tests.assert((select access_days = 60 and access_ends_at is null from public.packages where slug = 'me-premium'), 'clearing the date goes back to 60 days');
rollback;

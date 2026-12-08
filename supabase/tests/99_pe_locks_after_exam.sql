-- PE locks after the PE exam date (founder, 8 Dec 2026); ME is untouched.
begin;
select tests.create_user('pel-pe@test.bt', 'Student') as a \gset
select tests.create_user('pel-both@test.bt', 'Student') as b \gset
select id as cyc from public.exam_cycles order by year desc limit 1 \gset
update public.packages set cycle_id = :'cyc', includes_pe = true, includes_me = false where slug = 'pe-premium';
update public.packages set cycle_id = :'cyc', includes_pe = false, includes_me = true where slug = 'me-premium';
select id as pe from public.packages where slug = 'pe-premium' \gset
select id as me from public.packages where slug = 'me-premium' \gset
insert into public.entitlements (user_id, package_id, starts_at, ends_at, status) values
  (:'a', :'pe', now() - interval '10 days', now() + interval '30 days', 'active'),
  (:'b', :'pe', now() - interval '10 days', now() + interval '30 days', 'active'),
  (:'b', :'me', now() - interval '10 days', now() + interval '30 days', 'active');

update public.exam_cycles set pe_date = null where id = :'cyc';
set local role authenticated;
select tests.login(:'a');
select tests.assert(public.has_stage_access('PE'), 'no PE date set: PE open');
select tests.assert(not public.pe_is_over(), 'no PE date set: not over');
reset role;
update public.exam_cycles set pe_date = (now() at time zone 'Asia/Thimphu')::date + 5 where id = :'cyc';
set local role authenticated; select tests.login(:'a');
select tests.assert(public.has_stage_access('PE'), 'PE date in the future: PE open');
reset role;
update public.exam_cycles set pe_date = (now() at time zone 'Asia/Thimphu')::date where id = :'cyc';
set local role authenticated; select tests.login(:'a');
select tests.assert(public.has_stage_access('PE'), 'on the PE day itself: PE still open');
reset role;
update public.exam_cycles set pe_date = (now() at time zone 'Asia/Thimphu')::date - 1 where id = :'cyc';
set local role authenticated; select tests.login(:'a');
select tests.assert(not public.has_stage_access('PE'), 'the day after the PE: PE locked even with 30 days left');
select tests.assert(public.pe_is_over(), 'notice flag is on');
select tests.login(:'b');
select tests.assert(not public.has_stage_access('PE'), 'PE + ME holder: PE locked');
select tests.assert(public.has_stage_access('ME'), 'PE + ME holder: ME still open');
reset role;
rollback;

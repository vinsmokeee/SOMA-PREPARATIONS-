-- Student data deletion job: switched off by default; needs the switch, the due date, the right count and the typed words.
begin;
select tests.create_user('ret-boss@test.bt', 'Boss') as boss \gset
select tests.create_user('ret-stu@test.bt', 'Student One') as s1 \gset
select tests.create_user('ret-staff@test.bt', 'Staff') as staff \gset
select tests.create_user('ret-later@test.bt', 'Later Year') as later \gset
insert into public.user_roles (user_id, role) values (:'boss', 'super_admin'), (:'staff', 'content_writer');
select framework_id as fw from public.exam_cycles limit 1 \gset
insert into public.exam_cycles (code, name, year, framework_id, me_start_date, me_end_date) values ('ret-test-2090', 'RET 2090', 2090, :'fw', '2090-01-01', '2090-01-10') returning id as cyc \gset
insert into public.exam_cycles (code, name, year, framework_id) values ('ret-test-2091', 'RET 2091', 2091, :'fw') returning id as cyc2 \gset
-- everyone signed up before the exam
update public.profiles set created_at = '2089-06-01', phone = '17000000', dzongkhag = 'Thimphu' where id in (:'s1', :'staff', :'later');
-- the "later year" student holds a package of the 2091 year
update public.packages set cycle_id = :'cyc2' where slug = 'me-premium';
insert into public.entitlements (user_id, package_id, starts_at, ends_at, status) values
  (:'later', (select id from public.packages where slug = 'me-premium'), now() - interval '1 day', now() + interval '60 days', 'active');
-- student one: a paid order + payment, a generated exam, an attempt with an answer, a notification
insert into public.orders (user_id, package_id, amount, status) values (:'s1', (select id from public.packages where slug = 'pe-premium'), 500, 'paid') returning id as ord \gset
insert into public.payments (order_id, method, amount, status, verified_by) values (:'ord', 'manual_bank_transfer', 500, 'verified', :'boss');
insert into public.notifications (user_id, kind, title, body) values (:'s1', 'x', 'hello', 'body');
select public.setting('retention.config') ->> 'enabled' as en \gset
select tests.assert(:'en' = 'false', 'switched OFF by default');

set local role authenticated;
select tests.login(:'staff');
select tests.assert_fails(format($$select public.admin_retention_preview(%L)$$, :'cyc'), 'staff cannot preview');
select tests.login(:'boss');
select (public.admin_retention_preview(:'cyc') ->> 'students_to_close')::int as n \gset
select tests.assert(:'n' = 1, 'preview counts only the one student (staff, admins and the later-year student are excluded)');
select tests.assert((public.admin_retention_preview(:'cyc') ->> 'kept_orders')::int = 1, 'preview shows what is kept');
select tests.assert(not (public.admin_retention_preview(:'cyc') ->> 'enabled')::boolean, 'preview says switched off');
-- refused while off
select tests.assert_fails(format($$select public.admin_retention_run(%L, 1, 'DELETE STUDENT DATA')$$, :'cyc'), 'refused while switched off');
select public.admin_retention_set_enabled(true);
-- refused before the due date: make the exam end today
reset role;
update public.exam_cycles set me_start_date = (now() at time zone 'Asia/Thimphu')::date, me_end_date = (now() at time zone 'Asia/Thimphu')::date where id = :'cyc';
set local role authenticated; select tests.login(:'boss');
select tests.assert_fails(format($$select public.admin_retention_run(%L, 1, 'DELETE STUDENT DATA')$$, :'cyc'), 'refused before 10 days after the exam');
reset role;
update public.profiles set created_at = now() - interval '300 days' where id in (:'s1', :'later');
update public.exam_cycles set me_start_date = '2090-01-01', me_end_date = '2090-01-10' where id = :'cyc';
-- now due? 2090 is in the future -> still not due
set local role authenticated; select tests.login(:'boss');
select tests.assert_fails(format($$select public.admin_retention_run(%L, 1, 'DELETE STUDENT DATA')$$, :'cyc'), 'future exam year is never due');
reset role;
update public.exam_cycles set year = 2020, me_start_date = '2020-01-01', me_end_date = '2020-01-10' where id = :'cyc';
update public.profiles set created_at = '2019-06-01' where id in (:'s1', :'staff');
set local role authenticated; select tests.login(:'boss');
select tests.assert_fails(format($$select public.admin_retention_run(%L, 99, 'DELETE STUDENT DATA')$$, :'cyc'), 'wrong count refused');
select tests.assert_fails(format($$select public.admin_retention_run(%L, 1, 'delete')$$, :'cyc'), 'wrong confirmation refused');
select public.admin_retention_run(:'cyc', 1, 'DELETE STUDENT DATA') as done \gset
select tests.assert(:'done' = 1, 'one student closed');
reset role;
select tests.assert((select count(*) from public.notifications where user_id = :'s1') = 0, 'notifications deleted');
select tests.assert((select full_name from public.profiles where id = :'s1') = 'Closed account', 'profile anonymised');
select tests.assert((select phone from public.profiles where id = :'s1') is null, 'phone removed');
select tests.assert((select count(*) from public.orders where user_id = :'s1') = 1, 'order kept');
select tests.assert((select count(*) from public.payments where order_id = :'ord') = 1, 'payment kept');
select tests.assert((select email from public.retained_student_records where user_id = :'s1') = 'ret-stu@test.bt', 'e-mail kept for tax');
select tests.assert((select email from auth.users where id = :'s1') like 'closed-%@closed.invalid', 'login e-mail closed');
select tests.assert((select count(*) from public.retained_learning_history where cycle_id = :'cyc') = 1, 'anonymous history copy made');
select tests.assert((select count(*) from public.retained_student_records where user_id = :'staff') = 0, 'staff untouched');
select tests.assert((select full_name from public.profiles where id = :'later') <> 'Closed account', 'later-year student untouched');
rollback;

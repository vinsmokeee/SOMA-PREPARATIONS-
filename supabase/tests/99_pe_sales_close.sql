begin;
-- PE sales close at the end of the PE day (founder, 19 Dec 2026).
select cycle_id as cyc from public.packages where slug = 'pe-premium' \gset
update public.exam_cycles set pe_date = (current_date + 50) where id = :'cyc';
select tests.assert((select sale_ends_at = ((current_date + 51)::timestamp at time zone 'Asia/Thimphu') from public.packages where slug = 'pe-premium'), 'PE sales end with the PE day');
select tests.assert((select sale_ends_at is null from public.packages where slug = 'me-premium'), 'ME package not touched by the PE date');
select tests.assert((select access_days is null and access_ends_at = ((current_date + 51)::timestamp at time zone 'Asia/Thimphu') from public.packages where slug = 'pe-premium'), 'PE access ends with the PE day');
update public.exam_cycles set pe_date = null where id = :'cyc';
select tests.assert((select access_days is null and access_ends_at is null from public.packages where slug = 'pe-premium'), 'clearing the PE date goes back to no date');
select tests.assert((select sale_ends_at is null from public.packages where slug = 'pe-premium'), 'clearing the PE date reopens sales');
-- A buyer pays before the PE date is known: access has no end date; adding days does not give one; typed dates are ignored.
update public.packages set status = 'available', opening_note = null, access_days = 5 where slug = 'pe-premium';
select tests.assert((select access_days is null from public.packages where slug = 'pe-premium'), 'typed days are ignored when the package lasts until the exam');
select tests.create_user('pe-buy@test.bt', 'Student') as b \gset
insert into public.orders (user_id, package_id, amount, subtotal, reference, status) select :'b', id, 999, 999, 'T-UNTIL-1', 'awaiting_verification' from public.packages where slug = 'pe-premium' returning id as ord \gset
select public.activate_order(:'ord', null, null);
select tests.assert((select ends_at is null and source = 'purchase' from public.entitlements where user_id = :'b'), 'no end date before the PE date is known');
select tests.assert((select body like '%lasts until the end of the exam.%' from public.notifications where user_id = :'b' and body like '%T-UNTIL-1%'), 'the message says until the end of the exam');
update public.exam_cycles set pe_date = (current_date + 80) where id = :'cyc';
select tests.assert((select ends_at = ((current_date + 81)::timestamp at time zone 'Asia/Thimphu') from public.entitlements where user_id = :'b'), 'the buyer gets the PE day as end date');
update public.exam_cycles set pe_date = (current_date + 90) where id = :'cyc';
select tests.assert((select ends_at = ((current_date + 91)::timestamp at time zone 'Asia/Thimphu') from public.entitlements where user_id = :'b'), 'a later PE date extends the buyer');
rollback;

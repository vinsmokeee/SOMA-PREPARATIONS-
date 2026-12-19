begin;
-- PE sales close at the end of the PE day (founder, 19 Dec 2026).
select cycle_id as cyc from public.packages where slug = 'pe-premium' \gset
update public.exam_cycles set pe_date = (current_date + 50) where id = :'cyc';
select tests.assert((select sale_ends_at = ((current_date + 51)::timestamp at time zone 'Asia/Thimphu') from public.packages where slug = 'pe-premium'), 'PE sales end with the PE day');
select tests.assert((select sale_ends_at is null from public.packages where slug = 'me-premium'), 'ME package not touched by the PE date');
select tests.assert((select access_days is null and access_ends_at = ((current_date + 51)::timestamp at time zone 'Asia/Thimphu') from public.packages where slug = 'pe-premium'), 'PE access ends with the PE day');
update public.exam_cycles set pe_date = null where id = :'cyc';
select tests.assert((select access_days = 60 and access_ends_at is null from public.packages where slug = 'pe-premium'), 'clearing the PE date goes back to 60 days');
select tests.assert((select sale_ends_at is null from public.packages where slug = 'pe-premium'), 'clearing the PE date reopens sales');
rollback;

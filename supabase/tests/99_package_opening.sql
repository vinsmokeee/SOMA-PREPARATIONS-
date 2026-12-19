begin;
-- ME Premium opens by itself 2 months before the PE date (founder, 19 Dec 2026).
select cycle_id as cyc from public.packages where slug = 'me-premium' \gset
update public.packages set status = 'coming_soon', sale_starts_at = null where slug = 'me-premium';
update public.exam_cycles set pe_date = (current_date + 120) where id = :'cyc';
select tests.assert((select sale_starts_at is not null and sale_starts_at > now() from public.packages where slug = 'me-premium'), 'opening day set from the PE date');
select tests.assert((select sale_starts_at is null from public.packages where slug = 'pe-premium'), 'PE package untouched');
select tests.assert(public.open_packages_on_date() = 0, 'nothing opens before its day');
update public.packages set sale_starts_at = now() - interval '1 minute' where slug = 'me-premium';
select tests.assert(public.open_packages_on_date() = 1, 'opens on the day');
select tests.assert((select status = 'available' from public.packages where slug = 'me-premium'), 'now available');
rollback;
begin;
-- a PE date whose opening day has already passed does not open anything by itself
select cycle_id as cyc from public.packages where slug = 'me-premium' \gset
update public.packages set status = 'coming_soon', sale_starts_at = null where slug = 'me-premium';
update public.exam_cycles set pe_date = (current_date + 30) where id = :'cyc';
select tests.assert((select sale_starts_at is null from public.packages where slug = 'me-premium'), 'past opening day is not set');
rollback;

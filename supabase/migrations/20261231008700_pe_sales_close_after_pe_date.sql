-- Founder, 19 Dec 2026: right after their exam dates both packages say "Opens in <next year>". PE sales close at the end of the
-- PE day (the same moment PE access locks, see has_stage_access); ME sales already close at the end of "ME ends" (migration 008500).
-- The site shows "Opens in <cycle year + 1>" once a package's sale window has closed.
create or replace function public.pe_sales_follow_pe_date() returns trigger
language plpgsql security definer set search_path = public as $$
declare
  _new timestamptz;
  _old timestamptz;
begin
  if new.pe_date is not distinct from old.pe_date then return new; end if;
  _new := case when new.pe_date is null then null else ((new.pe_date + 1)::timestamp at time zone 'Asia/Thimphu') end;
  _old := case when old.pe_date is null then null else ((old.pe_date + 1)::timestamp at time zone 'Asia/Thimphu') end;
  update public.packages set sale_ends_at = _new
  where cycle_id = new.id and includes_pe and not includes_me and status <> 'retired'
    and (sale_ends_at is null or sale_ends_at is not distinct from _old);
  return new;
end $$;

drop trigger if exists pe_sales_follow_pe_date on public.exam_cycles;
create trigger pe_sales_follow_pe_date after update of pe_date on public.exam_cycles
  for each row execute function public.pe_sales_follow_pe_date();

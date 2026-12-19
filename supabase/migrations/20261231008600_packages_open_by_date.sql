-- Founder, 19 Dec 2026: a package that is "coming soon" with an opening date opens by itself on that date.
-- ME Premium opens 2 months before the PE: when the founder sets the PE date in the exam cycle and that opening day is
-- still ahead, ME Premium gets it as its sale start; the site then shows "Opens on <date>" and turns to Available on the day.

-- Turns every "coming soon" package whose opening time has come into "available". Run every 5 minutes by pg_cron.
create or replace function public.open_packages_on_date() returns int
language plpgsql security definer set search_path = public as $$
declare _n int;
begin
  update public.packages set status = 'available'
  where status = 'coming_soon' and sale_starts_at is not null and sale_starts_at <= now();
  get diagnostics _n = row_count;
  return _n;
end $$;
revoke all on function public.open_packages_on_date() from public, anon, authenticated;
grant execute on function public.open_packages_on_date() to service_role;

create or replace function public.me_opening_follows_pe_date() returns trigger
language plpgsql security definer set search_path = public as $$
declare
  _new timestamptz;
  _old timestamptz;
begin
  if new.pe_date is not distinct from old.pe_date then return new; end if;
  _new := case when new.pe_date is null then null else (((new.pe_date - interval '2 months')::date)::timestamp at time zone 'Asia/Thimphu') end;
  _old := case when old.pe_date is null then null else (((old.pe_date - interval '2 months')::date)::timestamp at time zone 'Asia/Thimphu') end;
  -- only an opening day that is still ahead is used; otherwise the founder opens the package by hand
  if _new is not null and _new <= now() then _new := null; end if;
  update public.packages set sale_starts_at = _new
  where cycle_id = new.id and includes_me and not includes_pe and status = 'coming_soon'
    and (sale_starts_at is null or sale_starts_at is not distinct from _old);
  return new;
end $$;

drop trigger if exists me_opening_follows_pe_date on public.exam_cycles;
create trigger me_opening_follows_pe_date after update of pe_date on public.exam_cycles
  for each row execute function public.me_opening_follows_pe_date();

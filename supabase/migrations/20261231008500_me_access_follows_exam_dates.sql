-- Founder, 19 Dec 2026: packages are 60 days (the live site was already changed by hand; this makes a fresh database match).
-- ME Premium ends when the ME exam ends: once the founder types "ME ends" in the exam cycle, the ME package's access end
-- becomes that date (end of the day, Bhutan time) instead of 60 days from purchase. Without a date, 60 days still applies.
update public.packages set access_days = 60 where slug in ('pe-premium', 'me-premium', 'pe-me-premium') and access_days is distinct from 60;

create or replace function public.me_access_follows_cycle() returns trigger
language plpgsql security definer set search_path = public as $$
declare
  _end timestamptz;
  _p record;
begin
  if new.me_end_date is not distinct from old.me_end_date then return new; end if;
  _end := case when new.me_end_date is null then null else ((new.me_end_date + 1)::timestamp at time zone 'Asia/Thimphu') end;
  for _p in select id, access_ends_at, sale_ends_at from public.packages
            where cycle_id = new.id and includes_me and status <> 'retired' loop
    update public.packages set
      access_days = case when _end is null then 60 else null end,
      access_ends_at = _end,
      -- sales close when the exam ends, unless the founder set another closing time by hand
      sale_ends_at = case when sale_ends_at is null or sale_ends_at is not distinct from _p.access_ends_at then _end else sale_ends_at end
    where id = _p.id;
    -- people who already bought keep at least until the exam ends (never shortened)
    if _end is not null then
      update public.entitlements set ends_at = _end
      where package_id = _p.id and status = 'active' and revoked_at is null and ends_at is not null and ends_at < _end;
    end if;
  end loop;
  return new;
end $$;

drop trigger if exists me_access_follows_cycle on public.exam_cycles;
create trigger me_access_follows_cycle after update of me_end_date on public.exam_cycles
  for each row execute function public.me_access_follows_cycle();

-- Founder, 19 Dec 2026: "Once the PE package opens students will have access till the end of exam dates."
-- Like ME Premium (migration 008500), PE Premium access now ends at the end of the PE day once the PE date is set
-- (60 days from purchase until then). Existing PE buyers are extended to that day, never shortened.
-- Also: an optional text a package card shows instead of "Coming soon" (e.g. "Opens in 2027"), set by the founder's request.
alter table public.packages add column if not exists opening_note text check (opening_note is null or length(opening_note) <= 60);

create or replace function public.pe_sales_follow_pe_date() returns trigger
language plpgsql security definer set search_path = public as $$
declare
  _new timestamptz;
  _old timestamptz;
  _p record;
begin
  if new.pe_date is not distinct from old.pe_date then return new; end if;
  _new := case when new.pe_date is null then null else ((new.pe_date + 1)::timestamp at time zone 'Asia/Thimphu') end;
  _old := case when old.pe_date is null then null else ((old.pe_date + 1)::timestamp at time zone 'Asia/Thimphu') end;
  for _p in select id, sale_ends_at from public.packages
            where cycle_id = new.id and includes_pe and not includes_me and status <> 'retired' loop
    update public.packages set
      sale_ends_at = case when sale_ends_at is null or sale_ends_at is not distinct from _old then _new else sale_ends_at end,
      access_days = case when _new is null then 60 else null end,
      access_ends_at = _new
    where id = _p.id;
    if _new is not null then
      update public.entitlements set ends_at = _new
      where package_id = _p.id and status = 'active' and revoked_at is null and ends_at is not null and ends_at < _new;
    end if;
  end loop;
  return new;
end $$;

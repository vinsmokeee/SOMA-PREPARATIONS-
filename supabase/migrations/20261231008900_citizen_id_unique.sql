-- One Citizen ID number, one student (founder, 20 Dec 2026): "two students must not use the same ID number".
-- The founder asked for one exception: their own number may stay on several (test) accounts. That number is NOT written
-- in this public repository; it is a row in public.citizen_id_allowed_repeats, added directly in the live database.
-- Checked live before this migration: the only repeated number was that one, so no existing profile has to change.
-- Undo: drop trigger profiles_citizen_id_unique_trg on public.profiles; drop functions public.citizen_id_taken(text, uuid)
-- and public.profiles_citizen_id_unique(); drop table public.citizen_id_allowed_repeats; restore handle_new_user from migration 20261231006400.
create table if not exists public.citizen_id_allowed_repeats (
  citizen_id text primary key check (citizen_id ~ '^[0-9]{11}$')
);
comment on table public.citizen_id_allowed_repeats is 'Citizen ID numbers that may be used by more than one account (founder''s own number). Edited only in the database by the owner.';
alter table public.citizen_id_allowed_repeats enable row level security; -- no policies: nobody but the database owner reads or writes it

-- Is this number already used by another account? (Server side only.)
create or replace function public.citizen_id_taken(_cid text, _except uuid default null)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select _cid is not null
     and not exists (select 1 from public.citizen_id_allowed_repeats a where a.citizen_id = _cid)
     and exists (select 1 from public.profiles p where p.citizen_id = _cid and (_except is null or p.id <> _except));
$$;
revoke execute on function public.citizen_id_taken(text, uuid) from public, anon, authenticated;
grant execute on function public.citizen_id_taken(text, uuid) to service_role;

-- The database itself refuses a second account with the same number (also when two people save at the same moment).
create or replace function public.profiles_citizen_id_unique()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if new.citizen_id is not null
     and not exists (select 1 from public.citizen_id_allowed_repeats a where a.citizen_id = new.citizen_id) then
    perform pg_advisory_xact_lock(hashtext('citizen_id:' || new.citizen_id));
    if exists (select 1 from public.profiles p where p.citizen_id = new.citizen_id and p.id <> new.id) then
      raise exception 'This Citizen ID number is already used by another account' using errcode = '23505';
    end if;
  end if;
  return new;
end;
$$;
revoke execute on function public.profiles_citizen_id_unique() from public, anon, authenticated;
drop trigger if exists profiles_citizen_id_unique_trg on public.profiles;
create trigger profiles_citizen_id_unique_trg
  before insert or update of citizen_id on public.profiles
  for each row execute function public.profiles_citizen_id_unique();

-- Sign-up never fails because of this: a number that is already used is simply not saved (the profile page asks again).
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare _cid text := nullif(btrim(coalesce(new.raw_user_meta_data ->> 'citizen_id', '')), '');
begin
  if _cid is not null and (_cid !~ '^[0-9]{11}$' or public.citizen_id_taken(_cid, new.id)) then
    _cid := null;
  end if;
  insert into public.profiles (id, full_name, citizen_id)
  values (new.id, left(coalesce(new.raw_user_meta_data ->> 'full_name', ''), 120), _cid)
  on conflict (id) do nothing;

  insert into public.user_roles (user_id, role)
  values (new.id, 'student')
  on conflict do nothing;

  return new;
end;
$$;
revoke execute on function public.handle_new_user() from public, anon, authenticated;

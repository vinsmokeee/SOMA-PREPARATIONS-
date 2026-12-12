-- Citizen ID (CID) on sign-up (founder, 12 Dec 2026: "so later it's easier to find students").
-- Bhutanese CID numbers have 11 digits. Stored on the profile; only the student and staff who manage users can read it
-- (the profile policies already limit rows to the owner and staff). Not unique: a typing mistake must not block a student.
-- Existing students have none (NULL) until they add it. Undo: drop the column and restore the previous functions.
alter table public.profiles add column if not exists citizen_id text check (citizen_id is null or citizen_id ~ '^[0-9]{11}$');
comment on column public.profiles.citizen_id is 'Bhutan Citizen ID number (11 digits), given at sign-up; used by staff to find a student';
create index if not exists profiles_citizen_id_idx on public.profiles (citizen_id) where citizen_id is not null;

create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare _cid text := nullif(btrim(coalesce(new.raw_user_meta_data ->> 'citizen_id', '')), '');
begin
  insert into public.profiles (id, full_name, citizen_id)
  values (
    new.id,
    left(coalesce(new.raw_user_meta_data ->> 'full_name', ''), 120),
    case when _cid ~ '^[0-9]{11}$' then _cid else null end
  )
  on conflict (id) do nothing;

  insert into public.user_roles (user_id, role)
  values (new.id, 'student')
  on conflict do nothing;

  return new;
end;
$$;
revoke execute on function public.handle_new_user() from public, anon, authenticated;

-- The staff user list now shows the CID and can search by it.
drop function if exists public.admin_list_users(text, int, int);
create function public.admin_list_users(_search text default null, _limit int default 50, _offset int default 0)
returns table (
  id uuid,
  email text,
  full_name text,
  is_active boolean,
  roles public.app_role[],
  created_at timestamptz,
  citizen_id text
)
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  if not public.has_permission('users.manage') then
    raise exception 'Missing permission users.manage' using errcode = '42501';
  end if;
  return query
    select u.id, u.email::text, p.full_name, p.is_active,
           coalesce(array_agg(ur.role order by ur.role) filter (where ur.role is not null), '{}')::public.app_role[],
           u.created_at, p.citizen_id
    from auth.users u
    left join public.profiles p on p.id = u.id
    left join public.user_roles ur on ur.user_id = u.id
    where _search is null or _search = ''
       or u.email ilike '%' || _search || '%'
       or p.full_name ilike '%' || _search || '%'
       or p.citizen_id like replace(replace(replace(btrim(_search), '\', '\\'), '%', '\%'), '_', '\_') || '%'
    group by u.id, u.email, p.full_name, p.is_active, u.created_at, p.citizen_id
    order by u.created_at desc
    limit least(greatest(_limit, 1), 200) offset greatest(_offset, 0);
end;
$$;
revoke all on function public.admin_list_users(text, int, int) from public, anon;
grant execute on function public.admin_list_users(text, int, int) to authenticated, service_role;

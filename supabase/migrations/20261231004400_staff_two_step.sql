-- Two-step login for staff (founder, 7 Dec 2026: "Let's do 1", the most important item of the final audit).
-- A staff account that has switched on two-step login (a verified authenticator factor in auth.mfa_factors) keeps
-- its staff powers ONLY in sessions where the code was entered (login token aal = 'aal2'). With just the password
-- (aal1) the account is treated as a student by every permission check in the database, so a stolen password
-- alone cannot reach questions, payments, users or settings, even through the API directly.
-- Accounts without two-step login, students and the server (no user) are unchanged.
-- Undo: re-run has_role, has_permission, is_staff and my_permissions from 20261115000100_foundation.sql.
-- Lost phone: delete the founder's row from auth.mfa_factors (Supabase SQL editor), sign in, set it up again.

create or replace function public.staff_mfa_ok()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select auth.uid() is null
      or coalesce(auth.jwt() ->> 'aal', '') = 'aal2'
      or not exists (select 1 from auth.mfa_factors f where f.user_id = auth.uid() and f.status::text = 'verified');
$$;

-- For the website: does this account have two-step login switched on? (decides whether to ask for the code)
create or replace function public.my_two_step_on()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (select 1 from auth.mfa_factors f where f.user_id = auth.uid() and f.status::text = 'verified');
$$;

create or replace function public.has_role(_role public.app_role)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select case
    when not exists (select 1 from public.user_roles ur where ur.user_id = auth.uid() and ur.role = _role) then false
    when _role = 'student' then true
    else public.staff_mfa_ok() end;
$$;

create or replace function public.has_permission(_permission text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select case when exists (
    select 1 from public.user_roles ur
    where ur.user_id = auth.uid()
      and (
        ur.role = 'super_admin'
        or exists (
          select 1 from public.role_permissions rp
          where rp.role = ur.role and rp.permission = _permission
        )
      )
  ) then public.staff_mfa_ok() else false end;
$$;

create or replace function public.is_staff()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select case when exists (
    select 1 from public.user_roles ur
    where ur.user_id = auth.uid() and ur.role <> 'student'
  ) then public.staff_mfa_ok() else false end;
$$;

create or replace function public.my_permissions()
returns setof text
language sql
stable
security definer
set search_path = ''
as $$
  select p.key from public.permissions p
  where public.is_super_admin()
  union
  select rp.permission
  from public.user_roles ur
  join public.role_permissions rp on rp.role = ur.role
  where ur.user_id = auth.uid() and (ur.role = 'student' or public.staff_mfa_ok());
$$;

revoke all on function public.staff_mfa_ok() from public, anon;
grant execute on function public.staff_mfa_ok() to authenticated, service_role;
revoke all on function public.my_two_step_on() from public, anon;
grant execute on function public.my_two_step_on() to authenticated;

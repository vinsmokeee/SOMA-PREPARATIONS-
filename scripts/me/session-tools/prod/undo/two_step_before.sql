-- Undo for 20261231004400_staff_two_step.sql: role checks as before (no two-step requirement).
create or replace function public.has_role(_role public.app_role) returns boolean language sql stable security definer set search_path = '' as $$
  select exists (select 1 from public.user_roles ur where ur.user_id = auth.uid() and ur.role = _role);
$$;
create or replace function public.has_permission(_permission text) returns boolean language sql stable security definer set search_path = '' as $$
  select exists (select 1 from public.user_roles ur where ur.user_id = auth.uid()
    and (ur.role = 'super_admin' or exists (select 1 from public.role_permissions rp where rp.role = ur.role and rp.permission = _permission)));
$$;
create or replace function public.is_staff() returns boolean language sql stable security definer set search_path = '' as $$
  select exists (select 1 from public.user_roles ur where ur.user_id = auth.uid() and ur.role <> 'student');
$$;
create or replace function public.my_permissions() returns setof text language sql stable security definer set search_path = '' as $$
  select p.key from public.permissions p where public.is_super_admin()
  union
  select rp.permission from public.user_roles ur join public.role_permissions rp on rp.role = ur.role where ur.user_id = auth.uid();
$$;

-- Admin home: TOTAL PE and ME subscribers (founder, 8 Dec 2026): every student who has ever subscribed (also expired), not revoked.
-- "Active now" is already shown separately (online / active counts). Replaces the active-only version from migration 5500.
create or replace function public.admin_subscriber_counts()
returns jsonb language plpgsql stable security definer set search_path = '' as $$
begin
  if not (select public.has_permission('admin.access')) then raise exception 'Missing permission admin.access' using errcode = '42501'; end if;
  return (
    select jsonb_build_object(
      'pe', count(distinct e.user_id) filter (where p.includes_pe),
      'me', count(distinct e.user_id) filter (where p.includes_me))
    from public.entitlements e
    join public.packages p on p.id = e.package_id
    where e.revoked_at is null
      and exists (select 1 from public.user_roles r where r.user_id = e.user_id and r.role = 'student')
      and not exists (select 1 from public.user_roles r where r.user_id = e.user_id and r.role <> 'student'));
end;
$$;

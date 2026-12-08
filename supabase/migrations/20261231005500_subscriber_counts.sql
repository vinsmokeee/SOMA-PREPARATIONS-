-- Admin home: how many students hold an active PE / ME subscription right now (founder, 8 Dec 2026).
-- Counts distinct students (role student) with an active, started, not-ended, not-revoked entitlement whose package includes the stage.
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
    where e.revoked_at is null and e.status = 'active' and e.starts_at <= now() and (e.ends_at is null or e.ends_at > now())
      and exists (select 1 from public.user_roles r where r.user_id = e.user_id and r.role = 'student')
      and not exists (select 1 from public.user_roles r where r.user_id = e.user_id and r.role <> 'student'));
end;
$$;
revoke all on function public.admin_subscriber_counts() from public, anon;
grant execute on function public.admin_subscriber_counts() to authenticated;

-- Admin "Students" list (founder, 12 Dec 2026): everyone with the student role - name, email, Citizen ID and a plan label
-- (PE, ME or Free), searchable by name, ID number or email. Staff with users.manage only. Page by page (50 a time).
create or replace function public.admin_students_list(_search text default null, _by text default 'name', _plan text default 'all', _limit int default 50, _offset int default 0)
returns table (id uuid, full_name text, email text, citizen_id text, has_pe boolean, has_me boolean, is_team boolean, created_at timestamptz, total bigint)
language plpgsql stable security definer set search_path = ''
as $$
declare _q text := btrim(coalesce(_search, ''));
begin
  if not (select public.has_permission('users.manage')) then raise exception 'Missing permission users.manage' using errcode = '42501'; end if;
  return query
    with act as (
      select e.user_id, bool_or(pk.includes_pe) as pe, bool_or(pk.includes_me) as me
      from public.entitlements e join public.packages pk on pk.id = e.package_id
      where e.revoked_at is null and e.status = 'active' and e.starts_at <= now() and (e.ends_at is null or e.ends_at > now())
      group by e.user_id),
    rows as (
      select u.id, p.full_name, u.email::text as email, p.citizen_id,
             coalesce(a.pe, false) as has_pe, coalesce(a.me, false) as has_me,
             exists (select 1 from public.user_roles r2 where r2.user_id = u.id and r2.role <> 'student') as is_team,
             u.created_at
      from public.user_roles ur
      join auth.users u on u.id = ur.user_id
      left join public.profiles p on p.id = u.id
      left join act a on a.user_id = u.id
      where ur.role = 'student'
        and (_q = '' or case _by
              when 'id' then p.citizen_id like replace(replace(replace(_q, '\', '\\'), '%', '\%'), '_', '\_') || '%'
              when 'email' then u.email ilike '%' || replace(replace(replace(_q, '\', '\\'), '%', '\%'), '_', '\_') || '%'
              else p.full_name ilike '%' || replace(replace(replace(_q, '\', '\\'), '%', '\%'), '_', '\_') || '%' end)
        and (_plan = 'all' or (_plan = 'pe' and coalesce(a.pe, false)) or (_plan = 'me' and coalesce(a.me, false))
             or (_plan = 'free' and not coalesce(a.pe, false) and not coalesce(a.me, false))))
    select r.id, r.full_name, r.email, r.citizen_id, r.has_pe, r.has_me, r.is_team, r.created_at, count(*) over ()
    from rows r order by r.created_at desc
    limit least(greatest(_limit, 1), 200) offset greatest(_offset, 0);
end;
$$;
revoke all on function public.admin_students_list(text, text, text, int, int) from public, anon;
grant execute on function public.admin_students_list(text, text, text, int, int) to authenticated;

-- Per editor desk: how many questions are still waiting and how many are published, so Admin -> Editors can mark the
-- subjects that are finished (founder, 16 Dec 2026). One pass over the questions; founder pages only (users.manage).
create or replace function public.desk_progress()
returns table (desk text, waiting integer, published integer)
language sql
stable
security definer
set search_path = ''
as $$
  select d::text,
         (count(*) filter (where q.status not in ('published', 'rejected', 'archived')))::integer,
         (count(*) filter (where q.status = 'published'))::integer
  from public.questions q, unnest(q.desks) d
  where public.has_permission('users.manage')
  group by d;
$$;
revoke all on function public.desk_progress() from public, anon;
grant execute on function public.desk_progress() to authenticated;

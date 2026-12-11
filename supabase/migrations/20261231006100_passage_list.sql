-- One page per reading passage (founder, 12 Dec 2026): the list of PE passages that still need work, Dzongkha first.
-- Runs as the signed-in staff member, so desk editors see only the passages on their own desks.
create or replace function public.passage_list(_waiting_only boolean default true)
returns table (passage_group text, total int, waiting int, is_dzongkha boolean, sample text)
language sql stable security invoker set search_path = ''
as $$
  select q.passage_group,
         count(*)::int,
         (count(*) filter (where q.status in ('ai_generated', 'awaiting_review', 'revision_requested', 'verified')))::int,
         bool_or(q.stem ~ '[ༀ-࿿]'),
         left(min(q.stem), 900)
  from public.questions q
  where q.stage = 'PE' and q.passage_group is not null and q.status not in ('rejected', 'archived')
  group by q.passage_group
  having count(*) >= 2 and ((not _waiting_only) or count(*) filter (where q.status in ('ai_generated', 'awaiting_review', 'revision_requested', 'verified')) > 0)
  order by 4 desc, 1;
$$;
revoke all on function public.passage_list(boolean) from public, anon;
grant execute on function public.passage_list(boolean) to authenticated;

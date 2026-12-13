-- "Publish first" list (founder, 13 Dec 2026): the smallest set of waiting ME questions that, once published, gives every
-- paper layout row enough whole question groups for ONE full mock. Editors check these first, so every unit reaches a first
-- mock without checking all 26,000 waiting questions. The list is rebuilt on demand; it never changes a question.
create table if not exists public.publish_first_picks (
  question_id uuid primary key references public.questions (id) on delete cascade,
  paper_id uuid not null references public.exam_papers (id) on delete cascade,
  created_at timestamptz not null default now()
);
create index if not exists publish_first_picks_paper_idx on public.publish_first_picks (paper_id);
alter table public.publish_first_picks enable row level security;
drop policy if exists publish_first_picks_staff_read on public.publish_first_picks;
create policy publish_first_picks_staff_read on public.publish_first_picks for select to authenticated
  using ((select public.has_permission('admin.access')));
revoke all on public.publish_first_picks from anon;
revoke insert, update, delete on public.publish_first_picks from authenticated;

create or replace function public.refresh_publish_first()
returns int
language plpgsql
volatile
security definer
set search_path = ''
as $$
declare _n int;
begin
  if auth.uid() is null or not (select public.has_permission('questions.publish')) then
    raise exception 'NOT_ALLOWED' using errcode = '42501';
  end if;
  delete from public.publish_first_picks where true;
  with need as (
    select b.paper_id, b.specialisation_id spec, b.subject_group_id grp, b.question_type, sum(b.question_count)::int need
    from public.paper_blueprint_sections b group by 1, 2, 3, 4
  ), have as (
    select q.paper_id, q.specialisation_id spec, q.subject_group_id grp, q.question_type,
           count(distinct public.me_group_key(q))::int have
    from public.questions q
    where q.stage = 'ME' and q.status = 'published' and q.paper_id is not null
      and (q.passage_group is null or public.me_group_complete(q.passage_group))
    group by 1, 2, 3, 4
  ), waiting as (
    select q.paper_id, q.specialisation_id spec, q.subject_group_id grp, q.question_type,
           public.me_group_key(q) gk,
           bool_or(q.flagged) flagged,
           min(case q.status when 'awaiting_review' then 1 when 'draft' then 2 else 3 end) rank,
           min(q.created_at) created
    from public.questions q
    where q.stage = 'ME' and q.status in ('awaiting_review', 'draft', 'ai_generated') and q.paper_id is not null
      and not exists (select 1 from public.questions z where z.passage_group = q.passage_group and q.passage_group is not null
                      and z.status in ('rejected', 'archived', 'revision_requested'))
    group by 1, 2, 3, 4, 5
  ), ranked as (
    select w.*, n.need - coalesce(h.have, 0) missing,
           row_number() over (partition by w.paper_id, w.spec, w.grp, w.question_type
                              order by w.flagged, w.rank, w.created, w.gk) rn
    from waiting w
    join need n on n.paper_id = w.paper_id and n.spec is not distinct from w.spec and n.grp is not distinct from w.grp and n.question_type = w.question_type
    left join have h on h.paper_id = w.paper_id and h.spec is not distinct from w.spec and h.grp is not distinct from w.grp and h.question_type = w.question_type
  )
  insert into public.publish_first_picks (question_id, paper_id)
  select q.id, r.paper_id
  from ranked r
  join public.questions q on q.paper_id = r.paper_id and public.me_group_key(q) = r.gk
                         and q.status in ('awaiting_review', 'draft', 'ai_generated', 'verified')
                         and q.specialisation_id is not distinct from r.spec and q.subject_group_id is not distinct from r.grp
                         and q.question_type = r.question_type
  where r.rn <= r.missing
  on conflict do nothing;
  get diagnostics _n = row_count;
  return _n;
end;
$$;
revoke all on function public.refresh_publish_first() from public, anon;
grant execute on function public.refresh_publish_first() to authenticated;

-- Mocks use ONLY questions with the exact RCSC marks (founder, 14 Dec 2026: "I want papers to follow their subjects
-- latest RCSC layout, format and marking for all mocks"). 20261231007300 preferred matching marks but fell back to other
-- marks; now a layout row worth N marks takes only question groups worth exactly N. If a subject does not yet have enough
-- such questions, the mock is shown as not ready (paper_mock_ready counts the same way) instead of being built wrong.
create or replace function public.pick_me_groups(_paper uuid, _type public.question_type, _n int, _exclude text[] default '{}', _topic text default null, _marks numeric default null)
returns setof text
language sql
volatile
security definer
set search_path = ''
as $$
  with candidates as (
    select public.me_group_key(q) as grp, q.id, q.marks,
           (select count(*) from public.question_appearances qa where qa.question_id = q.id) as asked
    from public.questions q
    where auth.uid() is not null and q.paper_id = _paper and q.status = 'published' and q.stage = 'ME'
      and q.question_type = _type
      and q.origin <> 'current_affairs'
      and (_topic is null or q.topic_id in (select t.id from public.topics t where t.slug = _topic))
      and public.entry_fits(q.stage, q.paper_id, q.category_id, q.specialisation_id, q.subject_group_id)
      and (q.passage_group is null or public.me_group_complete(q.passage_group))
  ), use as (
    select c.grp,
           count(distinct a.user_id) filter (where a.user_id <> auth.uid()) as others,
           coalesce(bool_or(a.user_id = auth.uid()), false) as mine,
           greatest(max(c.asked), 1) as asked,
           (select sum(c2.marks) from candidates c2 where c2.grp = c.grp) as gmarks
    from candidates c
    left join public.exam_questions eq on eq.question_id = c.id
    left join public.exam_attempts a on a.exam_id = eq.exam_id
    group by c.grp
  )
  select grp from use
  where not (grp = any (coalesce(_exclude, '{}')))
    and (_marks is null or gmarks = _marks)  -- only questions worth exactly what the RCSC paper gives
  order by mine, (others + random()) / asked
  limit greatest(_n, 0);
$$;
revoke all on function public.pick_me_groups(uuid, public.question_type, integer, text[], text, numeric) from public, anon;

create or replace function public.paper_mock_ready(_paper uuid)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (select 1 from public.paper_sections_for_me(_paper))
     and not exists (
       select 1 from (
         select b.question_type, b.topic_slug, b.marks_each, sum(b.question_count) as need
         from public.paper_sections_for_me(_paper) b group by b.question_type, b.topic_slug, b.marks_each) n
       where n.need > (
         select count(*) from (
           select public.me_group_key(q) as grp, sum(q.marks) as gm
           from public.questions q
           where q.paper_id = _paper and q.status = 'published' and q.stage = 'ME' and q.question_type = n.question_type
             and q.origin <> 'current_affairs'
             and (n.topic_slug is null or q.topic_id in (select t.id from public.topics t where t.slug = n.topic_slug))
             and public.entry_fits(q.stage, q.paper_id, q.category_id, q.specialisation_id, q.subject_group_id)
             and (q.passage_group is null or public.me_group_complete(q.passage_group))
           group by 1) x
         where n.marks_each is null or x.gm = n.marks_each));
$$;

-- What "mock ready" shows changed for everyone: rebuild the cached student summaries once.
update public.summary_versions set content_ver = content_ver + 1 where id;

-- "ME by subject": also count the questions an editor has finished (status verified = "ready to publish").
drop function if exists public.me_subject_units();
create or replace function public.me_subject_units()
returns table (paper_id uuid, specialisation_id uuid, subject_group_id uuid, paper_code text, paper_title text, unit_name text,
               waiting bigint, flagged bigint, published bigint, ready bigint)
language sql
stable
security definer
set search_path = ''
as $$
  select q.paper_id, q.specialisation_id, q.subject_group_id, p.code, p.title,
         coalesce(sp.name, sg.name, 'Whole paper'),
         count(*) filter (where q.status in ('awaiting_review', 'draft', 'ai_generated')),
         count(*) filter (where q.status in ('awaiting_review', 'draft', 'ai_generated') and q.flagged),
         count(*) filter (where q.status = 'published'),
         count(*) filter (where q.status = 'verified')
  from public.questions q
  join public.exam_papers p on p.id = q.paper_id
  left join public.specialisations sp on sp.id = q.specialisation_id
  left join public.subject_groups sg on sg.id = q.subject_group_id
  where q.stage = 'ME' and (select public.has_permission('questions.publish'))
  group by 1, 2, 3, 4, 5, 6, p.sort_order
  order by p.sort_order, 6;
$$;
revoke all on function public.me_subject_units() from public, anon;
grant execute on function public.me_subject_units() to authenticated;

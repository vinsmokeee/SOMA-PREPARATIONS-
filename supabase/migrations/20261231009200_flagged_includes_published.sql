-- Founder, 22 Dec 2026: the Flagged tab also lists PUBLISHED flagged questions, so every flagged question is in one
-- place for the founder and editors. Saving a question (or "Looks correct") still removes the flag.

create or replace function public.desk_questions(_desk text, _tab text, _q text default '', _page int default 1)
returns jsonb
language sql
stable
security invoker
set search_path = ''
as $$
  with base as (
    select q.id, q.stage, q.question_type, q.stem, q.status, q.flagged, q.flag_note, q.updated_at, q.marks,
           s.name subject, p.title paper, sp.name specialisation, q.source_year,
           case when q.question_type = 'mcq'
                then not exists (select 1 from public.question_options o where o.question_id = q.id and o.is_correct)
                else coalesce(btrim(q.model_answer), '') = '' end needs_answer
    from public.questions q
    left join public.subjects s on s.id = q.subject_id
    left join public.exam_papers p on p.id = q.paper_id
    left join public.specialisations sp on sp.id = q.specialisation_id
    where q.desks @> array[_desk] and q.status <> 'archived'
      and (coalesce(_q, '') = '' or q.stem ilike '%' || replace(replace(replace(_q, '\', '\\'), '%', '\%'), '_', '\_') || '%')
  ), tabbed as (
    select * from base b where case _tab
      when 'flagged' then b.flagged and b.status <> 'rejected'
      when 'needs_answers' then b.needs_answer and b.status not in ('published', 'rejected')
      when 'review' then not b.flagged and not b.needs_answer and b.status in ('draft', 'ai_generated', 'awaiting_review', 'revision_requested')
      when 'verified' then b.status = 'verified'
      when 'published' then b.status = 'published'
      else true end
  )
  select jsonb_build_object(
    'total', (select count(*) from tabbed),
    'rows', coalesce((select jsonb_agg(to_jsonb(t))
                      from (select * from tabbed order by flagged desc, paper nulls last, specialisation nulls last, source_year desc nulls last, updated_at desc
                            limit 50 offset greatest(coalesce(_page, 1) - 1, 0) * 50) t), '[]'::jsonb));
$$;

create or replace function public.desk_counts(_desk text)
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  with allowed as (
    select _desk = any(public.my_desks()) ok
  ), base as (
    select q.status, q.flagged,
           case when q.question_type = 'mcq'
                then not exists (select 1 from public.question_options o where o.question_id = q.id and o.is_correct)
                else coalesce(btrim(q.model_answer), '') = '' end needs_answer
    from public.questions q, allowed
    where allowed.ok and q.desks @> array[_desk] and q.status <> 'archived'
  )
  select jsonb_build_object(
    'flagged', count(*) filter (where flagged and status <> 'rejected'),
    'needs_answers', count(*) filter (where needs_answer and status not in ('published', 'rejected')),
    'review', count(*) filter (where not flagged and not needs_answer and status in ('draft', 'ai_generated', 'awaiting_review', 'revision_requested')),
    'verified', count(*) filter (where status = 'verified'),
    'published', count(*) filter (where status = 'published'),
    'all', count(*))
  from base;
$$;

create or replace function public.admin_editor_progress()
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select case when not public.has_permission('users.manage') then '{}'::jsonb else jsonb_build_object(
    'desks', coalesce((
      select jsonb_agg(jsonb_build_object(
               'desk', d.code, 'name', d.name,
               'review', c.review, 'flagged', c.flagged, 'needs_answers', c.needs_answers,
               'verified', c.verified, 'published', c.published, 'total', c.total) order by d.kind, d.sort_order, d.code)
      from public.editor_desks d
      cross join lateral (
        select count(*) filter (where q.status in ('draft', 'ai_generated', 'awaiting_review', 'revision_requested')) review,
               count(*) filter (where q.flagged) flagged,
               count(*) filter (where na.needs and q.status not in ('published', 'rejected')) needs_answers,
               count(*) filter (where q.status = 'verified') verified,
               count(*) filter (where q.status = 'published') published,
               count(*) total
        from public.questions q
        cross join lateral (
          select case when q.question_type = 'mcq'
                      then not exists (select 1 from public.question_options o where o.question_id = q.id and o.is_correct)
                      else coalesce(btrim(q.model_answer), '') = '' end needs
        ) na
        where q.desks @> array[d.code] and q.status not in ('archived', 'rejected')
      ) c
      where d.kind = 'base' or exists (select 1 from public.editor_assignments a where a.desk = d.code)
    ), '[]'::jsonb),
    'editors', coalesce((
      select jsonb_agg(jsonb_build_object(
               'email', u.email, 'desk', a.desk,
               'reviewed', r.total, 'reviewed_7d', r.week, 'last_at', r.last_at) order by a.desk, u.email)
      from public.editor_assignments a
      join auth.users u on u.id = a.user_id
      cross join lateral (
        select count(*) total, count(*) filter (where cr.created_at > now() - interval '7 days') week, max(cr.created_at) last_at
        from public.content_reviews cr
        where cr.reviewer_id = a.user_id and cr.entity_type = 'question' and cr.action in ('approve', 'reject', 'request_revision')
      ) r
    ), '[]'::jsonb),
    'no_desk_waiting', (
      select count(*) from public.questions q
      where q.desks = '{}' and q.status in ('draft', 'ai_generated', 'awaiting_review', 'revision_requested')
    )
  ) end;
$$;

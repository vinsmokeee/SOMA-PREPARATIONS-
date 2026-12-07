-- Editor progress counter (founder, 7 Dec 2026): for every desk, how many questions are still to review, checked and
-- published, and what each editor has reviewed. Numbers only, never question content. Founder / user managers only.
-- Counts are made as the owner (the same approach as desk_counts) so row security is not evaluated per question.

-- Reviews are looked up by reviewer: index the foreign key (a rule for tables that grow).
create index if not exists content_reviews_reviewer_idx on public.content_reviews (reviewer_id, created_at desc);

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
               'verified', c.verified, 'published', c.published, 'total', c.total) order by d.code)
      from public.editor_desks d
      cross join lateral (
        select count(*) filter (where q.status in ('draft', 'ai_generated', 'awaiting_review', 'revision_requested')) review,
               count(*) filter (where q.flagged and q.status not in ('published', 'rejected')) flagged,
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
revoke all on function public.admin_editor_progress() from public, anon;
grant execute on function public.admin_editor_progress() to authenticated;

-- Founder, 23 Dec 2026: "when I click the administration it takes a very long time". The staff-progress report read every
-- question's full row once per desk (0.55 s warm, up to 7 s cold). One small index now answers all the counting without opening
-- the questions themselves; only questions not yet published are opened, to see whether an answer is missing. Same numbers.

create index if not exists questions_counts_idx on public.questions
  (stage, status, flagged, paper_id, specialisation_id, subject_group_id, question_type) include (desks);

create or replace function public.admin_editor_progress()
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select case when not public.has_permission('users.manage') then '{}'::jsonb else jsonb_build_object(
    'desks', coalesce((
      with grouped as (
        select q.desks, q.status, q.flagged, count(*) n
        from public.questions q where q.status not in ('archived', 'rejected') group by 1, 2, 3
      ), c as (
        select u.code,
               sum(g.n) filter (where g.status in ('draft', 'ai_generated', 'awaiting_review', 'revision_requested')) review,
               sum(g.n) filter (where g.flagged) flagged,
               sum(g.n) filter (where g.status = 'verified') verified,
               sum(g.n) filter (where g.status = 'published') published,
               sum(g.n) total
        from grouped g cross join lateral unnest(g.desks) u(code) group by 1
      ), na as (
        select u.code, count(*) needs
        from public.questions q cross join lateral unnest(q.desks) u(code)
        where q.status not in ('published', 'archived', 'rejected')
          and case when q.question_type = 'mcq'
                   then not exists (select 1 from public.question_options o where o.question_id = q.id and o.is_correct)
                   else coalesce(btrim(q.model_answer), '') = '' end
        group by 1
      )
      select jsonb_agg(jsonb_build_object(
               'desk', d.code, 'name', d.name,
               'review', coalesce(c.review, 0), 'flagged', coalesce(c.flagged, 0), 'needs_answers', coalesce(na.needs, 0),
               'verified', coalesce(c.verified, 0), 'published', coalesce(c.published, 0), 'total', coalesce(c.total, 0))
             order by d.kind, d.sort_order, d.code)
      from public.editor_desks d left join c on c.code = d.code left join na on na.code = d.code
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

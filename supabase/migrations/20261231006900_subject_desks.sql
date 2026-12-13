-- Subject desks (founder, 13 Dec 2026): "list all the subjects so I can give each editor access to their speciality".
-- Every Paper III subject (specialisation) gets its own desk 'sp-<code>' and every Paper II subject group gets 'gr-<code>'.
-- They are ADDED to the existing desks (a question can be on several), so English / Dzongkha / Drungtsho / Microbiology /
-- Biotechnology / PE desks work exactly as before. Editors are still not staff: they see and review only their desks; publishing
-- stays with the founder.
alter table public.editor_desks drop constraint if exists editor_desks_code_check;
alter table public.editor_desks add constraint editor_desks_code_check check (code ~ '^[a-z][a-z0-9_-]{1,60}$');
alter table public.editor_desks add column if not exists kind text not null default 'base' check (kind in ('base', 'group', 'subject'));

insert into public.editor_desks (code, name, description, sort_order, kind)
select 'gr-' || g.code, g.name, 'Paper II (shared by every subject in this group)', 100 + row_number() over (order by g.name), 'group'
from public.subject_groups g
where g.code <> 'traditional-medicine'
  and exists (select 1 from public.questions q where q.subject_group_id = g.id and q.specialisation_id is null and q.stage = 'ME')
on conflict (code) do update set name = excluded.name, description = excluded.description, kind = excluded.kind;

insert into public.editor_desks (code, name, description, sort_order, kind)
select 'sp-' || s.code, s.name, 'Paper III subject', 200 + row_number() over (order by s.name), 'subject'
from public.specialisations s
where s.is_active and s.code not in ('microbiology', 'biotechnology', 'drungtsho')
on conflict (code) do update set name = excluded.name, description = excluded.description, kind = excluded.kind;

create or replace function public.question_desks(_stage public.exam_stage, _subject uuid, _spec uuid, _group uuid,
                                                 _stem text, _model text, _explanation text)
returns text[]
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  _subject_slug text := (select slug from public.subjects where id = _subject);
  _spec_code text := (select code from public.specialisations where id = _spec);
  _group_code text := (select code from public.subject_groups where id = _group);
  _tibetan boolean := coalesce(_stem, '') ~ '[ༀ-࿿]' or coalesce(_model, '') ~ '[ༀ-࿿]' or coalesce(_explanation, '') ~ '[ༀ-࿿]';
  _dz boolean := _tibetan or _subject_slug in ('dzongkha', 'dzongkha-communication', 'dzongkha-language',
                                               'dzongkha-language-general-knowledge', 'buddhist-studies');
  _out text[] := '{}';
begin
  if _spec_code = 'drungtsho' or _group_code = 'traditional-medicine' then
    _out := _out || 'drungtsho'::text;
  elsif _dz then
    _out := _out || 'dzongkha'::text;
  else
    _out := _out || 'english'::text;
  end if;
  if _spec_code = 'microbiology' then
    _out := _out || 'microbiology'::text;
  end if;
  if _spec_code = 'biotechnology' then
    _out := _out || 'biotechnology'::text;
  end if;
  if _stage = 'ME' then
    if _spec_code is not null and _spec_code not in ('microbiology', 'biotechnology', 'drungtsho') then
      _out := _out || ('sp-' || _spec_code);
    elsif _spec_code is null and _group_code is not null and _group_code <> 'traditional-medicine' then
      _out := _out || ('gr-' || _group_code);
    end if;
  end if;
  if _stage = 'PE' then
    _out := _out || 'pe'::text;
  end if;
  return _out;
end;
$$;

-- Backfill only the ME questions whose desks change. Metadata only (no updated_at, audit, workflow or cache bump).
alter table public.questions disable trigger questions_updated_at;
alter table public.questions disable trigger audit_questions;
alter table public.questions disable trigger questions_workflow;
alter table public.questions disable trigger questions_bump_content_ver;
update public.questions q
set desks = d.new_desks
from (
  select id, public.question_desks(stage, subject_id, specialisation_id, subject_group_id, stem, model_answer, explanation) new_desks, desks
  from public.questions where stage = 'ME' and (specialisation_id is not null or subject_group_id is not null)
) d
where d.id = q.id and d.new_desks is distinct from q.desks;
alter table public.questions enable trigger questions_updated_at;
alter table public.questions enable trigger audit_questions;
alter table public.questions enable trigger questions_workflow;
alter table public.questions enable trigger questions_bump_content_ver;

-- The progress card lists the main desks, and a subject desk only once it has an editor (65 more rows would bury it).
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
revoke all on function public.admin_editor_progress() from public, anon;
grant execute on function public.admin_editor_progress() to authenticated;

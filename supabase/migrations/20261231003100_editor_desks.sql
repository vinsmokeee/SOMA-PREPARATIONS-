-- Editor desks (founder, 1 Dec 2026): subject editors who see and review ONLY their own questions.
--   Desks: Dzongkha (all Dzongkha questions), Drungtsho (Traditional Medicine), English (all English questions),
--   Microbiology, PE (all PE questions). A question can be on more than one desk (e.g. a PE Dzongkha question).
--   The super administrator sees every desk. Editors are NOT staff: they get no other admin access.
--   Access is given by e-mail (grant_editor_desk); an e-mail without an account yet becomes an invitation that is
--   claimed automatically when that person signs up.
--   "Flagged" = questions Claude was unsure about (from the review notes recorded when they were loaded), so
--   editors look at them first; an editor can remove or add a flag.

-- Desks --------------------------------------------------------------------------------------------------------
create table if not exists public.editor_desks (
  code        text primary key check (code ~ '^[a-z]+$'),
  name        text not null,
  description text not null default '',
  sort_order  int not null default 0
);
alter table public.editor_desks enable row level security;
create policy editor_desks_read on public.editor_desks for select to authenticated using (true);
grant select on public.editor_desks to authenticated;

insert into public.editor_desks (code, name, description, sort_order) values
  ('dzongkha', 'Dzongkha', 'All questions written in Dzongkha (PE and ME), except Traditional Medicine.', 1),
  ('drungtsho', 'Drungtsho (Traditional Medicine)', 'Traditional Medicine questions: Paper II and Paper III.', 2),
  ('english', 'English', 'All English language questions (PE and ME).', 3),
  ('microbiology', 'Microbiology', 'Microbiology Technical Paper III questions.', 4),
  ('pe', 'PE (Preliminary Examination)', 'All Preliminary Examination questions.', 5)
on conflict (code) do update set name = excluded.name, description = excluded.description, sort_order = excluded.sort_order;

create table if not exists public.editor_assignments (
  user_id    uuid not null references auth.users (id) on delete cascade,
  desk       text not null references public.editor_desks (code) on delete cascade,
  granted_by uuid references auth.users (id) on delete set null,
  granted_at timestamptz not null default now(),
  primary key (user_id, desk)
);
create index if not exists editor_assignments_desk_idx on public.editor_assignments (desk);
create index if not exists editor_assignments_granted_by_idx on public.editor_assignments (granted_by);
alter table public.editor_assignments enable row level security;
create policy editor_assignments_read on public.editor_assignments for select to authenticated
  using (user_id = (select auth.uid()) or (select public.has_permission('users.manage')));
revoke all on public.editor_assignments from anon, authenticated;
grant select on public.editor_assignments to authenticated;

create table if not exists public.editor_invites (
  email      text not null check (email = lower(btrim(email)) and email ~ '^[^@\s]+@[^@\s]+\.[^@\s]+$'),
  desk       text not null references public.editor_desks (code) on delete cascade,
  granted_by uuid references auth.users (id) on delete set null,
  created_at timestamptz not null default now(),
  primary key (email, desk)
);
create index if not exists editor_invites_desk_idx on public.editor_invites (desk);
create index if not exists editor_invites_granted_by_idx on public.editor_invites (granted_by);
alter table public.editor_invites enable row level security;
create policy editor_invites_read on public.editor_invites for select to authenticated
  using ((select public.has_permission('users.manage')));
revoke all on public.editor_invites from anon, authenticated;
grant select on public.editor_invites to authenticated;

-- The signed-in user's desks (super administrator: all). Call as (select public.my_desks()) in policies.
create or replace function public.my_desks()
returns text[]
language sql
stable
security definer
set search_path = ''
as $$
  select case
    when public.is_super_admin() then (select coalesce(array_agg(code order by sort_order), '{}') from public.editor_desks)
    else coalesce((select array_agg(desk order by desk) from public.editor_assignments where user_id = auth.uid()), '{}')
  end;
$$;
revoke all on function public.my_desks() from public, anon;
grant execute on function public.my_desks() to authenticated, service_role;

-- Which desks a question belongs to (computed on write, stored in questions.desks) ----------------------------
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
  _out text[] := '{}';
begin
  if _spec_code = 'drungtsho' or _group_code = 'traditional-medicine' then
    _out := _out || 'drungtsho'::text;
  elsif _tibetan or _subject_slug in ('dzongkha', 'dzongkha-communication', 'dzongkha-language',
                                      'dzongkha-language-general-knowledge', 'buddhist-studies') then
    _out := _out || 'dzongkha'::text;
  end if;
  if _subject_slug in ('english-communication', 'english-general-knowledge', 'english-language', 'english-language-current-affairs')
     or (_subject_slug = 'language-general-knowledge' and not _tibetan) then
    _out := _out || 'english'::text;
  end if;
  if _spec_code = 'microbiology' then
    _out := _out || 'microbiology'::text;
  end if;
  if _stage = 'PE' then
    _out := _out || 'pe'::text;
  end if;
  return _out;
end;
$$;
revoke all on function public.question_desks(public.exam_stage, uuid, uuid, uuid, text, text, text) from public, anon, authenticated;

alter table public.questions add column if not exists desks text[] not null default '{}';
alter table public.questions add column if not exists flagged boolean not null default false;
alter table public.questions add column if not exists flag_note text check (flag_note is null or char_length(flag_note) <= 1000);
create index if not exists questions_desks_idx on public.questions using gin (desks);

create or replace function public.set_question_desks()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  new.desks := public.question_desks(new.stage, new.subject_id, new.specialisation_id, new.subject_group_id,
                                     new.stem, new.model_answer, new.explanation);
  return new;
end;
$$;
revoke all on function public.set_question_desks() from public, anon, authenticated;
drop trigger if exists questions_desks on public.questions;
create trigger questions_desks before insert or update of stage, subject_id, specialisation_id, subject_group_id, stem, model_answer, explanation
  on public.questions for each row execute function public.set_question_desks();

-- Backfill desks and flags without firing the row triggers (updated_at, audit log, workflow, cache bump): metadata only.
alter table public.questions disable trigger questions_updated_at;
alter table public.questions disable trigger audit_questions;
alter table public.questions disable trigger questions_workflow;
alter table public.questions disable trigger questions_bump_content_ver;
update public.questions q
set desks = public.question_desks(q.stage, q.subject_id, q.specialisation_id, q.subject_group_id, q.stem, q.model_answer, q.explanation);
update public.questions q
set flagged = true,
    flag_note = left(f.note, 1000)
from (
  select q2.id, string_agg(i, ' ' order by i) note
  from public.questions q2, jsonb_array_elements_text(coalesce(q2.ai_review -> 'issues', '[]'::jsonb)) i
  where q2.status not in ('published', 'archived', 'rejected')
    and i ~* '(not sure|best guess|best attempt|not verified|must confirm|could not be confirmed|could not confirm|cannot confirm|unconfirmed|illustrative|expert should check|check carefully|does not follow|flagged|uncertain|a drungtsho must check the answer|: check\.)'
  group by q2.id
) f
where f.id = q.id;
alter table public.questions enable trigger questions_updated_at;
alter table public.questions enable trigger audit_questions;
alter table public.questions enable trigger questions_workflow;
alter table public.questions enable trigger questions_bump_content_ver;

-- Policies: editors read and edit the questions on their desks ------------------------------------------------
alter policy questions_staff_read on public.questions using (
  (select public.has_permission('questions.create')) or (select public.has_permission('questions.review'))
  or (select public.has_permission('exams.manage')) or (desks && (select public.my_desks())));
alter policy questions_update on public.questions
  using ((select public.has_permission('questions.create')) or (select public.has_permission('questions.review'))
         or (desks && (select public.my_desks())))
  with check ((select public.has_permission('questions.create')) or (select public.has_permission('questions.review'))
              or (desks && (select public.my_desks())));

alter policy question_options_staff on public.question_options
  using ((select public.has_permission('questions.create')) or (select public.has_permission('questions.review'))
         or (select public.has_permission('exams.manage'))
         or exists (select 1 from public.questions q where q.id = question_id and q.desks && (select public.my_desks())))
  with check ((select public.has_permission('questions.create')) or (select public.has_permission('questions.review'))
              or exists (select 1 from public.questions q where q.id = question_id and q.desks && (select public.my_desks())));
alter policy question_references_staff on public.question_references
  using ((select public.has_permission('questions.create')) or (select public.has_permission('questions.review'))
         or exists (select 1 from public.questions q where q.id = question_id and q.desks && (select public.my_desks())))
  with check ((select public.has_permission('questions.create')) or (select public.has_permission('questions.review'))
              or exists (select 1 from public.questions q where q.id = question_id and q.desks && (select public.my_desks())));
alter policy rubric_criteria_staff on public.rubric_criteria
  using ((select public.has_permission('questions.create')) or (select public.has_permission('questions.review'))
         or (select public.has_permission('evaluations.perform'))
         or exists (select 1 from public.questions q where q.id = question_id and q.desks && (select public.my_desks())))
  with check ((select public.has_permission('questions.create')) or (select public.has_permission('questions.review'))
              or exists (select 1 from public.questions q where q.id = question_id and q.desks && (select public.my_desks())));

alter policy content_reviews_read on public.content_reviews using (
  (select public.is_staff())
  or (entity_type = 'question' and exists (select 1 from public.questions q where q.id = entity_id and q.desks && (select public.my_desks()))));
alter policy content_reviews_insert on public.content_reviews with check (
  reviewer_id = (select auth.uid()) and (
    (select public.is_staff())
    or (entity_type = 'question' and exists (select 1 from public.questions q where q.id = entity_id and q.desks && (select public.my_desks())))));

-- Workflow: a desk editor may verify and edit the questions on their desk (publishing stays with questions.publish)
create or replace function public.enforce_question_workflow()
returns trigger
language plpgsql
set search_path = ''
as $$
declare
  _reviewer boolean := auth.uid() is null or public.has_permission('questions.review') or (new.desks && public.my_desks());
begin
  if new.status = 'published' and (tg_op = 'INSERT' or old.status is distinct from 'published') then
    if tg_op = 'INSERT' or old.status <> 'verified' then
      raise exception 'A question must be verified before it is published (current: %)',
        coalesce(old.status::text, 'new');
    end if;
    if auth.uid() is not null and not public.has_permission('questions.publish') then
      raise exception 'Missing permission questions.publish';
    end if;
    new.published_at := coalesce(new.published_at, now());
  end if;

  if new.status = 'verified' and (tg_op = 'INSERT' or old.status is distinct from 'verified') then
    if not _reviewer then
      raise exception 'Missing permission questions.review';
    end if;
    new.verified_by := coalesce(new.verified_by, auth.uid());
    new.verified_at := coalesce(new.verified_at, now());
  end if;

  if tg_op = 'UPDATE' and (new.stem is distinct from old.stem or new.explanation is distinct from old.explanation
                            or new.model_answer is distinct from old.model_answer) then
    -- Editing the content of live/verified questions is a reviewer-level action.
    if old.status in ('verified', 'published') and not _reviewer then
      raise exception 'Only reviewers may edit the content of verified or published questions';
    end if;
    new.version := old.version + 1;
  end if;
  return new;
end;
$$;

create or replace function public.review_question(_id uuid, _action text, _comment text default null)
returns public.content_status
language plpgsql
security invoker
set search_path = ''
as $$
declare
  _q public.questions%rowtype;
  _to public.content_status;
  _correct int;
  _opts int;
begin
  select * into _q from public.questions where id = _id;
  if _q.id is null then
    raise exception 'QUESTION_NOT_FOUND' using errcode = 'P0002';
  end if;

  _to := case _action
    when 'submit' then case when _q.status in ('draft', 'revision_requested', 'ai_generated', 'rejected') then 'awaiting_review' end
    when 'verify' then case when _q.status = 'awaiting_review' then 'verified' end
    when 'request_revision' then case when _q.status in ('awaiting_review', 'verified', 'ai_generated') then 'revision_requested' end
    when 'reject' then case when _q.status in ('draft', 'ai_generated', 'awaiting_review', 'verified', 'revision_requested') then 'rejected' end
    when 'publish' then case when _q.status = 'verified' then 'published' end
    when 'unpublish' then case when _q.status = 'published' then 'verified' end
    when 'archive' then case when _q.status <> 'archived' then 'archived' end
  end::public.content_status;
  if _to is null then
    raise exception 'INVALID_TRANSITION' using errcode = 'P0001';
  end if;
  if _action in ('request_revision', 'reject') and coalesce(btrim(_comment), '') = '' then
    raise exception 'COMMENT_REQUIRED' using errcode = 'P0001';
  end if;
  if _action in ('archive', 'request_revision', 'reject')
     and not (public.has_permission('questions.review') or _q.desks && public.my_desks()) then
    raise exception 'Missing permission questions.review' using errcode = '42501';
  end if;
  if _action = 'unpublish' and not public.has_permission('questions.publish') then
    raise exception 'Missing permission questions.publish' using errcode = '42501';
  end if;

  -- Completeness checks before a question can be verified.
  if _action = 'verify' then
    if _q.question_type = 'mcq' then
      select count(*), count(*) filter (where is_correct) into _opts, _correct
      from public.question_options where question_id = _id;
      if _opts < 2 or _correct <> 1 then
        raise exception 'MCQ_NEEDS_TWO_OPTIONS_ONE_CORRECT' using errcode = 'P0001';
      end if;
      if coalesce(btrim(_q.explanation), '') = '' then
        raise exception 'EXPLANATION_REQUIRED' using errcode = 'P0001';
      end if;
    elsif coalesce(btrim(_q.model_answer), '') = '' then
      raise exception 'MODEL_ANSWER_REQUIRED' using errcode = 'P0001';
    end if;
    if _q.subject_id is null then
      raise exception 'SUBJECT_REQUIRED' using errcode = 'P0001';
    end if;
  end if;

  -- An exam that is live must not lose a question. Students' personal practice
  -- sets (owner_id set) do not block it: they only ever serve published questions.
  if _action in ('unpublish', 'archive') and exists (
    select 1 from public.exam_questions eq join public.exams e on e.id = eq.exam_id
    where eq.question_id = _id and e.status = 'published' and e.owner_id is null) then
    raise exception 'QUESTION_IN_PUBLISHED_EXAM' using errcode = 'P0001';
  end if;

  update public.questions set status = _to where id = _id;
  if not found then
    raise exception 'Missing permission' using errcode = '42501';
  end if;

  insert into public.content_reviews (entity_type, entity_id, reviewer_id, action, from_status, to_status, comment)
  values ('question', _id, auth.uid(),
          case _action when 'verify' then 'approve' else _action end,
          _q.status, _to, nullif(btrim(_comment), ''));
  return _to;
end;
$$;

-- Flag / unflag (desk editors and reviewers; RLS decides which rows)
create or replace function public.set_question_flag(_id uuid, _flagged boolean, _note text default null)
returns void
language plpgsql
security invoker
set search_path = ''
as $$
begin
  update public.questions
  set flagged = _flagged,
      flag_note = case when _flagged then left(nullif(btrim(coalesce(_note, '')), ''), 1000) else flag_note end
  where id = _id;
  if not found then
    raise exception 'QUESTION_NOT_FOUND' using errcode = 'P0002';
  end if;
  insert into public.content_reviews (entity_type, entity_id, reviewer_id, action, comment)
  values ('question', _id, auth.uid(), 'comment',
          case when _flagged then 'Flagged for checking' || coalesce(': ' || nullif(btrim(coalesce(_note, '')), ''), '')
               else 'Flag removed: looks correct' end);
end;
$$;
revoke all on function public.set_question_flag(uuid, boolean, text) from public, anon;
grant execute on function public.set_question_flag(uuid, boolean, text) to authenticated;

-- Desk lists: one call per page (RLS applies; the desk filter uses the GIN index) ------------------------------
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
      when 'flagged' then b.flagged and b.status not in ('published', 'rejected')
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
revoke all on function public.desk_questions(text, text, text, int) from public, anon;
grant execute on function public.desk_questions(text, text, text, int) to authenticated;

create or replace function public.desk_counts(_desk text)
returns jsonb
language sql
stable
security invoker
set search_path = ''
as $$
  with base as (
    select q.status, q.flagged,
           case when q.question_type = 'mcq'
                then not exists (select 1 from public.question_options o where o.question_id = q.id and o.is_correct)
                else coalesce(btrim(q.model_answer), '') = '' end needs_answer
    from public.questions q
    where q.desks @> array[_desk] and q.status <> 'archived'
  )
  select jsonb_build_object(
    'flagged', count(*) filter (where flagged and status not in ('published', 'rejected')),
    'needs_answers', count(*) filter (where needs_answer and status not in ('published', 'rejected')),
    'review', count(*) filter (where not flagged and not needs_answer and status in ('draft', 'ai_generated', 'awaiting_review', 'revision_requested')),
    'verified', count(*) filter (where status = 'verified'),
    'published', count(*) filter (where status = 'published'),
    'all', count(*))
  from base;
$$;
revoke all on function public.desk_counts(text) from public, anon;
grant execute on function public.desk_counts(text) to authenticated;

-- Giving and removing access by e-mail (users.manage: the super administrator) ---------------------------------
create or replace function public.grant_editor_desk(_email text, _desk text)
returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  _e text := lower(btrim(coalesce(_email, '')));
  _uid uuid;
begin
  if not public.has_permission('users.manage') then
    raise exception 'Missing permission users.manage' using errcode = '42501';
  end if;
  if _e !~ '^[^@\s]+@[^@\s]+\.[^@\s]+$' then
    raise exception 'INVALID_EMAIL' using errcode = 'P0001';
  end if;
  if not exists (select 1 from public.editor_desks where code = _desk) then
    raise exception 'UNKNOWN_DESK' using errcode = 'P0001';
  end if;
  select id into _uid from auth.users where lower(email) = _e limit 1;
  if _uid is null then
    insert into public.editor_invites (email, desk, granted_by) values (_e, _desk, auth.uid()) on conflict do nothing;
    return 'invited';
  end if;
  insert into public.editor_assignments (user_id, desk, granted_by) values (_uid, _desk, auth.uid()) on conflict do nothing;
  return 'granted';
end;
$$;
revoke all on function public.grant_editor_desk(text, text) from public, anon;
grant execute on function public.grant_editor_desk(text, text) to authenticated;

create or replace function public.revoke_editor_desk(_email text, _desk text)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  _e text := lower(btrim(coalesce(_email, '')));
begin
  if not public.has_permission('users.manage') then
    raise exception 'Missing permission users.manage' using errcode = '42501';
  end if;
  delete from public.editor_invites where email = _e and desk = _desk;
  delete from public.editor_assignments a using auth.users u
  where a.user_id = u.id and lower(u.email) = _e and a.desk = _desk;
end;
$$;
revoke all on function public.revoke_editor_desk(text, text) from public, anon;
grant execute on function public.revoke_editor_desk(text, text) to authenticated;

create or replace function public.list_editors()
returns table (email text, desk text, status text, since timestamptz)
language sql
stable
security definer
set search_path = ''
as $$
  select u.email::text, a.desk, 'active', a.granted_at
  from public.editor_assignments a join auth.users u on u.id = a.user_id
  where public.has_permission('users.manage')
  union all
  select i.email, i.desk, 'invited', i.created_at from public.editor_invites i
  where public.has_permission('users.manage')
  order by 2, 1;
$$;
revoke all on function public.list_editors() from public, anon;
grant execute on function public.list_editors() to authenticated;

-- An invited e-mail becomes an editor as soon as that person has an account.
create or replace function public.claim_editor_invites()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if new.email is null then
    return new;
  end if;
  insert into public.editor_assignments (user_id, desk, granted_by)
  select new.id, i.desk, i.granted_by from public.editor_invites i where i.email = lower(new.email)
  on conflict do nothing;
  delete from public.editor_invites where email = lower(new.email);
  return new;
end;
$$;
revoke all on function public.claim_editor_invites() from public, anon, authenticated;
drop trigger if exists claim_editor_invites on auth.users;
create trigger claim_editor_invites after insert or update of email on auth.users
  for each row execute function public.claim_editor_invites();

create trigger audit_editor_assignments after insert or update or delete on public.editor_assignments
  for each row execute function public.audit_row_change();
create trigger audit_editor_invites after insert or update or delete on public.editor_invites
  for each row execute function public.audit_row_change();

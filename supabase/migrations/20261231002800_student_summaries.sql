-- Precomputed student summaries (founder, 1 Dec 2026: load test showed my_me_progress and practice_options use ~52% of
-- the database's time; students reopen the same pages many times between answers).
--
-- Read-through cache with version stamps, so a summary can never be stale:
--   * A summary is reused only if ALL of these are unchanged since it was built:
--       - the student's own version (bumped by any change to their attempts, answers, evaluations, profile or
--         entitlements - triggers below),
--       - the content version (bumped by any change to questions, papers, paper patterns, subjects, topics,
--         specialisations or subject groups),
--       - the key: the student's entry (category, subject, Paper II group) and access (PE/ME Premium, staff),
--         worked out fresh on every call (this also covers a package expiring by date).
--   * Otherwise the summary is computed fresh (the original function, renamed *_fresh) and stored.
-- The original functions are unchanged apart from the name; the results are identical by construction.
-- Nothing is deleted. To switch the cache off, point my_me_progress/practice_options back at the *_fresh functions.

create table if not exists public.summary_versions (
  id boolean primary key default true check (id),
  content_ver bigint not null default 1
);
insert into public.summary_versions (id) values (true) on conflict do nothing;

create table if not exists public.summary_user_versions (
  user_id uuid primary key references auth.users (id) on delete cascade,
  ver bigint not null default 1
);

create table if not exists public.student_summaries (
  user_id uuid not null references auth.users (id) on delete cascade,
  kind text not null,
  arg text not null default '',
  key text not null,
  user_ver bigint not null,
  content_ver bigint not null,
  payload jsonb not null,
  built_at timestamptz not null default now(),
  primary key (user_id, kind, arg)
);

alter table public.summary_versions enable row level security;
alter table public.summary_user_versions enable row level security;
alter table public.student_summaries enable row level security;
-- No policies: only the SECURITY DEFINER functions below read or write these tables.
revoke all on public.summary_versions, public.summary_user_versions, public.student_summaries from anon, authenticated;

-- Version bumps -------------------------------------------------------------------------------------------------------
create or replace function public.bump_content_ver()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  update public.summary_versions set content_ver = content_ver + 1 where id;
  return null;
end $$;

create or replace function public.bump_user_ver(_uid uuid)
returns void language sql security definer set search_path = '' as $$
  insert into public.summary_user_versions (user_id, ver) values (_uid, 2)
  on conflict (user_id) do update set ver = public.summary_user_versions.ver + 1;
$$;

create or replace function public.bump_user_ver_row()
returns trigger language plpgsql security definer set search_path = '' as $$
declare _r record; _uid uuid;
begin
  _r := case when tg_op = 'DELETE' then old else new end;
  -- IF branches (not CASE): each table's row only has its own fields
  if tg_table_name in ('exam_attempts', 'entitlements') then
    _uid := _r.user_id;
  elsif tg_table_name = 'profiles' then
    _uid := _r.id;
  elsif tg_table_name = 'attempt_answers' then
    select a.user_id into _uid from public.exam_attempts a where a.id = _r.attempt_id;
  elsif tg_table_name = 'evaluations' then
    select a.user_id into _uid from public.attempt_answers aa join public.exam_attempts a on a.id = aa.attempt_id
    where aa.id = _r.answer_id;
  end if;
  if _uid is not null and exists (select 1 from auth.users where id = _uid) then
    perform public.bump_user_ver(_uid);
  end if;
  return null;
end $$;
revoke all on function public.bump_content_ver(), public.bump_user_ver(uuid), public.bump_user_ver_row() from public, anon, authenticated;

do $$
declare t text;
begin
  foreach t in array array['questions', 'exam_papers', 'exam_paper_categories', 'paper_blueprint_sections',
                           'paper_group_settings', 'subjects', 'topics', 'specialisations', 'subject_groups'] loop
    execute format('drop trigger if exists %I on public.%I', t || '_bump_content_ver', t);
    execute format('create trigger %I after insert or update or delete or truncate on public.%I for each statement execute function public.bump_content_ver()',
                   t || '_bump_content_ver', t);
  end loop;
  foreach t in array array['exam_attempts', 'attempt_answers', 'evaluations', 'entitlements', 'profiles'] loop
    execute format('drop trigger if exists %I on public.%I', t || '_bump_user_ver', t);
    execute format('create trigger %I after insert or update or delete on public.%I for each row execute function public.bump_user_ver_row()',
                   t || '_bump_user_ver', t);
  end loop;
end $$;

-- The original functions, renamed ---------------------------------------------------------------------------------------
alter function public.my_me_progress(uuid) rename to my_me_progress_fresh;
alter function public.practice_options(public.exam_stage) rename to practice_options_fresh;
revoke all on function public.my_me_progress_fresh(uuid) from public, anon, authenticated;
revoke all on function public.practice_options_fresh(public.exam_stage) from public, anon, authenticated;

-- Read-through cache ----------------------------------------------------------------------------------------------------
create or replace function public.cached_summary(_kind text, _arg text)
returns jsonb
language plpgsql
volatile
security definer
set search_path = ''
as $$
declare
  _uid uuid := auth.uid();
  _key text;
  _uv bigint;
  _cv bigint;
  _out jsonb;
begin
  if _uid is null then
    raise exception 'NOT_SIGNED_IN' using errcode = '42501';
  end if;
  select concat_ws('|', p.entry_category_id, p.specialisation_id, coalesce(p.subject_group_id, sp.subject_group_id),
                   public.has_stage_access('PE'), public.has_stage_access('ME'), public.has_permission('exams.manage'))
    into _key
  from public.profiles p left join public.specialisations sp on sp.id = p.specialisation_id where p.id = _uid;
  _key := coalesce(_key, 'none');
  select coalesce((select ver from public.summary_user_versions where user_id = _uid), 1) into _uv;
  select content_ver into _cv from public.summary_versions where id;

  select s.payload into _out from public.student_summaries s
  where s.user_id = _uid and s.kind = _kind and s.arg = _arg and s.key = _key and s.user_ver = _uv and s.content_ver = _cv;
  if found then
    return _out;
  end if;

  _out := case _kind
    when 'me_progress' then public.my_me_progress_fresh(nullif(_arg, '')::uuid)
    when 'practice_options' then public.practice_options_fresh(_arg::public.exam_stage)
  end;
  insert into public.student_summaries (user_id, kind, arg, key, user_ver, content_ver, payload)
  values (_uid, _kind, _arg, _key, _uv, _cv, _out)
  on conflict (user_id, kind, arg) do update
    set key = excluded.key, user_ver = excluded.user_ver, content_ver = excluded.content_ver,
        payload = excluded.payload, built_at = now();
  return _out;
end;
$$;
revoke all on function public.cached_summary(text, text) from public, anon, authenticated;

create function public.my_me_progress(_paper uuid default null)
returns jsonb language sql volatile security definer set search_path = '' as $$
  select public.cached_summary('me_progress', coalesce(_paper::text, ''));
$$;
revoke all on function public.my_me_progress(uuid) from public, anon;
grant execute on function public.my_me_progress(uuid) to authenticated, service_role;

create function public.practice_options(_stage public.exam_stage)
returns jsonb language plpgsql volatile security definer set search_path = '' as $$
begin
  if auth.uid() is null then
    raise exception 'NOT_SIGNED_IN' using errcode = '42501';
  end if;
  return public.cached_summary('practice_options', _stage::text);
end $$;
revoke all on function public.practice_options(public.exam_stage) from public, anon;
grant execute on function public.practice_options(public.exam_stage) to authenticated, service_role;

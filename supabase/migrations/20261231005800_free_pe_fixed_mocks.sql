-- Free PE accounts: fixed free mocks instead of a new random draw every day (founder, 8 Dec 2026).
-- Before: one 25-question mock a day drawn from the whole PE bank = about 1,500 different questions over two months free.
-- Now: free accounts get the SAME 25-question free mock(s): one first set that never changes, plus ONE new 25-question set
-- every Sunday (Bhutan). Each day a free student still gets one test (the old one-a-day rule is unchanged); they are given
-- the released set they have taken the fewest times (a new set first), so unfinished sets come before repeats.
-- Premium and staff are untouched (full 100-question mocks, new questions every time).
-- The new sets are built automatically by pg_cron job soma-free-pe-weekly (script scripts/me/session-tools/prod/schedule_free_pe_weekly.sql).
-- Undo: rename create_mock_test_full back to create_mock_test (drop the wrapper) and unschedule the job.

create table public.free_pe_mocks (
  exam_id     uuid primary key references public.exams (id) on delete cascade,
  release_on  date not null,
  created_at  timestamptz not null default now()
);
create index free_pe_mocks_release_idx on public.free_pe_mocks (release_on);
alter table public.free_pe_mocks enable row level security;
revoke all on public.free_pe_mocks from anon, authenticated;

-- Builds one shared, published, free 25-question PE mock from the published PE bank (internal; no student can call it).
create or replace function public.build_free_pe_mock(_release date)
returns uuid language plpgsql security definer set search_path = '' as $$
declare
  _paper public.exam_papers%rowtype; _sections int; _per int; _s record; _ids uuid[] := '{}'; _more uuid[]; _exam uuid; _n int; _no int;
begin
  select * into _paper from public.exam_papers where stage = 'PE' and code = 'pe';
  select count(*) into _sections from public.paper_sections where paper_id = _paper.id and subject_id is not null;
  _per := case when _sections > 0 then ceil(25.0 / _sections)::int else 25 end;
  for _s in select subject_id from public.paper_sections where paper_id = _paper.id and subject_id is not null order by sort_order loop
    -- questions not in any earlier free set come first; reading-passage questions are left out (a passage needs all its questions)
    select coalesce(array_agg(x.id), '{}') into _more from (
      select q.id from public.questions q
      where q.status = 'published' and q.question_type = 'mcq' and q.stage = 'PE' and q.subject_id = _s.subject_id and q.passage_group is null
        and q.origin is distinct from 'current_affairs'
      order by exists (select 1 from public.exam_questions eq join public.free_pe_mocks f on f.exam_id = eq.exam_id where eq.question_id = q.id), random()
      limit _per) x;
    _ids := _ids || _more;
  end loop;
  -- fill up from any section if some sections are short
  if cardinality(_ids) < 25 then
    select coalesce(array_agg(x.id), '{}') into _more from (
      select q.id from public.questions q
      where q.status = 'published' and q.question_type = 'mcq' and q.stage = 'PE' and q.passage_group is null
        and q.origin is distinct from 'current_affairs' and q.id <> all (_ids)
      order by exists (select 1 from public.exam_questions eq join public.free_pe_mocks f on f.exam_id = eq.exam_id where eq.question_id = q.id), random()
      limit 25 - cardinality(_ids)) x;
    _ids := _ids || _more;
  end if;
  _ids := _ids[1:25];
  _n := cardinality(_ids);
  if _n < 10 then raise exception 'NO_QUESTIONS' using errcode = 'P0001'; end if;
  select count(*) into _no from public.free_pe_mocks;
  insert into public.exams (slug, title, description, stage, kind, duration_minutes, total_marks, is_free, omr_mode, shuffle_questions, status, owner_id)
  values ('free-pe-mock-' || replace(gen_random_uuid()::text, '-', ''),
          'Free mock test ' || (_no + 1) || case when _no = 0 then '' else ' · ' || to_char(_release, 'DD Mon YYYY') end,
          _n || ' questions, timed like the real PE.', 'PE', 'mock',
          greatest(10, ceil(coalesce(_paper.duration_minutes, 150) * _n::numeric / coalesce(_paper.question_count, 100))::int),
          null, true, true, false, 'draft', null)
  returning id into _exam;
  insert into public.exam_questions (exam_id, question_id, position) select _exam, x.id, x.n from unnest(_ids) with ordinality as x(id, n);
  update public.exams set status = 'published' where id = _exam;
  insert into public.free_pe_mocks (exam_id, release_on) values (_exam, _release);
  return _exam;
end;
$$;
revoke all on function public.build_free_pe_mock(date) from public, anon, authenticated;

-- Weekly job: the very first call builds the first (permanent) set; after that one new set on each Sunday (Bhutan date).
create or replace function public.free_pe_weekly_mock()
returns uuid language plpgsql security definer set search_path = '' as $$
declare _today date := (now() at time zone 'Asia/Thimphu')::date;
begin
  if not exists (select 1 from public.free_pe_mocks) then return public.build_free_pe_mock(_today); end if;
  if extract(dow from _today) = 0 and not exists (select 1 from public.free_pe_mocks where release_on = _today) then
    return public.build_free_pe_mock(_today);
  end if;
  return null;
end;
$$;
revoke all on function public.free_pe_weekly_mock() from public, anon, authenticated;

-- create_mock_test: free PE accounts get a fixed free set; everyone else keeps the old behaviour (renamed, no longer callable directly).
alter function public.create_mock_test(public.exam_stage) rename to create_mock_test_full;
revoke all on function public.create_mock_test_full(public.exam_stage) from public, anon, authenticated;

create or replace function public.create_mock_test(_stage public.exam_stage default 'PE')
returns uuid language plpgsql security definer set search_path = '' as $$
declare _uid uuid := auth.uid(); _exam uuid;
begin
  if _uid is null then raise exception 'NOT_SIGNED_IN' using errcode = '42501'; end if;
  if _stage = 'PE' and not public.has_stage_access(_stage) and not public.has_permission('exams.manage') then
    if public.free_pe_used_today(_uid) then raise exception 'FREE_DAILY_LIMIT' using errcode = 'P0001'; end if;
    if not exists (select 1 from public.free_pe_mocks where release_on <= public.bhutan_today()) then perform public.free_pe_weekly_mock(); end if;
    select f.exam_id into _exam from public.free_pe_mocks f
    where f.release_on <= public.bhutan_today()
    order by (select count(*) from public.exam_attempts a where a.exam_id = f.exam_id and a.user_id = _uid), f.release_on desc limit 1;
    if _exam is null then raise exception 'NO_QUESTIONS' using errcode = 'P0001'; end if;
    return public.start_attempt(_exam);
  end if;
  return public.create_mock_test_full(_stage);
end;
$$;
revoke all on function public.create_mock_test(public.exam_stage) from public, anon;
grant execute on function public.create_mock_test(public.exam_stage) to authenticated;

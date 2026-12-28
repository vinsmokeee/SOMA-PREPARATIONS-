-- The first visit after a quiet time took about 8 seconds (founder, 28 Dec 2026; measured in the live request log:
-- my_training 8.0 s, practice_options 7.6 s, my_me_progress 3.5 s, and 2-50 ms a second later).
-- Cause: these functions read the whole question bank (103 MB with all texts) only to count and choose questions. When it
-- was not in the server's memory it came from the disk.
-- Fix: (1) small indexes that hold every short column, so the texts are never touched; (2) the steps that read whole rows
-- without need are rewritten (same results); (3) the small indexes and small tables are kept in memory by a 5-minute job.
-- Rule for new functions: never select a text column of public.questions for rows that are only counted or filtered.

create index if not exists questions_slim_idx on public.questions
  (stage, status, question_type, paper_id, specialisation_id, subject_group_id, category_id)
  include (id, subject_id, topic_id, origin, marks, difficulty, is_free_sample, passage_group, passage_position, created_at);
create index if not exists questions_id_slim_idx on public.questions (id)
  include (stage, status, question_type, paper_id, specialisation_id, subject_group_id, category_id, subject_id, topic_id,
           origin, marks, difficulty, is_free_sample, passage_group);
create index if not exists questions_passage_status_idx on public.questions (passage_group, status) where passage_group is not null;
create index if not exists questions_needs_answer_idx on public.questions (question_type, id) include (desks, status)
  where status not in ('published', 'archived', 'rejected') and (question_type = 'mcq' or coalesce(btrim(model_answer), '') = '');

-- Index-only reads need a tidy table: clean up after about 1% of the questions change, not 20%.
alter table public.questions set (autovacuum_vacuum_scale_factor = 0.01, autovacuum_analyze_scale_factor = 0.02,
                                  autovacuum_vacuum_insert_scale_factor = 0.01);

CREATE OR REPLACE FUNCTION public.pick_me_groups(_paper uuid, _type question_type, _n integer, _exclude text[] DEFAULT '{}'::text[], _topic text DEFAULT NULL::text, _marks numeric DEFAULT NULL::numeric)
 RETURNS SETOF text
 LANGUAGE sql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
  with candidates as (
    select coalesce(q.passage_group, q.id::text) as grp, q.id, q.marks,
           (select count(*) from public.question_appearances qa where qa.question_id = q.id) as asked
    from public.questions q
    where auth.uid() is not null and q.paper_id = _paper and q.status = 'published' and q.stage = 'ME'
      and q.question_type = _type
      and q.origin <> 'current_affairs'
      and (_topic is null or q.topic_id in (select t.id from public.topics t where t.slug = _topic))
      and (q.category_id is null or q.category_id = (select public.my_entry_category()))
      and (q.specialisation_id is null or q.specialisation_id = (select public.my_entry_specialisation()))
      and (q.subject_group_id is null or q.subject_group_id = (select public.my_entry_group()))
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
$function$;

CREATE OR REPLACE FUNCTION public.paper_mock_ready(_paper uuid)
 RETURNS boolean
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO ''
AS $function$
  select exists (select 1 from public.paper_sections_for_me(_paper))
     and not exists (
       select 1 from (
         select b.question_type, b.topic_slug, b.marks_each, sum(b.question_count) as need
         from public.paper_sections_for_me(_paper) b group by b.question_type, b.topic_slug, b.marks_each) n
       where n.need > (
         select count(*) from (
           select coalesce(q.passage_group, q.id::text) as grp, sum(q.marks) as gm
           from public.questions q
           where q.paper_id = _paper and q.status = 'published' and q.stage = 'ME' and q.question_type = n.question_type
             and q.origin <> 'current_affairs'
             and (n.topic_slug is null or q.topic_id in (select t.id from public.topics t where t.slug = n.topic_slug))
             and (q.category_id is null or q.category_id = (select public.my_entry_category()))
      and (q.specialisation_id is null or q.specialisation_id = (select public.my_entry_specialisation()))
      and (q.subject_group_id is null or q.subject_group_id = (select public.my_entry_group()))
      and public.entry_fits(q.stage, q.paper_id, q.category_id, q.specialisation_id, q.subject_group_id)
             and (q.passage_group is null or public.me_group_complete(q.passage_group))
           group by 1) x
         where n.marks_each is null or x.gm = n.marks_each));
$function$;

CREATE OR REPLACE FUNCTION public.start_paper_mock(_paper uuid)
 RETURNS uuid
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare
  _uid uuid := auth.uid(); _p public.exam_papers%rowtype; _exam uuid; _picked text[] := '{}'; _grps text[];
  _s record; _pos int := 0; _total numeric := 0; _q record; _n int := 0;
  _dur int; _read int; _max numeric; _open uuid;
begin
  if _uid is null then raise exception 'NOT_SIGNED_IN' using errcode = '42501'; end if;
  if not public.has_stage_access('ME') and not public.has_permission('exams.manage') then
    raise exception 'ACCESS_REQUIRED' using errcode = '42501';
  end if;
  select * into _p from public.exam_papers where id = _paper and stage = 'ME';
  if _p.id is null or not public.paper_fits_me(_p.id) then raise exception 'QUESTION_NOT_FOUND' using errcode = 'P0002'; end if;
  if not exists (select 1 from public.paper_sections_for_me(_paper)) then
    raise exception 'NO_PATTERN' using errcode = 'P0002';
  end if;
  -- One running mock per paper (founder, 23 Nov 2026): pressing "Start mock" again reopens the running one instead
  -- of building another - but only if it was built for the student's CURRENT subject. Expired ones are closed.
  for _open in
    select a.id from public.exam_attempts a join public.exams e on e.id = a.exam_id
    where a.user_id = _uid and a.status = 'in_progress' and e.owner_id = _uid and e.kind = 'mock' and e.paper_id = _paper
      and public.exam_fits_me(e.id)  -- never reopen a mock built for another subject (the student changed subject)
    order by a.started_at desc
  loop
    if not public.close_if_expired(_open) then return _open; end if;
  end loop;
  if (select count(*) from public.exams where owner_id = _uid and created_at > now() - interval '1 day') >= 40 then
    raise exception 'RATE_LIMIT' using errcode = 'P0001';
  end if;
  select coalesce(g.duration_minutes, _p.duration_minutes), coalesce(g.reading_minutes, _p.reading_minutes), coalesce(g.max_marks, _p.max_marks)
    into _dur, _read, _max
  from (select 1) x left join public.paper_group_settings g on g.paper_id = _paper and g.subject_group_id = public.my_subject_group();
  insert into public.exams (slug, title, description, stage, kind, paper_id, duration_minutes, total_marks, is_free, status, owner_id, untimed)
  values ('mock-' || replace(gen_random_uuid()::text, '-', ''), 'Paper ' || coalesce(_p.paper_number::text, '') || ' mock: ' || _p.title,
          'A mock paper built for you in the RCSC pattern.', 'ME', 'mock', _p.id,
          coalesce(_dur + coalesce(_read, 0), 600), _max, false, 'draft', _uid, _dur is null)
  returning id into _exam;
  for _s in select * from public.paper_sections_for_me(_paper) loop
    _grps := array(select public.pick_me_groups(_paper, _s.question_type, _s.question_count, _picked, _s.topic_slug, _s.marks_each));
    if coalesce(array_length(_grps, 1), 0) < _s.question_count then raise exception 'NOT_ENOUGH_QUESTIONS' using errcode = 'P0002'; end if;
    _n := 0;
    for _q in
      select q.id, q.marks, g.ord, g.grp
      from unnest(_grps) with ordinality as g(grp, ord)
      join public.questions q on coalesce(q.passage_group, q.id::text) = g.grp
      where q.paper_id = _paper
        and (_s.topic_slug is null or q.topic_id in (select t.id from public.topics t where t.slug = _s.topic_slug)) and q.status = 'published' and q.stage = 'ME'
        and (q.category_id is null or q.category_id = (select public.my_entry_category()))
      and (q.specialisation_id is null or q.specialisation_id = (select public.my_entry_specialisation()))
      and (q.subject_group_id is null or q.subject_group_id = (select public.my_entry_group()))
      and public.entry_fits(q.stage, q.paper_id, q.category_id, q.specialisation_id, q.subject_group_id)
      order by g.ord, q.passage_position nulls first, q.created_at
    loop
      _pos := _pos + 1;
      insert into public.exam_questions (exam_id, question_id, position, section, marks, is_optional, choice_group, choose_any, section_order)
      values (_exam, _q.id, _pos,
              _s.title || case when _s.answer_any is not null then ' (answer any ' || _s.answer_any || ' of the ' || _s.question_count || ' questions)' else '' end,
              _q.marks, _s.answer_any is not null, _q.grp, _s.answer_any, _s.sort_order);
    end loop;
    _picked := _picked || _grps;
    _total := _total + coalesce(_s.marks_each, 0) * coalesce(_s.answer_any, _s.question_count);
  end loop;
  update public.exams set total_marks = greatest(coalesce(_max, 0), coalesce(_total, 0)), status = 'published',
    reading_minutes = case when _dur is not null then _read end where id = _exam;
  return public.start_attempt(_exam);
end;
$function$;

CREATE OR REPLACE FUNCTION public.ensure_today_plan()
 RETURNS uuid
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare
  _uid uuid := auth.uid();
  _today date := public.bhutan_today();
  _cfg jsonb := public.training_config();
  _len int;
  _start date;
  _elapsed int;
  _day int;
  _cycle int;
  _phase text;
  _pathway text;
  _stage public.exam_stage;
  _plan uuid;
  _exam_date date;
  _pos int := 0;
  _used uuid[] := '{}';
  _ids uuid[];
  _focus uuid;
  _focus_name text;
  _weak_topic uuid;
  _weak_name text;
  _n int;
  _mock uuid;
  _q uuid;
  _frac numeric;
  _key text;
  _label text;
begin
  if _uid is null then raise exception 'NOT_SIGNED_IN' using errcode = '42501'; end if;
  -- The plan follows the student's current exam and subject: if either changed since today's plan was made and
  -- nothing in it was started yet, it is made again (founder, 23 Nov 2026: subject-wise questions only).
  select coalesce(pr.pathway, 'PE') || '|' || coalesce(pr.entry_category_id::text, '') || '|' || coalesce(pr.specialisation_id::text, '')
         || '|' || coalesce(coalesce(pr.subject_group_id, sp.subject_group_id)::text, ''),
         coalesce(sp.name, c.name)
    into _key, _label
  from public.profiles pr
  left join public.specialisations sp on sp.id = pr.specialisation_id
  left join public.exam_categories c on c.id = pr.entry_category_id
  where pr.id = _uid;
  select id into _plan from public.daily_plans where user_id = _uid and plan_date = _today;
  if _plan is not null then
    if (select entry_key from public.daily_plans where id = _plan) is not distinct from _key
       or exists (select 1 from public.daily_plan_items where plan_id = _plan and (attempt_id is not null or status <> 'pending')) then
      return _plan;
    end if;
    delete from public.daily_plans where id = _plan;  -- its items go with it; nothing was started
    _plan := null;
  end if;

  _len := greatest(7, least(coalesce((_cfg ->> 'cycle_days')::int, 30), 120));
  insert into public.training_enrolments (user_id, started_on) values (_uid, _today) on conflict (user_id) do nothing;
  select started_on into _start from public.training_enrolments where user_id = _uid;
  _elapsed := greatest(_today - _start, 0);
  _day := (_elapsed % _len) + 1;
  _cycle := (_elapsed / _len) + 1;
  _frac := _day::numeric / _len;

  select coalesce(pathway, 'PE') into _pathway from public.profiles where id = _uid;
  _pathway := coalesce(_pathway, 'PE');
  _stage := case when _pathway = 'ME' then 'ME' else 'PE' end;

  _exam_date := public.my_exam_date(_uid);
  _phase := case
    when _exam_date is not null and _exam_date >= _today and _exam_date - _today <= coalesce((_cfg ->> 'readiness_days')::int, 14) then 'readiness'
    when _frac <= 7.0 / 30 then 'foundation'
    when _frac <= 14.0 / 30 then 'development'
    when _frac <= 21.0 / 30 then 'improvement'
    else 'revision' end;

  -- Focus subject: least covered this cycle (coverage first), or weakest in the improvement phase.
  select s.subject_id, s.name into _focus, _focus_name
  from public.training_subject_stats(_stage, _today - (_day - 1)) s
  order by
    case when _phase = 'improvement' and s.answered >= 5 then s.accuracy end asc nulls last,
    s.answered_cycle asc, s.sort_order
  limit 1;
  if _phase in ('foundation', 'revision', 'readiness') then _focus := null; _focus_name := null; end if;

  begin
    insert into public.daily_plans (user_id, plan_date, cycle_no, cycle_day, cycle_days, phase, stage, focus, entry_key)
    values (_uid, _today, _cycle, _day, _len, _phase, _stage, _focus_name, _key)
    returning id into _plan;
  exception when unique_violation then
    select id into _plan from public.daily_plans where user_id = _uid and plan_date = _today;
    return _plan;
  end;

  -- 1. Revision of past mistakes that are due (spaced repetition)
  _n := coalesce((_cfg ->> 'revision_questions')::int, 5) * case when _phase in ('revision', 'readiness') then 2 else 1 end;
  select coalesce(array_agg(r.question_id), '{}') into _ids from (
    select rq.question_id from public.revision_queue rq
    where rq.user_id = _uid and rq.due_on <= _today and rq.question_id in (select public.practice_pool(_stage))
    order by rq.due_on, rq.box limit _n) r;
  if cardinality(_ids) > 0 then
    _pos := _pos + 1; _used := _used || _ids;
    insert into public.daily_plan_items (plan_id, position, kind, title, detail, minutes, question_ids)
    values (_plan, _pos, 'revision', 'Revise past mistakes', cardinality(_ids) || ' questions you got wrong before, due for revision today.',
            cardinality(_ids), _ids);
  end if;

  -- 2. Daily practice
  _n := coalesce((_cfg ->> 'practice_questions')::int, 15);
  _ids := public.training_pick(_stage, _focus, null, _n, _used, _phase = 'foundation');
  if cardinality(_ids) < least(_n, 5) and _focus is not null then
    _ids := _ids || public.training_pick(_stage, null, null, _n - cardinality(_ids), _used || _ids, false);
  end if;
  if cardinality(_ids) > 0 then
    _pos := _pos + 1; _used := _used || _ids;
    insert into public.daily_plan_items (plan_id, position, kind, title, detail, minutes, question_ids)
    values (_plan, _pos, 'practice',
            case when _stage = 'ME' and _label is not null then 'Quick practice: ' || _label
                 when _focus_name is not null then 'Daily practice: ' || _focus_name else 'Daily practice: mixed' end,
            case when _stage = 'ME' then 'Short questions from your own papers'
                   || case when _focus_name is not null then ', mostly ' || _focus_name else '' end || '.'
              else case _phase
              when 'foundation' then 'Baseline practice across all sections.'
              when 'development' then 'Building this section, which you have practised least this cycle.'
              when 'improvement' then 'Working on your weakest section.'
              else 'Mixed practice to keep everything fresh.' end end,
            cardinality(_ids), _ids);
  end if;

  -- 3. Weak topic (improvement phase, or whenever a topic is clearly weak)
  select q.topic_id, t.name into _weak_topic, _weak_name
  from public.my_latest_answers() la
  join public.questions q on q.id = la.question_id
  join public.topics t on t.id = q.topic_id
  where q.stage = _stage and q.question_type = 'mcq'
  group by q.topic_id, t.name
  having count(*) >= 3 and avg(case when la.is_correct then 1.0 else 0.0 end) < 0.6
  order by avg(case when la.is_correct then 1.0 else 0.0 end), count(*) desc
  limit 1;
  if _weak_topic is not null and (_phase = 'improvement' or _day % 3 = 0) then
    _ids := public.training_pick(_stage, null, _weak_topic, coalesce((_cfg ->> 'weak_questions')::int, 5), _used, false);
    if cardinality(_ids) > 0 then
      _pos := _pos + 1; _used := _used || _ids;
      insert into public.daily_plan_items (plan_id, position, kind, title, detail, minutes, question_ids)
      values (_plan, _pos, 'weak_topic', 'Strengthen: ' || _weak_name, 'Your accuracy in this topic is below 60%.', cardinality(_ids), _ids);
    end if;
  end if;

  -- 4. Current affairs: the Question of the Day (PE only; founder, 20 Nov 2026: ME students are busy with written papers)
  if _stage = 'PE' and exists (select 1 from public.ca_daily cd join public.questions q on q.id = cd.question_id
             where cd.day = _today and q.status = 'published') then
    _pos := _pos + 1;
    insert into public.daily_plan_items (plan_id, position, kind, title, detail, minutes)
    values (_plan, _pos, 'ca', 'Current affairs: Question of the Day', 'One question on today''s news. Read the story after you answer.', 2);
  end if;

  -- 5. Written answer (ME pathways): every day for ME-only, every third day otherwise
  if _pathway in ('ME', 'both') and (_pathway = 'ME' or _day % 3 = 0) then
    -- Only the small columns: reading every question's full text here made the first visit of the day take 8 seconds.
    select q.id into _q
    from public.questions q
    left join (
      select eq.question_id, count(*) as n
      from public.attempt_answers aa
      join public.exam_attempts a on a.id = aa.attempt_id
      join public.exam_questions eq on eq.id = aa.exam_question_id
      where a.user_id = _uid and coalesce(btrim(aa.text_answer), '') <> ''
      group by eq.question_id) t on t.question_id = q.id
    where q.status = 'published' and q.stage = 'ME' and q.question_type <> 'mcq'
      and (q.is_free_sample or (select public.has_stage_access('ME')))
      and (q.category_id is null or q.category_id = (select public.my_entry_category()))
      and (q.specialisation_id is null or q.specialisation_id = (select public.my_entry_specialisation()))
      and (q.subject_group_id is null or q.subject_group_id = (select public.my_entry_group()))
      and public.entry_fits(q.stage, q.paper_id, q.category_id, q.specialisation_id, q.subject_group_id)
    order by coalesce(t.n, 0), random() limit 1;
    if _q is not null then
      _pos := _pos + 1;
      insert into public.daily_plan_items (plan_id, position, kind, title, detail, minutes, question_ids)
      values (_plan, _pos, 'written', 'Written answer practice', 'Answer one Main Examination question, typed or handwritten, and get feedback.', 30, array[_q]);
    end if;
  end if;

  -- 6. Scheduled assessments
  if _day = _len then
    select e.id into _mock from public.exams e
    where e.status = 'published' and e.owner_id is null and e.kind = 'mock' and e.stage = _stage
      and (e.is_free or public.has_stage_access(e.stage))
      and public.entry_fits(e.stage, e.paper_id, e.category_id, e.specialisation_id, e.subject_group_id)
    order by random() limit 1;
    if _mock is not null then
      _pos := _pos + 1;
      insert into public.daily_plan_items (plan_id, position, kind, title, detail, minutes, linked_exam_id)
      select _plan, _pos, 'monthly_mock', 'Monthly mock: ' || e.title, 'A full timed examination to end the cycle.', e.duration_minutes, e.id
      from public.exams e where e.id = _mock;
    else
      _ids := public.training_pick(_stage, null, null, coalesce((_cfg ->> 'mock_questions')::int, 50), '{}', false);
      if cardinality(_ids) >= 10 then
        _pos := _pos + 1;
        insert into public.daily_plan_items (plan_id, position, kind, title, detail, minutes, question_ids)
        values (_plan, _pos, 'monthly_mock', 'Monthly mock test', cardinality(_ids) || ' mixed questions under timed conditions.',
                coalesce((_cfg ->> 'mock_minutes')::int, 75), _ids);
      end if;
    end if;
  elsif _day > 1 and _day % 14 = 1 then
    -- Fortnightly revision test: questions answered before, mistakes first
    select coalesce(array_agg(x.question_id), '{}') into _ids from (
      select la.question_id from public.my_latest_answers() la
      where la.question_id in (select public.practice_pool(_stage))
      order by la.is_correct nulls first, random()
      limit coalesce((_cfg ->> 'fortnight_test_questions')::int, 30)) x;
    if cardinality(_ids) >= 10 then
      _pos := _pos + 1;
      insert into public.daily_plan_items (plan_id, position, kind, title, detail, minutes, question_ids)
      values (_plan, _pos, 'fortnight_test', 'Fortnightly revision test', 'Questions from the last two weeks, mistakes first.',
              coalesce((_cfg ->> 'fortnight_test_minutes')::int, 35), _ids);
    end if;
  elsif _day % 7 = 0 then
    _ids := public.training_pick(_stage, null, null, coalesce((_cfg ->> 'weekly_test_questions')::int, 25), '{}', false);
    if cardinality(_ids) >= 5 then
      _pos := _pos + 1;
      insert into public.daily_plan_items (plan_id, position, kind, title, detail, minutes, question_ids)
      values (_plan, _pos, 'weekly_test', case when _stage = 'ME' and _label is not null then 'Weekly test: ' || _label else 'Weekly test' end,
              cardinality(_ids) || case when _stage = 'ME' then ' questions from your own papers, timed.' else ' mixed questions across all sections, timed.' end,
              coalesce((_cfg ->> 'weekly_test_minutes')::int, 30), _ids);
    end if;
  end if;

  return _plan;
end;
$function$;

CREATE OR REPLACE FUNCTION public.written_practice_questions()
 RETURNS TABLE(id uuid, stem text, question_type question_type, marks numeric, word_limit integer, subject_id uuid, subject text, topic text, paper_id uuid, paper text, category text, exam_year integer, is_free_sample boolean, has_access boolean, attempts integer, last_score numeric, last_max numeric)
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO ''
AS $function$
  with ids as materialized (  -- which questions fit, from the small index only; their texts are read afterwards
    select f.id from public.questions f
    where auth.uid() is not null and f.status = 'published' and f.stage = 'ME' and f.question_type <> 'mcq'
      and (f.category_id is null or f.category_id = (select public.my_entry_category()))
      and (f.specialisation_id is null or f.specialisation_id = (select public.my_entry_specialisation()))
      and (f.subject_group_id is null or f.subject_group_id = (select public.my_entry_group()))
      and public.entry_fits(f.stage, f.paper_id, f.category_id, f.specialisation_id, f.subject_group_id)
  )
  select q.id, q.stem, q.question_type, q.marks, q.word_limit, q.subject_id, s.name, t.name, q.paper_id, p.title, cat.name,
         hp.exam_year, q.is_free_sample,
         (q.is_free_sample or (select public.has_stage_access('ME'))),
         (select count(*)::int from public.attempt_answers aa join public.exam_attempts a on a.id = aa.attempt_id
            join public.exam_questions eq on eq.id = aa.exam_question_id
            where a.user_id = auth.uid() and eq.question_id = q.id and coalesce(btrim(aa.text_answer), '') <> ''),
         ev.score, ev.max_score
  from ids join public.questions q on q.id = ids.id
  left join public.subjects s on s.id = q.subject_id
  left join public.topics t on t.id = q.topic_id
  left join public.exam_papers p on p.id = q.paper_id
  left join public.exam_categories cat on cat.id = q.category_id
  left join public.historical_papers hp on hp.id = q.historical_paper_id
  left join lateral (
    select ev.score, ev.max_score from public.evaluations ev
    join public.attempt_answers aa on aa.id = ev.answer_id
    join public.exam_attempts a on a.id = aa.attempt_id
    join public.exam_questions eq on eq.id = aa.exam_question_id
    where a.user_id = auth.uid() and eq.question_id = q.id and ev.status = 'completed'
    order by ev.completed_at desc limit 1) ev on true
  order by p.sort_order nulls last, s.sort_order nulls last, q.created_at;
$function$;

CREATE OR REPLACE FUNCTION public.admin_editor_progress()
 RETURNS jsonb
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO ''
AS $function$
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
          and (q.question_type = 'mcq' or coalesce(btrim(q.model_answer), '') = '')  -- served by questions_needs_answer_idx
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
$function$;

CREATE OR REPLACE FUNCTION public.refresh_publish_first()
 RETURNS integer
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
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
           count(distinct coalesce(q.passage_group, q.id::text))::int have
    from public.questions q
    where q.stage = 'ME' and q.status = 'published' and q.paper_id is not null
      and (q.passage_group is null or public.me_group_complete(q.passage_group))
    group by 1, 2, 3, 4
  ), waiting as (
    select q.paper_id, q.specialisation_id spec, q.subject_group_id grp, q.question_type,
           coalesce(q.passage_group, q.id::text) gk,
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
  join public.questions q on q.paper_id = r.paper_id and coalesce(q.passage_group, q.id::text) = r.gk
                         and q.status in ('awaiting_review', 'draft', 'ai_generated', 'verified')
                         and q.specialisation_id is not distinct from r.spec and q.subject_group_id is not distinct from r.grp
                         and q.question_type = r.question_type
  where r.rn <= r.missing
  on conflict do nothing;
  get diagnostics _n = row_count;
  return _n;
end;
$function$;

-- Keeps the small, always-needed parts of the database in memory. Big tables (question texts, logs, news) are left out.
do $$ begin
  if exists (select 1 from pg_available_extensions where name = 'pg_prewarm') then
    create extension if not exists pg_prewarm with schema extensions;
  end if;
end $$;

create or replace function public.keep_warm() returns bigint
language plpgsql security definer set search_path = '' as $$
declare _r record; _n bigint := 0;
begin
  if not exists (select 1 from pg_catalog.pg_extension where extname = 'pg_prewarm') then return 0; end if;
  for _r in
    select c.oid from pg_catalog.pg_class c
    join pg_catalog.pg_namespace n on n.oid = c.relnamespace
    left join pg_catalog.pg_index i on i.indexrelid = c.oid
    left join pg_catalog.pg_class t on t.oid = i.indrelid
    where n.nspname = 'public' and c.relkind in ('r', 'i')
      and coalesce(t.relname, c.relname) not in ('audit_logs', 'content_reviews', 'ca_articles', 'login_events')
      and c.relname not in ('questions', 'questions_content_hash_uniq', 'questions_search_idx', 'questions_stem_trgm_idx')
      and c.relpages between 1 and 2560   -- 20 MB
    order by c.relpages
  loop
    _n := _n + extensions.pg_prewarm(_r.oid::regclass);
    exit when _n > 12800;                 -- never more than 100 MB
  end loop;
  return _n;
end;
$$;
revoke all on function public.keep_warm() from public, anon, authenticated;

do $$ begin
  if exists (select 1 from pg_extension where extname = 'pg_cron') then
    perform cron.schedule('soma-keep-warm', '*/5 * * * *', 'select public.keep_warm()');
  end if;
end $$;

-- Mocks pick by marks (founder, 13 Dec 2026: marking and format as per the subject's latest RCSC paper).
-- A layout row says how many questions of which type AND worth how many marks (marks_each). The picker now prefers question
-- groups whose total marks equal marks_each, then falls back to any group of that type, so a mock still builds when one mark
-- value is scarce, but uses the right mark value whenever the pool has it.
drop function if exists public.pick_me_groups(uuid, public.question_type, integer, text[], text);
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
  order by (_marks is not null and gmarks is distinct from _marks), mine, (others + random()) / asked
  limit greatest(_n, 0);
$$;
revoke all on function public.pick_me_groups(uuid, public.question_type, integer, text[], text, numeric) from public, anon;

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
      join public.questions q on public.me_group_key(q) = g.grp
      where q.paper_id = _paper
        and (_s.topic_slug is null or q.topic_id in (select t.id from public.topics t where t.slug = _s.topic_slug)) and q.status = 'published' and q.stage = 'ME'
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
$function$
;

-- Traditional Medicine Paper II, Section Kha as printed on the 2025 paper: 3 questions of 4 marks and 6 of 3 marks (= 30).
-- The layout had 9 x 3 = 27, so the paper added to 97.
do $$
declare _r public.paper_blueprint_sections%rowtype;
begin
  select * into _r from public.paper_blueprint_sections
  where id = '4c661429-7e1b-47af-8e2e-771ff33357c9' and question_count = 9 and marks_each = 3;
  if found then
    update public.paper_blueprint_sections set title = 'Section Kha: Written questions, 3 marks each (སྡེ་ཚན་ཁ)', question_count = 6 where id = _r.id;
    insert into public.paper_blueprint_sections (paper_id, specialisation_id, subject_group_id, sort_order, title, question_type, question_count, marks_each, answer_any, topic_slug, source)
    values (_r.paper_id, _r.specialisation_id, _r.subject_group_id, 4, 'Section Kha: Written questions, 4 marks each (སྡེ་ཚན་ཁ)', 'descriptive', 3, 4, null, null, _r.source);
  end if;
end $$;

-- Faster mock tests and ME progress (founder, 21 Dec 2026: "it has become slow").
-- Measured live: starting a Paper III mock took 1.8 s and the ME progress summary 0.6-0.8 s, because the "does this question
-- belong to this student's subject" check (entry_fits) ran for every one of the 22,000 published questions of the paper
-- (about 450 fit the student). Each function below now first drops, with plain comparisons, the questions whose category,
-- subject or group differ from the student's (exactly what entry_fits tests first), then runs the original check on the rest.
-- Same results by construction (entry_fits still decides; the new lines can only remove questions entry_fits would reject).
-- Undo: re-create the five functions from migration history (their previous bodies) and drop the three my_entry_* helpers.
create or replace function public.my_entry_category() returns uuid language sql stable security definer set search_path = ''
  as $$ select entry_category_id from public.profiles where id = auth.uid() $$;
create or replace function public.my_entry_specialisation() returns uuid language sql stable security definer set search_path = ''
  as $$ select specialisation_id from public.profiles where id = auth.uid() $$;
create or replace function public.my_entry_group() returns uuid language sql stable security definer set search_path = ''
  as $$ select coalesce(p.subject_group_id, sp.subject_group_id) from public.profiles p
        left join public.specialisations sp on sp.id = p.specialisation_id where p.id = auth.uid() $$;
revoke execute on function public.my_entry_category(), public.my_entry_specialisation(), public.my_entry_group() from public, anon;
grant execute on function public.my_entry_category(), public.my_entry_specialisation(), public.my_entry_group() to authenticated;

-- pick_me_groups: 1 use(s) of the check now pre-filtered
CREATE OR REPLACE FUNCTION public.pick_me_groups(_paper uuid, _type question_type, _n integer, _exclude text[] DEFAULT '{}'::text[], _topic text DEFAULT NULL::text, _marks numeric DEFAULT NULL::numeric)
 RETURNS SETOF text
 LANGUAGE sql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
  with candidates as (
    select public.me_group_key(q) as grp, q.id, q.marks,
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

-- start_paper_mock: 1 use(s) of the check now pre-filtered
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

-- my_me_progress_fresh: 2 use(s) of the check now pre-filtered
CREATE OR REPLACE FUNCTION public.my_me_progress_fresh(_paper uuid DEFAULT NULL::uuid)
 RETURNS jsonb
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO ''
AS $function$
  with me as (
    select entry_category_id as cat from public.profiles where id = auth.uid()
  ), papers as (
    select p.id, p.paper_number, p.title, p.weightage_percent,
           coalesce(g.duration_minutes, p.duration_minutes) as duration_minutes, coalesce(g.max_marks, p.max_marks) as max_marks,
           coalesce(g.reading_minutes, p.reading_minutes) as reading_minutes
    from public.exam_papers p
    left join public.paper_group_settings g on g.paper_id = p.id and g.subject_group_id = public.my_subject_group()
    join public.exam_paper_categories pc on pc.paper_id = p.id
    join me on me.cat = pc.category_id
    where p.stage = 'ME' and (_paper is null or p.id = _paper)
  ), marked as (  -- the latest completed evaluation of each of the caller's ME answers
    select distinct on (aa.id) q.paper_id, q.question_type, t.name as topic, a.id as attempt_id,
           ev.score, ev.max_score, ev.score / ev.max_score * 100 as pct, ev.completed_at
    from public.attempt_answers aa
    join public.exam_attempts a on a.id = aa.attempt_id and a.user_id = auth.uid()
    join public.exam_questions eq on eq.id = aa.exam_question_id
    join public.questions q on q.id = eq.question_id and q.stage = 'ME' and (_paper is null or q.paper_id = _paper)
      and (q.category_id is null or q.category_id = (select public.my_entry_category()))
      and (q.specialisation_id is null or q.specialisation_id = (select public.my_entry_specialisation()))
      and (q.subject_group_id is null or q.subject_group_id = (select public.my_entry_group()))
      and public.entry_fits(q.stage, q.paper_id, q.category_id, q.specialisation_id, q.subject_group_id)  -- current subject only
    left join public.topics t on t.id = q.topic_id
    join public.evaluations ev on ev.answer_id = aa.id and ev.status = 'completed' and ev.max_score > 0 and ev.score is not null
      and coalesce(ev.scored, true)  -- feedback-only evaluations have no mark
    order by aa.id, ev.completed_at desc
  )
  select coalesce(jsonb_agg(jsonb_build_object(
    'id', p.id, 'number', p.paper_number, 'title', p.title, 'weight', p.weightage_percent,
    'duration_minutes', p.duration_minutes, 'max_marks', p.max_marks, 'reading_minutes', p.reading_minutes,
    'marked', (select count(*) from marked m where m.paper_id = p.id),
    'recent', (select round(avg(r.pct)) from (select m.pct from marked m where m.paper_id = p.id order by m.completed_at desc limit 10) r),
    'types', (select coalesce(jsonb_agg(jsonb_build_object('type', x.question_type, 'count', x.n) order by x.question_type), '[]'::jsonb) from (
        select q.question_type, count(*) as n from public.questions q
        where q.paper_id = p.id and q.status = 'published' and q.stage = 'ME' and q.question_type <> 'mcq'
          and q.origin is distinct from 'current_affairs'
          and (q.category_id is null or q.category_id = (select public.my_entry_category()))
      and (q.specialisation_id is null or q.specialisation_id = (select public.my_entry_specialisation()))
      and (q.subject_group_id is null or q.subject_group_id = (select public.my_entry_group()))
      and public.entry_fits(q.stage, q.paper_id, q.category_id, q.specialisation_id, q.subject_group_id)
        group by q.question_type) x),
    'by_type', (select coalesce(jsonb_agg(jsonb_build_object('label', y.question_type, 'pct', y.pct, 'n', y.n)), '[]'::jsonb) from (
        select m.question_type, round(avg(m.pct)) as pct, count(*) as n from marked m where m.paper_id = p.id group by m.question_type) y),
    'by_topic', (select coalesce(jsonb_agg(jsonb_build_object('label', z.topic, 'pct', z.pct, 'n', z.n)), '[]'::jsonb) from (
        select m.topic, round(avg(m.pct)) as pct, count(*) as n from marked m where m.paper_id = p.id and m.topic is not null group by m.topic) z),
    'mocks', (select coalesce(jsonb_agg(jsonb_build_object('at', k.submitted_at, 'pct', k.pct) order by k.submitted_at), '[]'::jsonb) from (
        -- written marks (latest evaluations) plus the automatically marked multiple-choice questions
        select a.submitted_at,
               round((coalesce(sum(m.score), 0) + coalesce(max(a.score), 0))
                     / nullif(coalesce(nullif(max(e.total_marks), 0), max(a.max_score)), 0) * 100) as pct
        from public.exam_attempts a
        join public.exams e on e.id = a.exam_id and e.kind = 'mock' and e.stage = 'ME' and e.paper_id = p.id
        left join marked m on m.attempt_id = a.id
        where a.user_id = auth.uid() and a.status in ('submitted', 'auto_submitted')
          and public.exam_fits_me(e.id)  -- mocks of the current subject only
        group by a.id, a.submitted_at
        having count(m.attempt_id) > 0 or coalesce(max(a.score), 0) > 0) k),
    'mock_ready', public.paper_mock_ready(p.id),
    'pattern', (select coalesce(jsonb_agg(jsonb_build_object('title', b.title, 'type', b.question_type, 'count', b.question_count,
        'marks_each', b.marks_each, 'answer_any', b.answer_any) order by b.sort_order, b.created_at), '[]'::jsonb)
        from public.paper_sections_for_me(p.id) b)
  ) order by p.paper_number), '[]'::jsonb)
  from papers p
  where auth.uid() is not null;
$function$;

-- paper_mock_ready: 1 use(s) of the check now pre-filtered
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
           select public.me_group_key(q) as grp, sum(q.marks) as gm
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

-- pick_me_questions: 1 use(s) of the check now pre-filtered
CREATE OR REPLACE FUNCTION public.pick_me_questions(_paper uuid, _type question_type, _n integer, _exclude uuid[] DEFAULT '{}'::uuid[])
 RETURNS SETOF uuid
 LANGUAGE sql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
  select q.id
  from public.questions q
  left join lateral (
    select count(distinct a.user_id) filter (where a.user_id <> auth.uid()) as others,
           bool_or(a.user_id = auth.uid()) as mine
    from public.exam_questions eq join public.exam_attempts a on a.exam_id = eq.exam_id
    where eq.question_id = q.id) u on true
  where auth.uid() is not null and q.paper_id = _paper and q.status = 'published' and q.stage = 'ME' and q.question_type <> 'mcq'
    and (_type is null or q.question_type = _type)
    and not (q.id = any (coalesce(_exclude, '{}')))
    and q.origin is distinct from 'current_affairs'
    and (q.category_id is null or q.category_id = (select public.my_entry_category()))
      and (q.specialisation_id is null or q.specialisation_id = (select public.my_entry_specialisation()))
      and (q.subject_group_id is null or q.subject_group_id = (select public.my_entry_group()))
      and public.entry_fits(q.stage, q.paper_id, q.category_id, q.specialisation_id, q.subject_group_id)
  order by coalesce(u.mine, false), coalesce(u.others, 0), random()
  limit greatest(_n, 0);
$function$;

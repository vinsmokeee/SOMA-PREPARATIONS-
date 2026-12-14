-- Marks warning on the question page (founder, 14 Dec 2026: "If any editor or I mistakenly put more marks or marks goes out
-- of line, give a notification to change it again on that same page"). Mocks take only questions whose marks (a case or
-- passage: all its parts together) equal a layout row of the subject's latest RCSC paper. This tells the editor page whether
-- a question fits, and which marks the paper uses for that kind of question. Read-only; staff who edit questions and the subject's own editors only.
create or replace function public.question_mark_check(_id uuid)
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  _q public.questions%rowtype; _allowed numeric[]; _unit boolean; _total numeric; _parts int; _paper text; _unitname text;
begin
  select * into _q from public.questions where id = _id;
  -- Staff who edit questions, and subject editors for questions on their own desks.
  if not (public.has_permission('questions.create') or public.has_permission('questions.review')
          or coalesce(_q.desks && public.my_desks(), false)) then
    return null;
  end if;
  if _q.id is null or _q.stage <> 'ME' or _q.paper_id is null or _q.origin = 'current_affairs' then return null; end if;
  -- Papers with one layout per subject (Technical II groups, Technical III subjects, B.Ed groups) use the question's own
  -- subject's rows; other papers use the shared layout.
  _unit := exists (select 1 from public.paper_blueprint_sections b where b.paper_id = _q.paper_id
                   and (b.specialisation_id is not null or b.subject_group_id is not null));
  if not exists (select 1 from public.paper_blueprint_sections b where b.paper_id = _q.paper_id
                 and (not _unit or b.specialisation_id = _q.specialisation_id or b.subject_group_id = _q.subject_group_id)) then
    return null;  -- no layout known for this subject: nothing to compare with
  end if;
  select coalesce(array_agg(distinct b.marks_each order by b.marks_each), '{}') into _allowed
  from public.paper_blueprint_sections b
  where b.paper_id = _q.paper_id and b.question_type = _q.question_type and b.marks_each is not null
    and (case when _unit then b.specialisation_id = _q.specialisation_id or b.subject_group_id = _q.subject_group_id
              else b.specialisation_id is null and b.subject_group_id is null end);
  if _q.passage_group is null then
    _total := _q.marks; _parts := 1;
  else
    select sum(x.marks), count(*) into _total, _parts from public.questions x
    where x.passage_group = _q.passage_group and x.question_type = _q.question_type and x.status not in ('rejected', 'archived');
  end if;
  -- A short name like the editor pages use: "Technical Paper III".
  select case split_part(p.code, '-', 2) when 'general' then 'General' when 'technical' then 'Technical'
              when 'dzongkha' then 'Dzongkha category' when 'bed' then 'B.Ed' else p.title end
         || coalesce(' Paper ' || (array['I', 'II', 'III', 'IV'])[p.paper_number], '')
    into _paper from public.exam_papers p where p.id = _q.paper_id;
  select coalesce((select s.name from public.specialisations s where s.id = _q.specialisation_id),
                  (select g.name from public.subject_groups g where g.id = _q.subject_group_id)) into _unitname;
  return jsonb_build_object('ok', _total = any (_allowed), 'marks', _q.marks, 'total', _total, 'parts', _parts,
    'in_group', _q.passage_group is not null, 'allowed', to_jsonb(_allowed), 'type', _q.question_type,
    'paper', _paper, 'unit', _unitname);
end;
$$;
revoke all on function public.question_mark_check(uuid) from public, anon;
grant execute on function public.question_mark_check(uuid) to authenticated;

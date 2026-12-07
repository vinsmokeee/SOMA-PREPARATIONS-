-- Language desks (founder, 7 Dec 2026): "Be it any subject. A General Paper written in English is seen by the English
-- editor; written in Dzongkha, by the Dzongkha editor." Until now 25,903 questions waiting for review (Technical Papers II
-- and III, B.Ed Paper III, General Paper III) were on no desk, so no editor could see them.
-- Rule now: a question written in Dzongkha script (or of a Dzongkha / Buddhist Studies subject) is on the Dzongkha desk;
-- any other question is on the English desk, whatever its subject. Traditional Medicine stays with the Drungtsho desk only,
-- and Microbiology / Biotechnology / PE keep their own desk IN ADDITION. Editors are still not staff: they see and review
-- only their desk; publishing stays with the founder.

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
  if _stage = 'PE' then
    _out := _out || 'pe'::text;
  end if;
  return _out;
end;
$$;

update public.editor_desks set description = 'Every question written in English, whatever the subject (PE and ME).' where code = 'english';
update public.editor_desks set description = 'Every question written in Dzongkha, whatever the subject (PE and ME), except Traditional Medicine.' where code = 'dzongkha';

-- Backfill: only the questions whose desks change. Metadata only (no updated_at, audit, workflow or cache bump), so
-- students' summaries do not rebuild and no question content changes.
alter table public.questions disable trigger questions_updated_at;
alter table public.questions disable trigger audit_questions;
alter table public.questions disable trigger questions_workflow;
alter table public.questions disable trigger questions_bump_content_ver;
update public.questions q
set desks = d.new_desks
from (
  select id, public.question_desks(stage, subject_id, specialisation_id, subject_group_id, stem, model_answer, explanation) new_desks, desks
  from public.questions
) d
where d.id = q.id and d.new_desks is distinct from q.desks;
alter table public.questions enable trigger questions_updated_at;
alter table public.questions enable trigger audit_questions;
alter table public.questions enable trigger questions_workflow;
alter table public.questions enable trigger questions_bump_content_ver;

-- Biotechnology editor desk (founder, 1 Dec 2026): Biotechnology Technical Paper III questions.
insert into public.editor_desks (code, name, description, sort_order) values
  ('biotechnology', 'Biotechnology', 'Biotechnology Technical Paper III questions.', 5)
on conflict (code) do update set name = excluded.name, description = excluded.description, sort_order = excluded.sort_order;
update public.editor_desks set sort_order = 6 where code = 'pe';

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
  if _spec_code = 'biotechnology' then
    _out := _out || 'biotechnology'::text;
  end if;
  if _stage = 'PE' then
    _out := _out || 'pe'::text;
  end if;
  return _out;
end;
$$;

-- Backfill the Biotechnology questions only (metadata: no updated_at, audit or cache bump).
alter table public.questions disable trigger questions_updated_at;
alter table public.questions disable trigger audit_questions;
alter table public.questions disable trigger questions_workflow;
alter table public.questions disable trigger questions_bump_content_ver;
update public.questions q
set desks = public.question_desks(q.stage, q.subject_id, q.specialisation_id, q.subject_group_id, q.stem, q.model_answer, q.explanation)
where q.specialisation_id = (select id from public.specialisations where code = 'biotechnology');
alter table public.questions enable trigger questions_updated_at;
alter table public.questions enable trigger audit_questions;
alter table public.questions enable trigger questions_workflow;
alter table public.questions enable trigger questions_bump_content_ver;

-- ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'urban-planning', 'Urban Planning' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'urban-planning') is null then raise exception 'unknown specialisation urban-planning'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A comprehensive long-range plan intended to guide the growth and development of a city is a', null, 'A master plan is the comprehensive, long-range plan that guides the physical growth and development of a city.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Five Year Plan', false, 1), ('B', 'Detailed Development Plan', false, 2), ('C', 'Master Plan', true, 3), ('D', 'Structure Plan', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ekistics is', null, 'Ekistics is the science of human settlements.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the study of human behaviour.', false, 1), ('B', 'the science of human settlements.', true, 2), ('C', 'the study of human relationships.', false, 3), ('D', 'the science of sound.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Thimphu Structure Plan 2002-2027 was prepared by', null, 'The Thimphu Structure Plan was prepared by Christopher Charles Benninger, based on his principles of Intelligent Urbanism.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Christopher Charles Benninger', true, 1), ('B', 'Antoni Rovira i Trias', false, 2), ('C', 'Jaime Lerner', false, 3), ('D', 'Paul Rosenan', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The term ''Ekistics'' was coined by', null, 'The Greek planner Constantinos Doxiadis coined the term Ekistics.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Le Corbusier', false, 1), ('B', 'Lucio Costa', false, 2), ('C', 'Lewis Mumford', false, 3), ('D', 'Constantinos Doxiadis', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Science of Human Settlements was brought out by', null, 'Doxiadis set out Ekistics as the science of human settlements (book ''Ekistics: An Introduction to the Science of Human Settlements'', 1968).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Doxiadis', true, 1), ('B', 'Le Corbusier', false, 2), ('C', 'Patrick Geddes', false, 3), ('D', 'Thomas Paulose', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '_________ suggested six stages of town development, from Eopolis to Necropolis, classifying towns in social rather than physical terms.', null, 'Lewis Mumford (''The Culture of Cities'', 1938) described six stages: Eopolis, Polis, Metropolis, Megalopolis, Tyrannopolis and Necropolis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Mumford set out the six stages in ''The Culture of Cities'' (1938), building on Patrick Geddes''s ideas: an urban planner should confirm the key."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Christopher Alexander', false, 1), ('B', 'Patrick Geddes', false, 2), ('C', 'Lewis Mumford', true, 3), ('D', 'Griffith Taylor', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ''Finger Plan'' was adopted for the extension of the city of', null, 'Copenhagen''s 1947 Finger Plan directs growth along rail ''fingers'' with green wedges between them.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'New Delhi', false, 1), ('B', 'Brasilia', false, 2), ('C', 'Copenhagen', true, 3), ('D', 'Moscow', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following books did Ebenezer Howard publish in 1898?', null, 'In 1898 Howard published ''To-morrow: A Peaceful Path to Real Reform''; it was reissued in 1902 as ''Garden Cities of To-morrow''.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Garden Cities of To-morrow', false, 1), ('B', 'Garden Suburb of London', false, 2), ('C', 'Model Garden Cities of To-morrow', false, 3), ('D', 'To-morrow: A Peaceful Path to Real Reform', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to Clarence Perry, the area of a neighbourhood will be around', null, 'Perry''s neighbourhood unit covers about 160 acres (a quarter-mile walking radius).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '860 acres', false, 1), ('B', '360 acres', false, 2), ('C', '660 acres', false, 3), ('D', '160 acres', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mohenjo-daro represents the', null, 'Mohenjo-daro was a major city of the Indus Valley (Harappan) Civilisation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tigris/ Euphrates River Valley Civilisation', false, 1), ('B', 'Indus Valley Civilisation', true, 2), ('C', 'Nile Valley Civilisation', false, 3), ('D', 'Yellow River Valley Civilisation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The normal plan period of a city''s Master Plan is', null, 'A master plan normally looks about 20 years ahead (reviewed at intervals).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '50 years', false, 1), ('B', '5-10 years', false, 2), ('C', '20 years', true, 3), ('D', '100 years', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The size of a neighbourhood revolves around the', null, 'Perry sized the neighbourhood unit by the population needed to support one elementary school.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'number of adjacent industries.', false, 1), ('B', 'population required to support an elementary school.', true, 2), ('C', 'available agricultural land area.', false, 3), ('D', 'availability of open spaces.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Chauncy Harris and Edward Ullman created an urban land use model in 1945 known as the', null, 'Harris and Ullman proposed the Multiple Nuclei Model in 1945.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Multiple Nuclei Model', true, 1), ('B', 'Linear Model', false, 2), ('C', 'Sector Model', false, 3), ('D', 'Classical Model', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A German geographer conceptualised which one of the following theories in 1933?', null, 'Walter Christaller published Central Place Theory in 1933.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Neighbourhood Theory', false, 1), ('B', 'Multiple Nuclei Theory', false, 2), ('C', 'Central Place Theory', true, 3), ('D', 'Sector Theory', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '''Urbanism is a special concept which inherits within itself all the characters connected with urbanisation and the urban way of life.'' This concept was given by', null, 'Louis Wirth, ''Urbanism as a Way of Life'' (1938).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Louis Wirth', true, 1), ('B', 'Lewis Mumford', false, 2), ('C', 'Max Weber', false, 3), ('D', 'Manuel Castells', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The phrase used to characterise development that meets the needs of the present generation without compromising the needs of future generations is', null, 'This is the Brundtland Report (1987) definition of sustainable development.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Agricultural Surplus', false, 1), ('B', 'Advocacy Planning', false, 2), ('C', 'Sustainable Development', true, 3), ('D', 'Sustainable Land Use Planning', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 20th-century problem arising from rapid urbanisation of the areas surrounding a city, which eats up the remaining adjacent rural open spaces, is', null, 'Urban sprawl is the low-density outward spread of a city that consumes surrounding rural and open land.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Greenbelt', false, 1), ('B', 'Sustainable Land Use Planning', false, 2), ('C', 'Advocacy Planning', false, 3), ('D', 'Urban Sprawl', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The survey used to determine the amount of by-passable traffic is the', null, 'An origin-destination survey shows where trips start and end, so through (by-passable) traffic can be estimated.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Frequency Patrol Survey', false, 1), ('B', 'Origin-Destination Survey', true, 2), ('C', 'Volume Count Survey', false, 3), ('D', 'Moving-Observer Survey', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The use of different map symbols to represent spatial features is called', null, 'Symbolisation is the choice and use of map symbols to represent spatial features (a part of cartography).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Symbolisation', true, 1), ('B', 'Photogrammetry', false, 2), ('C', 'Spectroscopy', false, 3), ('D', 'Cartography', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The person assigned by the performing organisation to achieve the project objectives is called the', null, 'The project manager is the person assigned by the performing organisation to lead the team that achieves the project objectives.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Functional Manager', false, 1), ('B', 'Project Manager', true, 2), ('C', 'Programme Manager', false, 3), ('D', 'Operations Manager', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Kingdom of Bhutan''s Compensation Rate for Land, Structures, Cash Crops and Fruits - 2017 was prepared by the', null, 'The Land Compensation Rates 2017 were issued by the Property Assessment and Valuation Agency (PAVA), Ministry of Finance.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Property Assessment and Valuation Agency', true, 1), ('B', 'National Land Commission Secretariat', false, 2), ('C', 'Ministry of Works and Human Settlement', false, 3), ('D', 'Ministry of Economic Affairs', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Most of the Local Area Plans in Bhutan are prepared using the _______ technique rather than other planning tools.', null, 'Land pooling is the main land mobilisation tool used for Local Area Plans in Bhutan.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Land Acquisition', false, 1), ('B', 'Land Pooling', true, 2), ('C', 'Cash Payment in lieu of Land Contribution', false, 3), ('D', 'Guided Land Development', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The satellite navigation system developed by Russia as an alternative to GPS is', null, 'GLONASS is Russia''s global navigation satellite system.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'GLONASS', true, 1), ('B', 'Galileo', false, 2), ('C', 'Leica', false, 3), ('D', 'GAGAN', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on zoning and development control.

a) What is zoning and why is it important? Explain with examples. (2 marks)', 'a) Zoning is the legal division of a town or planning area into zones (in Bhutan often called precincts), each with its own rules on the uses allowed and on the intensity of development - density, floor area ratio, ground coverage, height and setbacks. It is important because it keeps incompatible uses apart (e.g. a polluting workshop or industrial estate away from houses and schools), protects health, safety and the environment (no building on flood plains or steep, unstable slopes; river buffers), protects heritage and character (e.g. a heritage precinct around a dzong), and allows roads, water and sewerage to be planned for the expected density. Examples: an industrial zone at the edge of town; an urban core precinct with higher density and mixed uses; an environmental/ green precinct along a river where building is not allowed.', null, '[{"point": "Zoning: legal division of a town into zones/ precincts with rules on permitted uses, density, height, coverage, setbacks; important to separate incompatible uses, protect health/ safety/ environment, guide infrastructure and orderly growth; example (e.g. industrial zone away from housing, heritage/ green precinct, core/ urban village precincts)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2018-s1', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on zoning and development control.

b) How is zoning different from land use? (1 mark)', 'b) Land use is what the land is actually used for (or planned to be used for) - housing, commerce, agriculture, forest. Zoning is the legal tool that says which uses, and how much building, are permitted in each area. A land use map describes; zoning regulates.', null, '[{"point": "Land use is the actual (or planned) activity on land; zoning is the legal instrument/ regulation that controls which uses and what intensity are allowed", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2018-s1', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on zoning and development control.

c) What is a Development Control Regulation (DCR) and why is it required? (1 mark)', 'c) A Development Control Regulation is the set of legally binding rules that comes with a structure plan or local area plan and controls development on each plot: permitted uses, minimum plot size, FAR, coverage, number of floors/ height, setbacks, parking, architectural and environmental requirements. It is required so that the plan is actually carried out, development stays within the capacity of infrastructure, buildings get light, air and fire access, and the town keeps its intended form.', null, '[{"point": "DCR: legal rules attached to a plan controlling plot-level development (use, FAR, coverage, height, setbacks, parking, plot size); required to implement the plan, ensure safety, light/ air, infrastructure capacity and character", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2018-s1', 3, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on zoning and development control.

d) What is the difference between the Bhutan Building Rules and a DCR? (1 mark)', 'd) The Bhutan Building Rules (now the Bhutan Building Regulation) apply nationally and deal mainly with individual buildings: the permit process, structural safety, design and construction standards and traditional architecture. A DCR is specific to a town or planning area and deals with land use and the amount and form of development on each plot under that plan. The building rules say how to build safely; the DCR says what and how much may be built where.', null, '[{"point": "Building Rules/ Regulation: national, mainly building-level (structure, safety, permits, design standards) for all buildings; DCR: area/ plan-specific rules for land use and bulk in a particular town or LAP", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2018-s1', 4, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain what an Intelligent Transport System (ITS) is. Discuss the need for such systems in the context of Bhutan''s urban centres.', 'An Intelligent Transport System is the use of information and communication technology - sensors, cameras, GPS, wireless communication, data centres and software - in transport, so that traffic and public transport can be monitored and managed in real time and travellers get accurate information. The aim is to make the existing roads safer, more efficient and less polluting without always building new ones.
Examples: adaptive or coordinated traffic signals; CCTV and incident detection; real-time location of city buses with arrival times on displays or phone apps; electronic ticketing and smart cards; parking guidance and electronic parking payment; automatic speed and red-light enforcement; journey planners; emergency vehicle priority.
Need in Bhutan''s urban centres: the number of vehicles has grown much faster than the road network, and towns such as Thimphu and Phuentsholing lie in narrow valleys where roads cannot easily be widened, so peak-hour congestion and parking shortages keep getting worse. ITS helps by managing the existing roads better (signals, parking guidance, enforcement), making the city bus reliable and attractive (tracking, apps, cashless fares), improving road safety and emergency response, and giving planners traffic data for decisions. It also supports Bhutan''s carbon-neutral commitment by cutting idling and encouraging public transport, and it fits the country''s digital initiatives. Limits to plan for: cost, maintenance skills, power and network reliability, and data privacy.', null, '[{"point": "Definition: application of ICT (sensors, cameras, GPS, communication, data, software) to transport to manage traffic and improve safety, efficiency and information", "marks": 1.5}, {"point": "Examples: adaptive traffic signals, CCTV/ incident detection, real-time bus tracking and passenger information, e-ticketing/ smart cards, electronic parking guidance/ payment, speed and red-light enforcement, travel apps", "marks": 1.5}, {"point": "Need in Bhutan: rapid vehicle growth and congestion in Thimphu/ Phuentsholing on narrow valley roads with little room to widen; parking shortage; road safety; make city bus attractive; emergency response; data for planning; low-carbon goals - manage demand instead of building roads", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The Thimphu Structure Plan 2002-2027 was prepared using the principles of Intelligent Urbanism. Define Intelligent Urbanism and give four of its principles.', 'Intelligent Urbanism is a set of ten planning principles, set out by the architect-planner Christopher Charles Benninger, for guiding urban growth so that it is balanced, sustainable and humane - in harmony with nature and local culture, efficient in its use of land, energy and infrastructure, and run by accountable institutions. It was applied in the Thimphu Structure Plan.
Four principles (any four of the ten):
1. A balance with nature - protect fragile ecosystems such as river banks, forests and steep slopes; build in suitable areas only.
2. A balance with tradition - respect cultural heritage, sacred sites and traditional architecture and integrate them into new development.
3. Conviviality - create public spaces at every scale (courtyards, streets, plazas, parks) where people can meet and community life can grow.
4. Human scale - walkable streets and buildings sized for people, not cars.
Others: appropriate technology; efficiency; an opportunity matrix (access to jobs, education, health and services for all); regional integration (the city as part of its region); balanced movement (walking, cycling and public transport integrated with roads); institutional integrity (good governance, transparent rules, participation).', null, '[{"point": "Definition: a set of principles/ planning approach (Christopher Benninger) for balanced, sustainable, humane urban growth, integrating nature, tradition, technology, people and institutions, used for the Thimphu Structure Plan", "marks": 1}, {"point": "Any four principles, each named and briefly explained: balance with nature; balance with tradition; appropriate technology; conviviality; efficiency; human scale; opportunity matrix; regional integration; balanced movement; institutional integrity", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'According to the Local Government Act 2009 of Bhutan, what are the criteria for the establishment of a Class A Thromde or a Class B Thromde in the country?', 'The Local Government Act 2009 (with the Thromde Rules 2011 made under it) sets the criteria that the Government considers before a town is declared a Thromde (since the 2014 amendment, Parliament declares a Thromde on the Government''s recommendation). The criteria are:
1. Population - the size of the resident population.
2. Population density - persons per square kilometre.
3. Area - the size of the area to be covered.
4. Economic base - the share of the population that depends on non-primary (non-agricultural) economic activities such as trade, services and industry.
5. Economic viability - the ability to raise enough revenue (taxes, fees, rents) to meet the cost of running the Thromde and its services.
Class A Thromde: a larger urban centre that meets the higher thresholds - indicatively a population of more than about 10,000, a density of around 1,000 persons per square kilometre or more, at least half of the residents in non-primary occupations, and financial self-reliance. It has its own elected Thromde Tshogde headed by a Thrompon (e.g. Thimphu, Phuentsholing, Gelephu and Samdrup Jongkhar).
Class B (Dzongkhag/ Yenlag) Thromde: a smaller town that meets lower thresholds of population, density and area and is not yet financially self-reliant; it is administered by the Dzongkhag (or the Gewog) and is represented by an elected Thuemi in the Dzongkhag Tshogdu.
(The exact numbers should be quoted from the Act and the Thromde Rules 2011.)', null, '[{"point": "Criteria considered (Act/ Thromde Rules): population size; population density; area; share of the population engaged in non-primary (non-agricultural) economic activities; economic viability - revenue to meet the costs of services/ operations", "marks": 2.5}, {"point": "Class A (Dzongkhag/ Thromde with own elected Thromde Tshogde; e.g. Thimphu, Phuentsholing, Gelephu, Samdrup Jongkhar): meets the higher thresholds, e.g. population over about 10,000, density around 1,000 persons/ km2 or more, at least 50% non-primary livelihoods, financially self-reliant", "marks": 1.5}, {"point": "Class B/ Yenlag (smaller towns): lower thresholds; administered by the Dzongkhag (or Gewog) with a Thuemi in the Dzongkhag Tshogdu; declared by Parliament on Government recommendation", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific law: the exact criteria and thresholds for Class A and Class B Thromdes in the Local Government Act 2009 and the Thromde Rules 2011 could not be read here; an urban planner must check the key points and model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Answer the following on urban planning practice and the Master Plan.

Q1. ''Urban planning'' is considered a multidisciplinary field. Discuss in detail the different professionals who should be part of an urban planning exercise, explaining the ways in which they can contribute to the process. (20 marks)', 'Urban planning deals at the same time with land, people, the economy, the environment, infrastructure and the law, so no single profession can do it. A good planning team includes:
1. Urban planner - leads and coordinates the exercise: studies the existing situation, forecasts population and land needs, prepares the vision, land use plan, zoning and development control regulations, and runs public consultation.
2. Architect and urban designer - shape the three-dimensional form of the town: street character, public spaces, building heights and massing, heritage and traditional architecture, design guidelines.
3. Engineers - civil and transport engineers plan the road hierarchy, junctions, parking, public transport and pedestrian networks; water and sanitation engineers plan water supply, drainage, storm water, sewerage and solid waste; electrical engineers plan power and street lighting; geotechnical and structural engineers assess slope stability and building safety.
4. Surveyor, GIS specialist and land administrator - prepare topographic and cadastral maps, keep land records, analyse data in GIS and carry out land pooling or acquisition with the land authority.
5. Environmental scientist, geologist, hydrologist and disaster risk expert - map hazards (landslides, floods, GLOFs, earthquakes), sensitive areas, river buffers and forests; carry out environmental assessment.
6. Economist and financial expert - study the economic base, employment and land markets, estimate costs and revenue, and plan how the plan will be financed (taxes, land value capture, reserve plots).
7. Sociologist/ community development specialist - assesses social needs, housing, vulnerable groups and displacement; organises participation so that residents'' voices shape the plan.
8. Lawyer/ legal expert - makes sure the plan and its regulations follow the Land Act, Local Government Act and other laws, and are enforceable.
9. Others: landscape architect (parks, green networks), public health specialist, heritage and culture experts, and the local government and utility agencies who will implement the plan.
These professionals work as one integrated team at every stage - surveys, analysis, options, the draft plan, consultation, approval and implementation - so that the plan is technically sound, affordable, legal, socially acceptable and environmentally safe.', null, '[{"point": "Urban planner (team lead): vision, land use, coordination, plan and regulations, participation", "marks": 3}, {"point": "Architect/ urban designer: built form, public spaces, heritage and traditional architecture, design codes", "marks": 2.5}, {"point": "Engineers - civil/ transport/ water and sanitation/ electrical: roads, traffic, water supply, drainage, sewerage, solid waste, power; geotechnical/ structural safety", "marks": 3.5}, {"point": "Surveyor/ GIS expert/ land administrator: topographic and cadastral survey, mapping, land records, land pooling/ acquisition", "marks": 2.5}, {"point": "Environmental scientist/ geologist/ hydrologist/ disaster risk expert: hazards (landslide, flood, seismic), EIA, buffers, ecology", "marks": 2.5}, {"point": "Economist/ financial and real estate expert; sociologist/ community development; lawyer; public health and others (landscape architect, heritage/ culture expert)", "marks": 4}, {"point": "Explains how they work together (integrated team, stages of plan making, stakeholder roles)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2018-case1', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Answer the following on urban planning practice and the Master Plan.

Q2. Answer the following on the Master Plan.
(i) What is a Master Plan, and why is it required (what are its objectives)?
(ii) Briefly outline the methodology used in the preparation of a Master Plan, using flowcharts or sketches. (30 marks)', '(i) A Master Plan is a comprehensive, long-range plan - usually for about 20 years - that sets out how a whole city should grow and develop. It is legally approved and shows the proposed land use (residential, commercial, industrial, institutional, green and open areas), the road and transport network, water, sewerage, drainage, power and solid waste systems, social facilities (schools, hospitals, markets, parks), areas to be protected, the phasing of development and the regulations that control it.
It is required to:
- guide orderly, planned growth and prevent haphazard development and sprawl;
- use scarce land efficiently and separate incompatible uses;
- plan roads, utilities and services ahead of demand and coordinate investment by different agencies;
- protect the natural environment, heritage, farmland and hazard-prone areas;
- provide enough land for housing, jobs, recreation and community facilities;
- give a legal basis for development control, land pooling and acquisition, and a clear framework for private investors;
- improve the quality of life, health and safety of residents.
(ii) Methodology:
1. Preliminary stage - decide to prepare the plan, define the planning area, objectives and time horizon; form the team.
2. Surveys and data collection - base maps (topographic, cadastral, satellite/ GIS); physical features, geology and hazards; existing land use and buildings; population and households; economy and employment; housing; traffic and transport; water, sewerage, drainage, power, solid waste; social facilities; environment and heritage; land ownership.
3. Analysis - identify problems, potentials and constraints (SWOT); land suitability; projections of population, employment, housing, land and infrastructure needs for the plan period.
4. Goals and alternatives - set the vision and goals with stakeholders; prepare and evaluate alternative growth concepts; choose the preferred one.
5. Draft Master Plan - land use and zoning plan; transport plan; infrastructure plans; social facilities and open space; environmental and heritage protection; development control regulations; phasing, cost estimates and financing.
6. Public consultation - publish the draft, invite objections and suggestions, hold hearings, revise.
7. Approval and notification by the competent authority.
8. Implementation, monitoring and review - local area plans, projects and development control; monitor progress and review the plan every five years or so.
Flowchart: Objectives and study area -> Surveys and data collection -> Analysis and projections -> Vision, goals, alternative concepts -> Draft Master Plan (land use, transport, infrastructure, DCR, phasing, finance) -> Public consultation and revision -> Approval -> Implementation (LAPs, projects) -> Monitoring and review (feedback to surveys/ analysis).', null, '[{"point": "(i) Definition: comprehensive, long-range (about 20 years), legally approved plan for the physical development of a whole city - land use, transport, infrastructure, services, environment - with phasing and regulations", "marks": 4}, {"point": "(i) Objectives/ need: guide orderly growth and avoid sprawl; efficient land use and separation of incompatible uses; plan infrastructure and services ahead; protect environment/ heritage/ hazard areas; provide housing, jobs, open space; coordinate agencies and investment; legal basis for development control", "marks": 6}, {"point": "(ii) Steps: decision/ objectives and study area; surveys and data collection (physical, demographic, economic, land use, transport, infrastructure, environment, hazards)", "marks": 5}, {"point": "(ii) Analysis and projections (population, employment, land and infrastructure needs; issues; SWOT); vision, goals and alternative concepts; stakeholder consultation", "marks": 5}, {"point": "(ii) Draft plan: land use/ zoning, transport, infrastructure, social facilities, environment; DCR; phasing, costing and financing; public objections, revision and approval; implementation, monitoring and periodic review", "marks": 6}, {"point": "(ii) Clear flowchart/ sketch showing the sequence and feedback", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2018-case1', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 18.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 7.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
New Urbanism is a planning and development approach based on principles developed to offer alternatives to the sprawling, single-use, low-density patterns typical of post-World War II development, which have been shown to inflict negative economic, health and environmental impacts on communities. It is the most important planning movement of this century and is about creating a better future for all of us.

Q1. Relate the principles of New Urbanism to an existing urban settlement in Bhutan.
(i) Choose a settlement and describe how far it already follows the principles.
(ii) Show where it departs from them and what should be done. (25 marks)', 'Example settlement: Thimphu (the same method can be used for Paro, Phuentsholing or Gelephu).
(i) Principles already followed:
- Walkability and a compact core: the central area around Norzin Lam, the Clock Tower Square and the main market has short blocks, shops opening onto the street, and most daily needs within a 5-10 minute walk; parts of Norzin Lam have been made pedestrian-friendly.
- Mixed use: buildings typically have shops and offices on the ground floor and flats above, so people live, work and shop in the same area.
- Traditional architecture and quality design: the Bhutanese architectural guidelines keep a strong local character (painted windows, roofs, cornices) and the dzong, chortens and monasteries are civic landmarks.
- Civic and public space: the Clock Tower Square, the Centenary Farmers'' Market, the riverside parks and the Changlimithang ground serve as gathering places.
- Planned urban villages: the Thimphu Structure Plan divides the valley into urban villages, each meant to have its own centre, which matches the New Urbanism idea of complete neighbourhoods.
(ii) Departures and remedies:
- Car dependence: vehicles have grown rapidly; streets are congested and much space is given to parking; footpaths are discontinuous and many areas are steep. Remedy: continuous, safe footpaths and stairways, more pedestrian streets, frequent city buses, parking management.
- Sprawl and single use: growth spreads along the valley and the expressway, with low-density housing on the fringe and loss of paddy fields and forest. Remedy: compact, mixed-use local area plans and urban village centres, protection of green belts and river corridors, infill of vacant plots.
- Housing affordability and diversity: rents are high and housing types are limited. Remedy: a mix of housing types and prices in each neighbourhood, affordable/ public housing.
- Public transport: weak links between neighbourhoods. Remedy: transit-oriented nodes along the main corridor.
- Design quality: some new blocks ignore the street and slope. Remedy: form-based design codes that keep human scale and traditional character.
Applying these principles would make Thimphu more walkable, liveable and sustainable.', null, '[{"point": "Settlement named and described (e.g. Thimphu core, Paro, Phuentsholing, Gelephu, a satellite town or LAP)", "marks": 3}, {"point": "(i) Principles already present, with local evidence: walkability/ compact core (Norzin Lam), mixed use (shops below, housing above), traditional architecture and character, civic spaces (clock tower square, dzong, chortens), connectivity of street grid in core", "marks": 9}, {"point": "(ii) Departures, with evidence: car dependence and parking, sprawl along valley/ highways, single-use or low-density fringe, poor footpaths/ slopes, limited public transport, loss of green space and paddy land, affordability", "marks": 7}, {"point": "(ii) Proposals linked to principles: pedestrian streets and footpaths, mixed-use compact LAPs/ urban villages, transit (bus, TOD), quality public space, housing diversity/ affordability, green and river corridors, design codes for traditional character", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Case II Q1 (explain the principles of New Urbanism, 20 marks) was dropped as a repeat; Q2 and Q3 were re-marked 15 -> 25 each so the case still totals 50."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2018-case2', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
New Urbanism is a planning and development approach based on principles developed to offer alternatives to the sprawling, single-use, low-density patterns typical of post-World War II development, which have been shown to inflict negative economic, health and environmental impacts on communities. It is the most important planning movement of this century and is about creating a better future for all of us.

Q2. Mention and explain the benefits of New Urbanism, with examples. (25 marks)', 'Social benefits:
- Complete, walkable neighbourhoods put homes, shops, schools, clinics and parks within a short walk, so children, the elderly, people with disabilities and people without cars can reach daily needs independently.
- Front porches, active ground floors and lively streets create a sense of community and natural surveillance (''eyes on the street''), making places safer.
- A mix of housing types and prices brings different incomes and ages together and improves affordability.
Health benefits:
- More walking and cycling as part of daily life reduces obesity, heart disease and diabetes; fewer car trips mean cleaner air and fewer road crashes.
Economic benefits:
- Compact development uses roads, pipes and services more efficiently, lowering infrastructure cost per person for local governments.
- Households spend less on cars and fuel.
- Walkable, attractive places attract shoppers, businesses and tourists and command higher property values and tax revenue; small local businesses thrive on street life.
Environmental benefits:
- Less sprawl means less loss of farmland, forest and watersheds.
- Fewer and shorter car trips reduce fuel use, greenhouse gas emissions and noise.
- Compact form allows green networks, parks and efficient district services.
Examples: Seaside (Florida) and Kentlands (Maryland) in the USA and Poundbury in England are well-known New Urbanist towns; in Bhutan the urban village concept of the Thimphu Structure Plan and the emphasis on walkable, mixed-use local area plans reflect the same ideas.
Limits to keep in mind: new projects can become expensive (gentrification) if affordable housing is not built in, and the benefits depend on good public transport and real mixed use, not just traditional-looking design.', null, '[{"point": "Social benefits: walkable, complete neighbourhoods; sense of community and safety (''eyes on the street''); access for the young, elderly, poor and people without cars; housing diversity and mixed incomes", "marks": 6}, {"point": "Health benefits: more walking/ cycling, less obesity and chronic disease, cleaner air, fewer road crashes", "marks": 4}, {"point": "Economic benefits: higher property values and business activity, lower infrastructure cost per person, lower household transport costs, efficient use of land and public money, tourism/ local business", "marks": 6}, {"point": "Environmental benefits: less sprawl and land consumption, protection of farmland/ forests, fewer car trips and lower emissions/ energy use, green infrastructure", "marks": 6}, {"point": "Examples/ relevance (e.g. Seaside, Celebration, Poundbury, Thimphu urban villages) and balanced note on limits", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Case II Q1 (explain the principles of New Urbanism, 20 marks) was dropped as a repeat; Q2 and Q3 were re-marked 15 -> 25 each so the case still totals 50."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Urban Planning", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2018-case2', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Sherry Arnstein''s ''Ladder of Citizen Participation'' (1969), the highest rung, where citizens hold real decision-making power, is', null, 'The ladder rises from non-participation (manipulation, therapy) through tokenism (informing, consultation, placation) to citizen power (partnership, delegated power, citizen control).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Placation', false, 1), ('B', 'Consultation', false, 2), ('C', 'Manipulation', false, 3), ('D', 'Citizen control', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the Land Act of Bhutan 2007, the body responsible for administering land, including the registration of land ownership in the Thram, is the', null, 'The Land Act 2007 sets up the National Land Commission (with its Secretariat) to administer land and maintain the Thram.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Royal Audit Authority', false, 1), ('B', 'National Land Commission', true, 2), ('C', 'Department of Local Governance', false, 3), ('D', 'Ministry of Home Affairs', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Since the civil service restructuring of 2022-2023, the Department of Human Settlement, which leads human settlement planning in Bhutan, falls under the', null, 'The former Ministry of Works and Human Settlement was merged into the Ministry of Infrastructure and Transport, which now houses the Department of Human Settlement.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ministry of Finance', false, 1), ('B', 'Ministry of Energy and Natural Resources', false, 2), ('C', 'Ministry of Home Affairs', false, 3), ('D', 'Ministry of Infrastructure and Transport', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
commit;

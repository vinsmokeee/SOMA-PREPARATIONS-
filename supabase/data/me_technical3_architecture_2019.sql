-- ME Paper III (Technical, Architecture): BCSE 2019, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'architecture', 'Architecture' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'architecture') is null then raise exception 'unknown specialisation architecture'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The proportion of base to height for column as 1:6 is followed in', null, 'Doric columns are the sturdiest: height about 6 times the base diameter (1:6); Ionic is about 1:9, Corinthian about 1:10.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Architecture", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Corinthian order', false, 1), ('B', 'Renaissance', false, 2), ('C', 'Doric order', true, 3), ('D', 'Ionic order', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '………………… is defined as the ability of a structure member to sustain loads when in service.', null, 'Strength is the ability of a member to carry load in service; stress and strain are its internal effects.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Architecture", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Strain', false, 1), ('B', 'Stress', false, 2), ('C', 'Strength', true, 3), ('D', 'load', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A building of 3 floors with an area of 160sqm. per floor is to be constructed in a plot of an area of 400sqm. What will be the FAR of the building?', null, 'FAR = total floor area / plot area = (3 × 160) / 400 = 480 / 400 = 1.2.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Architecture", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1.8', false, 1), ('B', '0.2', false, 2), ('C', '1.5', false, 3), ('D', '1.2', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Work of which of the following Italian architect is noted to be the beginning of “High Renaissance”?', null, 'Bramante''s Tempietto (1502) and his plan for St Peter''s mark the start of the High Renaissance.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Architecture", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Brunelleschi', false, 1), ('B', 'Bramante', true, 2), ('C', 'Michelangelo', false, 3), ('D', 'Alberti', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Structure and structural elements shall normally be designed using which one of the following methods?', null, 'Limit state design is the standard method for structures (IS 456 and modern codes).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Architecture", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Limit state method', true, 1), ('B', 'Factor safety method', false, 2), ('C', 'Ultimate load method', false, 3), ('D', 'Working load method', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Lighting is an important component of architectural design and there are 3 important aspects of lighting to be considered while designing lighting for a space. Which of the following is NOT an aspect of lighting?', null, 'Accent, ambient and task lighting are the aspects of lighting design; fluorescent is a lamp type.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Architecture", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Accent Lighting', false, 1), ('B', 'Task Lighting', false, 2), ('C', 'Ambient Lighting', false, 3), ('D', 'Fluorescent Lighting', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to Goethe’s natural colour circle, which of the following represent basic colours?', null, 'Goethe''s colour circle has red, blue and yellow as the basic (primary) colours.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Architecture", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Green – Orange – Violet', false, 1), ('B', 'Red – Blue – Yellow', true, 2), ('C', 'Red – Green – Orange', false, 3), ('D', 'Red – Blue – Green', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '“Dormer window” are located on …………………', null, 'A dormer window projects from a sloping roof.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Architecture", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'rear side of the building.', false, 1), ('B', 'roof.', true, 2), ('C', 'walls in the corridor.', false, 3), ('D', 'porch.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Rotunda and Portico represent space layout of an important historical building. Which of following have the said spatial layout?', null, 'The Pantheon in Rome has a circular rotunda with a columned portico in front.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Architecture", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pantheon', true, 1), ('B', 'Parthenon', false, 2), ('C', 'Colosseum', false, 3), ('D', 'Citadel', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Building services is one of the integral component of building design and MEP is a frequently used abbreviation in building services. What does MEP stands for?', null, 'MEP = Mechanical, Electrical and Plumbing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Architecture", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mechanical, Electronics and Plumbing.', false, 1), ('B', 'Mechanical, Electrical and Plumbing.', true, 2), ('C', 'Machines, Electricity and Plumbing.', false, 3), ('D', 'Machineries, Electrical and Piping.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One decimal of land is equal to', null, 'One decimal = 1/100 acre = 435.6 sq ft.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Architecture", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '435.5 sq. ft.', false, 1), ('B', '430.5 sq. ft.', false, 2), ('C', '436 sq. ft.', false, 3), ('D', '435.6 sq. ft.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Guggenheim Museum in Bilbao is designed by', null, 'The Guggenheim Museum Bilbao (1997) is by Frank O. Gehry.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Architecture", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Le Corbusier', false, 1), ('B', 'Frank ‘O’ Gehry', true, 2), ('C', 'F L Wright', false, 3), ('D', 'Ludwig Mies van der Rohe', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Concrete is reinforced to improve', null, 'Concrete is strong in compression but weak in tension; steel bars supply tensile strength.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Architecture", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'tensile strength.', true, 1), ('B', 'ductile strength.', false, 2), ('C', 'compressive and tensile strength.', false, 3), ('D', 'compressive strength.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As per the Bhutan Building Regulation 2002, “The height of the finished floor of the lowest floor level above the ground level” is referred to ……………...', null, 'The height of the finished floor of the lowest storey above ground level is the plinth height.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Architecture", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Floor height', false, 1), ('B', 'Room height', false, 2), ('C', 'Plinth height', true, 3), ('D', 'Ceiling height', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Parthenon has rectangular plan and its construction followed Doric order, classical Greek architecture order and when it comes to number of columns on each side (longer and shorter side), there is specific thumb rule followed mainly based on the shorter side. If the number of columns on shorter side is “x”, what is the number of columns on longer side particularly in the case of Parthenon?', null, 'The Parthenon has 8 columns on the short side and 17 on the long side: 2x + 1.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Architecture", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3x+1', false, 1), ('B', '3x-1', false, 2), ('C', '2x+1', true, 3), ('D', 'x+1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'As an emerging technical professional working towards the built environment, what do you think are the three sustainable concepts which can be easily adopted and propagated through your design without having to compromise on the essence of Bhutanese traditional architecture? Support your answer with reasons. (2+3 marks)', 'Three concepts that suit Bhutanese traditional architecture:
1. Passive solar design and natural ventilation - orient the main rooms and the rabsel towards the sun, use thick walls (rammed earth/ stone) for thermal mass, deep eaves for shade and a ventilated attic. Reason: traditional houses already follow this, so it saves heating energy without changing the look.
2. Local, low-carbon and renewable materials - stone, rammed earth, timber from managed sources, bamboo. Reason: lower embodied energy and transport, supports local craftsmen, and these materials are the traditional language of the architecture.
3. Water and energy saving services - rainwater harvesting, solar water heaters, efficient lighting hidden within traditional forms (solar panels on the rear roof slope). Reason: reduces running costs and pressure on water and electricity while the traditional facade, roof form and decoration stay intact.', null, '[{"point": "Three sustainable concepts named, e.g. passive solar orientation and shading; local, low-carbon materials (rammed earth, stone, timber); natural ventilation and daylight; rainwater harvesting; energy efficiency/ solar (about 0.67 mark each)", "marks": 2}, {"point": "Reasons for each, showing they fit Bhutanese tradition (traditional houses already use thick walls, south-facing rabsel, local materials, attic ventilation) and do not change its character (1 mark each)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Architecture", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Sketch the foundation details of a load bearing 230 mm thick brick wall with proper labelling. The details should also include dimensions. (1+4 marks)', 'Sketch (section through the wall and foundation, e.g. scale 1:10 or 1:20):
- Excavate a trench to the foundation depth (about 900 mm below ground level in good soil).
- At the bottom a bed of plain cement concrete (e.g. 1:3:6 or 1:4:8) about 750 mm wide and 200 mm thick, projecting about 260 mm on each side of the 230 mm wall.
- Above the concrete, stepped brick footings: the first footing course about 460 mm wide (2 bricks), the next course reduced by 50-60 mm on each side (an offset not more than a quarter-brick per course), so that the steps narrow to the 230 mm wall.
- The wall continues up to ground level and above it to the plinth; a damp-proof course (DPC, about 20-25 mm cement mortar/ concrete with waterproofing) at plinth level, with the plinth about 450 mm above ground.
- Backfill and compact the soil on both sides; floor filling inside.
Label: ground level, trench, concrete bed, footings, offsets, 230 mm wall, DPC, plinth level; give all dimensions.', null, '[{"point": "Correct arrangement: excavated trench, base concrete bed, stepped brick footings (offsets), wall above ground with plinth", "marks": 1}, {"point": "Dimensions and labels: concrete bed e.g. 600-750 mm wide x 150-300 mm thick; footing steps (offsets 50-75 mm each side per course, width 230 mm + offsets) down to 230 mm wall; depth of foundation (e.g. 900 mm); DPC 20-25 mm at plinth level; plinth height; filling and ground level", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Architecture", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Bhutan is known to be one of the fastest developing countries in South Asia. The urban sprawling due to rapid urbanization is one of the developmental challenges faced by Bhutan. As an upcoming architect venturing into professional practice, what are your thoughts on the situation? (5 marks)', 'Urban sprawl in Bhutan is mainly driven by migration from villages to towns such as Thimphu and Phuentsholing for jobs, education and services. Towns spread over farmland and steep slopes, which increases pressure on roads, water supply, sewerage and electricity, raises the risk of landslides and erosion, loses fertile land and weakens the traditional character of the landscape.
As an architect I would respond by (1) designing compact, mixed-use buildings and neighbourhoods so that more people can live close to work and services within the allowed height and density; (2) supporting the Thromde''s local area plans and zoning, and using infill and redevelopment rather than expanding onto new land; (3) designing walkable streets, public spaces and green areas and promoting public transport; (4) avoiding unstable and steep land and using sustainable, local materials; (5) supporting rural development and well-planned satellite towns so that fewer people need to migrate; and (6) advising clients and communities about the long-term costs of sprawl. In this way growth can be accommodated without losing the environment and culture of Bhutan.', null, '[{"point": "Understanding the problem: rural-urban migration, sprawl onto farmland and steep slopes, pressure on roads, water, sewerage, loss of agricultural land and traditional character, landslide risk", "marks": 2}, {"point": "Architect''s response: compact, higher-density and mixed-use design, vertical growth within height limits, planned satellite towns and rural development, public transport/ walkable design, green space, working with Thromde plans and regulations", "marks": 2}, {"point": "Professional role and conclusion: advise clients, use sustainable and traditional design, community participation", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Architecture", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Bhutanese architecture is characterized by few important features. List three features and explain how each characterizes a building to stand out as a traditional Bhutanese building. Explain your answer with sketches and reasons. (2+3 marks)', 'Three features:
1. Rabsel (decorated timber windows) - the projecting or flush timber windows with several layers of carved and painted cornices and brackets, usually on the upper floors. They give the facade its rhythm and are the first thing that identifies a Bhutanese house; they also provide light and ventilation.
2. Sloping roof with wide eaves - traditionally of shingles held down by stones (now often CGI sheets), with deep overhangs that shed rain and snow and shade the walls; the roof form is a clear identity of Bhutanese buildings.
3. Thick whitewashed walls of rammed earth or stone, often slightly battered, with painted timber bands (kemar red band for sacred buildings) and a base of stone. They give thermal mass for the cold climate and the characteristic solid look.
Sketch: a three-storey elevation showing the thick wall, the rabsel windows with layered cornice, and the pitched roof with wide eaves, each feature labelled.', null, '[{"point": "Three features listed, e.g. rabsel (decorated timber windows), sloping roof with wide eaves, battered/ whitewashed rammed-earth or stone walls, painted woodwork and cornice bands (about 0.67 mark each)", "marks": 2}, {"point": "Explanation of how each makes the building identifiably Bhutanese, with reasons (climate, materials, culture) (about 1 mark each, sketch included)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Architecture", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I

Question 3. Bhutan is stated to be vulnerable to earthquakes and, with three consecutive episodes of earthquakes in 2009, 2011 and 2015, buildings have suffered damage. Statistics show that damaged traditional buildings have outnumbered the modern reinforced concrete buildings. Subsequently, there is a growing scepticism among the general public, including the decision makers, that traditional buildings are structurally not strong enough to resist the damage caused by earthquakes. Therefore, reinforced concrete buildings have become the most preferred option. However, there are concerns that this kind of trend would result in reducing the stock of traditional buildings, eventually changing the architectural landscape of the country. What are your views and recommendations on the above? Support your views with proper reasons and justifications. Answer in the following parts: (i) your views on why traditional buildings were damaged and whether they are really weak; (ii) the strengths and weaknesses of traditional and of RCC buildings in earthquakes; (iii) recommendations to improve the earthquake performance of traditional buildings; (iv) policy and regulatory measures to keep traditional architecture alive; (v) a labelled sketch of one strengthening detail. (50 marks)', '(i) My view: the damage in 2009, 2011 and 2015 shows that many traditional buildings were vulnerable, but it does not prove that the traditional system is weak. Most damaged houses were old, non-engineered stone or rammed-earth houses that had lost their original strength: decayed timber, leaking roofs wetting the walls, heavy mud on floors and roofs, loose stone without proper bonding, large openings close to corners and unplanned additions. They also form the bulk of the building stock, so the count of damaged traditional buildings will be larger than that of RCC buildings that are fewer and newer. The original system - timber-laced walls, light timber floors and roofs and flexible joints - has allowed dzongs and lhakhangs to survive many earthquakes.
(ii) Traditional buildings: strengths - light roof and floors, flexibility of timber frames and joints, good thermal performance, local and renewable materials, easy to repair by local craftsmen. Weaknesses - low tensile and shear strength of earth and stone masonry, weak corners and wall junctions, out-of-plane failure of walls, deterioration, lack of standards. RCC buildings: strengths - can be ductile and strong when engineered and detailed according to the code. Weaknesses - many are non-engineered with poor concrete, weak beam-column joints and soft storeys; they are heavy, costly, use imported cement and steel and change the landscape. RCC is not automatically safe.
(iii) Recommendations: strengthen existing buildings by retrofitting - timber or reinforced concrete bands at plinth, sill, lintel and eaves levels; corner stitching and through-stones; wire mesh with plaster; ties between walls, floors and roof; lighter roof and repair of damaged timber; improve drainage and damp-proofing; keep openings small and away from corners. Train masons, carpenters and owners in earthquake-resistant construction and publish simple technical guidelines.
(iv) Policy: set up a building code and guidelines for traditional and hybrid construction, with inspection and approval by Thromdes and Dzongkhags; give incentives or technical support for repairing and retrofitting traditional houses; list and protect heritage buildings; run awareness programmes to change the belief that only RCC is safe; promote hybrid designs (RCC or steel frame with infill and traditional facades) and continue to require traditional architectural elements in new buildings.
(v) Sketch: a section through a stone/ rammed-earth wall showing a continuous timber or RCC band at plinth and eaves level, a corner tie and through-stones, with the anchor of the roof members; label materials and dimensions.', null, '[{"point": "(i) Views: damage was mostly to old, poorly maintained and non-engineered stone/ rammed-earth houses (heavy mud-roof and floors, loose stone, no bands, openings near corners, decay of timber, unplanned alterations); the number of old buildings is far greater, so a count of damaged buildings does not prove the system is weak; well-built timber-laced buildings and dzongs have survived centuries of earthquakes", "marks": 12}, {"point": "(ii) Strengths/ weaknesses: traditional - light timber floors and roof, flexible timber frames and joints, thick walls with thermal mass, local material, repairable; weak in tension, corner/ wall junctions, out-of-plane failure, deterioration. RCC - ductility only if designed and detailed properly; non-engineered RCC frames with poor concrete, weak columns/ soft storeys also fail; heavy, costly, high embodied energy", "marks": 10}, {"point": "(iii) Recommendations: retrofitting with timber or steel bands at sill, lintel and eaves levels, corner stitching, through-stones, wire mesh/ ferrocement jackets, roof ties and anchorage, lighter roofs, repair of decay and proper drainage, small openings away from corners, damp-proofing; training masons and carpenters; guidelines and technical manuals", "marks": 12}, {"point": "(iv) Policy: building code/ guidelines for traditional and hybrid construction, inspection, incentives/ subsidies for repair, heritage listing, awareness and education to change public perception, hybrid design (RCC frame with traditional finish) and traditional architectural guidelines", "marks": 10}, {"point": "(v) Labelled sketch of a strengthening detail (e.g. timber band and corner tie in a stone wall, or RCC band with traditional facade)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 50,
    5400, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Q1 and Q2 of the paper (thesis description; architect who influenced you) repeat live questions and are not loaded; Q3 re-marked 20 -> 50.", "Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Architecture", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2019-case1', 1, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 30.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 12.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 7.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. Sonam and his wife Tshering are from Mongar and have been living in Thimphu over 25 years. They have two children, a 16 years old daughter and a 12 years old son. The family has been living in the core urban area of Thimphu in a rented apartment. Now they have managed to buy a plot of land measuring 40 m x 25 m in the outskirts of Thimphu. The family wanted to build a house in the plot to move away from the chaotic urban environment. The plot is located on a gentle slope facing the river down in the valley (towards south) as indicated in the figure (access road shown below the plot; north is up). The area is regulated with the following regulation:
i. Ground coverage - 40%
ii. Set back - 3 m on three sides and 5 m on the side for septic tank
iii. No. of floors - 3 floors.

Mr. Sonam and his wife have hired you as the consultant to prepare the design and drawings for construction of the house and you have been provided with the following basic requirement for the family:
a) Bed rooms with attached toilet and bathroom (one for each family member)
b) Kitchen
c) Dining
d) Living room
e) Family room
f) Choeshom
The family has relatives from their village visiting them regularly and needs to accommodate them. Further, Ms. Tshering prefers open spaces in the house and she loves to do gardening whenever she gets time. The family likes to spend time sitting and eating out together during holidays. Mr. Sonam has not been able to visit his village on regular basis due to his work commitment and thus, admires traditional vernacular houses as this makes him feel closer to his village. On the contrary, his children have very modern thought and preferences whereby they like to live in a modern house.

Describe how you would approach the project, list the technical expertise required for the project and describe at what stage each of the technical expertise is required. Provide basic schematic drawings (plans, sections and elevations) to explain your design. Further, your design concept should also consider the preferences and liking of the family and their needs. The concept explanation should also include some crucial material specifications. The sketches are to be drawn in a suitable scale and show the north point in your drawings. Answer in the following parts: (i) your approach to the project; (ii) the technical expertise required and the stage at which each is needed; (iii) the design concept, responding to the family''s needs and preferences; (iv) schematic drawings - site plan, floor plans, sections and elevations; (v) crucial material specifications. (50 marks)', '(i) Approach: meet the family to confirm the brief, budget and priorities; visit the plot and analyse it - 40 m x 25 m (1,000 m2) on a gentle slope facing the river to the south, the access road, sun and wind, trees, soil/ bearing capacity and available services; check the regulations: ground coverage 40% (maximum 400 m2), 3 m setback on three sides and 5 m on the side of the septic tank, three floors maximum. Then prepare the concept, develop schematic drawings and get the family''s feedback, prepare the design and construction drawings, apply for approval, prepare specifications, estimates and the bill of quantities, assist in tendering, supervise construction and hand over.
(ii) Expertise and stages: architect - leads from brief to handover; surveyor - topographic survey and soil investigation at the start; structural/ civil engineer - structural design and foundation during design development, site checks during construction; electrical engineer and plumbing/ sanitary engineer - services design with the drawings, before approval and tender; quantity surveyor - estimate and bill of quantities before tender; landscape designer - garden and open spaces at design development; contractor/ site engineer and traditional carpenters - construction; the Thromde/ Dzongkhag engineers - approval and inspection.
(iii) Concept: the main living, dining, family room and the choeshom face south over the river with a large veranda and terrace for sitting and eating out; a courtyard and garden give Ms Tshering open space and grow with the family; the choeshom is placed in a quiet, respected position (e.g. top floor or south-east) with a clean approach; the four bedrooms with attached bathrooms are in the upper floors, with a guest bedroom with its own toilet for visiting relatives; the kitchen is next to the dining area with access to the garden. Design: a simple modern plan (open, bright, sliding doors) with traditional vernacular character - stone or rammed-earth base, timber rabsel windows, a pitched roof with wide eaves - so that Mr Sonam feels close to his village and the children have a modern interior. Ground floor footprint is kept within 400 m2.
(iv) Drawings: a site plan showing the 40 m x 25 m plot, setbacks, house footprint, access road, septic tank in the 5 m setback, garden, north point; plans of each floor with room sizes; a section through the stair and main rooms showing floor levels and roof; elevations (south and one more) showing traditional elements; stated scale (e.g. 1:100).
(v) Material specifications: RCC (or timber-laced load-bearing masonry) with seismic bands and a strong foundation on the slope; walls of stone or brick with insulation or rammed earth; timber windows and doors with double glazing; pitched roof with timber trusses, insulated and covered with CGI or shingles; flooring of timber or tiles; plumbing with septic tank and soak pit, rainwater harvesting and solar water heater.', null, '[{"point": "(i) Approach: client brief and needs, site visit and analysis (slope, sun, river view, access road, soil, services), regulation check (40% coverage, setbacks 3 m on three sides and 5 m on the septic tank side, 3 floors), concept, design development, approvals, construction drawings, estimates, tender, supervision, handover", "marks": 8}, {"point": "(ii) Expertise and stage: architect (all stages), structural/ civil engineer (design development to construction), geotechnical/ survey (early), MEP - electrical and plumbing/ sanitary engineers (design development), landscape designer, quantity surveyor (estimate and BOQ before tender), contractor/ site engineer (construction), environmental/ interior and, if needed, a traditional carpenter/ artisan", "marks": 8}, {"point": "(iii) Concept: calculation of coverage (40% of 1,000 m2 = 400 m2, maximum 3 floors); south orientation (river view, winter sun), guest/ relatives'' room, courtyard and garden for Ms Tshering, outdoor sitting/ dining space, choeshom in a quiet and respected position; bedrooms with attached toilets for four family members; blend of traditional vernacular elements (rabsel, pitched roof, stone/ rammed-earth base) with a modern open plan and large windows for the children", "marks": 12}, {"point": "(iv) Schematic drawings: site plan with north point, setbacks and septic tank, floor plans (3 floors max), at least one section and main elevations, in a stated scale, with dimensions", "marks": 12}, {"point": "(v) Material specifications: foundation and structure (RCC frame or load-bearing stone/ rammed earth with seismic bands), walls, insulation, timber for windows and doors, roofing (CGI/ shingles) with insulation, floors, plumbing, rainwater harvesting and septic tank; sustainability and cost", "marks": 10}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 50,
    5400, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Figure: plot label cut off in the PDF (''40mx2''); read as 40 m x 25 m from the text. Road direction should be checked."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Architecture", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2019-case2', 1, null, null, (select id from public.specialisations where code = 'architecture'), '/papers/me/tech3-arch-2019-site.png')
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 30.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 12.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 7.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In English bond brickwork, the courses are laid as', null, 'English bond alternates whole courses of stretchers and headers; Flemish bond alternates them within each course.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a header and a stretcher alternately in every course', false, 1), ('B', 'headers only', false, 2), ('C', 'stretchers only', false, 3), ('D', 'alternate courses of stretchers and headers', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which classical Greek order has volutes (scrolls) on its capital?', null, 'The Ionic capital has two spiral scrolls (volutes); the Doric capital is plain.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ionic', true, 1), ('B', 'Plain', false, 2), ('C', 'Doric', false, 3), ('D', 'Tuscan', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Bhutan, a chorten is a', null, 'A chorten is the Bhutanese form of the Buddhist stupa.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'fortress courtyard', false, 1), ('B', 'Buddhist stupa (a religious monument)', true, 2), ('C', 'farm storage building', false, 3), ('D', 'type of timber window', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One square metre is approximately equal to', null, '1 m = 3.281 ft, so 1 m² = 3.281² = 10.76 sq ft.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10.76 square feet', true, 1), ('B', '9.29 square feet', false, 2), ('C', '1.20 square feet', false, 3), ('D', '3.28 square feet', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The unit of illuminance is the', null, 'Illuminance (light falling on a surface) is measured in lux = lumen per square metre.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'lux', true, 1), ('B', 'lumen', false, 2), ('C', 'candela', false, 3), ('D', 'watt', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For a simply supported beam carrying a uniformly distributed load, the shear force is zero at', null, 'By symmetry the shear force changes sign at midspan, where the bending moment is maximum.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the quarter span', false, 1), ('B', 'the supports', false, 2), ('C', 'nowhere along the beam', false, 3), ('D', 'midspan', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The stack effect ventilates a building because', null, 'Buoyancy of warm air drives air out at the top and draws replacement air in at the bottom.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'warm air rises and leaves through high openings, drawing cooler air in through low openings', true, 1), ('B', 'air is pumped by the foundation', false, 2), ('C', 'wind pressure is always highest at the roof', false, 3), ('D', 'cold air rises and leaves through low openings', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When quicklime is mixed with water to form slaked lime, the process is called', null, 'Slaking is the reaction of quicklime (CaO) with water to form calcium hydroxide, giving off heat.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'curing', false, 1), ('B', 'seasoning', false, 2), ('C', 'hydration of gypsum', false, 3), ('D', 'slaking', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main purpose of a trap (water seal) in a drainage fitting is to', null, 'The water in the trap forms a seal that blocks sewer gas.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'filter solid waste', false, 1), ('B', 'reduce water pressure', false, 2), ('C', 'prevent foul gases from the drain entering the building', true, 3), ('D', 'increase the flow rate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A fire involving burning wood, paper and cloth is classified as', null, 'Class A fires are ordinary solid combustibles; Class B are flammable liquids.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Class B', false, 1), ('B', 'Class A', true, 2), ('C', 'Class D', false, 3), ('D', 'Class C', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Great Stupa at Sanchi in India is associated with', null, 'The Great Stupa at Sanchi is a Buddhist monument, built under Emperor Ashoka in the 3rd century BC.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Islam', false, 1), ('B', 'Jainism', false, 2), ('C', 'Buddhism', true, 3), ('D', 'Christianity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Bauhaus school of design and architecture was founded in 1919 by', null, 'Walter Gropius founded the Bauhaus in Weimar, Germany, in 1919.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Le Corbusier', false, 1), ('B', 'Antoni Gaudi', false, 2), ('C', 'Walter Gropius', true, 3), ('D', 'Frank Lloyd Wright', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A drawing that shows the building as if cut by a vertical plane is called a', null, 'A section shows the interior as if the building were cut through by a vertical plane; a plan is a horizontal cut.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'perspective', false, 1), ('B', 'plan', false, 2), ('C', 'site plan', false, 3), ('D', 'section', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N13';
commit;

-- ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'aeronautical-engineering', 'Aeronautical Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'aeronautical-engineering') is null then raise exception 'unknown specialisation aeronautical-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'International organisation which defines the protocols of investigation of air accidents is', null, 'ICAO sets the standards for aircraft accident and incident investigation (Annex 13).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Intergovernmental Court of Atomic Operation', false, 1), ('B', 'International Civil Aviation Organisation', true, 2), ('C', 'International Court of Aviation Operation', false, 3), ('D', 'International Court of Atomic Operation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An aerofoil section is designed to produce lift resulting from a difference in the', null, 'Lift comes from higher pressure below the aerofoil and lower pressure above it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'vacuum below the surface and greater air pressure above the surface.', false, 1), ('B', 'negative air pressure below and a vacuum above the surface.', false, 2), ('C', 'higher air pressure at the leading edge than at the trailing edge.', false, 3), ('D', 'higher air pressure below the surface and lower air pressure above the surface.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The prefix pico is used for', null, 'pico = 10⁻¹².', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10⁻⁶', false, 1), ('B', '10⁻⁹', false, 2), ('C', '10⁻¹²', true, 3), ('D', '10⁻¹⁵', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The point of minimum area in jet of flow is called', null, 'The vena contracta is the section of minimum area (and maximum velocity) in a jet.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Expansion point', false, 1), ('B', 'None of above', false, 2), ('C', 'Jet point', false, 3), ('D', 'Vena contracta', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The device that converts pressure into an electrical output is', null, 'A pressure transducer converts pressure into an electrical signal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pressure transducer', true, 1), ('B', 'U-tube manometer', false, 2), ('C', 'aneroid barometer', false, 3), ('D', 'Bourdon tube', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The failure of material under cyclic loading is called', null, 'Failure under repeated (cyclic) loading is fatigue.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fatigue', true, 1), ('B', 'Creep', false, 2), ('C', 'Yielding', false, 3), ('D', 'Deterioration', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A reversed-biased PN junction has', null, 'Reverse bias widens the depletion layer; only a tiny leakage current flows.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a net electron current.', false, 1), ('B', 'a net hole current.', false, 2), ('C', 'a very narrow depletion layer.', false, 3), ('D', 'almost zero current.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following examples suits the definition of an aircraft?', null, 'An aircraft is supported in the atmosphere by the reactions of the air: aeroplanes, helicopters, airships and gliders.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Aeroplane, helicopter, rocket and spacecraft', false, 1), ('B', 'Aeroplane and spacecraft', false, 2), ('C', 'Aeroplane, helicopter, missile and rocket', false, 3), ('D', 'Aeroplane, helicopters, airship and glider', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'With regard to aircraft maintenance, what does the term MAINTENANCE mean?', null, 'ICAO definition: overhaul, repair, inspection, replacement, modification or defect rectification, alone or in combination.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Carrying out periodic aircraft checks as per the maintenance manual.', false, 1), ('B', 'Doing repair, inspection and replacement of aircraft at maintenance organisation.', false, 2), ('C', 'Any one or combination of overhaul, repair, inspection, replacement, modification or defect rectification of an aircraft or component.', true, 3), ('D', 'Rectification of the aircraft defects when occurs.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The preferred method of charging a Ni-Cd battery is', null, 'Ni-Cd batteries are preferably charged at constant current; constant-voltage charging risks thermal runaway.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Constant voltage', false, 1), ('B', 'Varying power', false, 2), ('C', 'Constant power', false, 3), ('D', 'Constant current', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The resistance, or skin friction, due to the viscosity of the air as it passes along the surface of a wing is a type of', null, 'Skin friction drag is a form of parasite drag.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Form drag', false, 1), ('B', 'Interference drag', false, 2), ('C', 'Parasite drag', true, 3), ('D', 'Induced drag', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following Binary numbers is equivalent to decimal number 54?', null, '54 = 32 + 16 + 4 + 2 = 110110₂.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '111000', false, 1), ('B', '110010', false, 2), ('C', '110110', true, 3), ('D', '101110', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What type loads cause the most rivet failure?', null, 'Rivets are designed to carry shear; most rivet failures are shear failures.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Shear', true, 1), ('B', 'Torsion', false, 2), ('C', 'Tension', false, 3), ('D', 'Bearing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A wing which is inclined downwards from root to tip is said to have', null, 'A wing sloping down from root to tip has anhedral.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Taper', false, 1), ('B', 'Anhedral', true, 2), ('C', 'Washout', false, 3), ('D', 'Sweep', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A box contains 20 balls. In how many ways can 8 balls be selected if each ball can be repeated any number of times?', null, 'Selection with repetition: C(n + r − 1, r) = C(27, 8).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '²⁰C₈', false, 1), ('B', '²⁷C₇', false, 2), ('C', '²⁰C₇', false, 3), ('D', '²⁷C₈', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which statement is TRUE concerning the depicted logic gate below?', null, 'The figure is an OR gate: any input at 1 gives an output of 1.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), '/papers/me/tech3-aero-2021-or-gate.png')
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Any inputs being 1 will produce 1 output', true, 1), ('B', 'All input must be 0 to produce 1 output', false, 2), ('C', 'Any input being 1 will produce a 0 output', false, 3), ('D', 'All input must be 1 to produce 1 output', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Working drawing may be divided into three classes. They are', null, 'Working drawings: detail, assembly and installation drawings.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'title drawings, pictorial drawings, and assembly drawing.', false, 1), ('B', 'detail drawings, assembly drawings, and installation drawings.', true, 2), ('C', 'detail drawings, orthographic projection drawings, pictorial drawings.', false, 3), ('D', 'title drawings, installation drawings, and assembly drawings.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The useful load of an aircraft consists of the', null, 'Useful load = crew, usable fuel, passengers and cargo.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Crew, passengers, usable fuel, oil, cargo, and fixed equipment.', false, 1), ('B', 'Crew, usable fuel, oil, and fixed equipment.', false, 2), ('C', 'Crew, usable fuel, passengers, and cargo.', true, 3), ('D', 'Crew, passenger, baggage, and fixed equipment.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An airplane is flying at standard sea level. The measurement obtained from a Pitot tube mounted on the wing tip reads 2190 lb/ft². What is the velocity of the airplane?', null, 'p₀ − p = 2190 − 2116 = 74 lb/ft² = ½(0.002377)V² → V ≈ 249 ft/s ≈ 250 ft/s.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '250 ft/s', true, 1), ('B', '450 ft/s', false, 2), ('C', '150 ft/s', false, 3), ('D', '350 ft/s', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Why are the modern aircraft wings fitted with winglets?', null, 'Winglets weaken the wing-tip vortices and so reduce induced drag (they do not eliminate the vortices).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'To increase lift.', false, 1), ('B', 'To decrease drag.', true, 2), ('C', 'To eliminate vortices.', false, 3), ('D', 'To increase wing surface area.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Icing conditions may be encountered in the atmosphere when', null, 'Icing needs visible moisture/high humidity and temperatures at or below freezing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'pressure is high and humidity falls.', false, 1), ('B', 'relative humidity is high and temperature is low.', true, 2), ('C', 'relative pressure is high and temperature is high.', false, 3), ('D', 'relative humidity is low and temperature rises.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The statement, “Pressure plus Kinetic energy is constant”, refers to the', null, 'Bernoulli: static pressure plus dynamic pressure (kinetic energy) is constant along a streamline.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bernoulli’s theorem.', true, 1), ('B', 'Principle of continuity.', false, 2), ('C', 'Magnus effect.', false, 3), ('D', 'Newton’s second law of motion.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A motion consisting of a combined rolling and yawing oscillation in an aircraft is known as', null, 'Dutch roll is a coupled rolling and yawing oscillation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sideslip', false, 1), ('B', 'Dihedral', false, 2), ('C', 'Anhedral', false, 3), ('D', 'Dutch roll', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The stalling speed of an aeroplane is most affected by', null, 'Stall speed varies with the square root of weight (load factor); IAS stall speed hardly changes with altitude.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'changes in air density.', false, 1), ('B', 'variations in aeroplane flight altitude.', false, 2), ('C', 'variations in aeroplane loading.', true, 3), ('D', 'changes in pitch attitude.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The working fluid of the Gas Turbine Engine is', null, 'Air is the working fluid of a gas turbine engine.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pneumatic fluid', false, 1), ('B', 'Hydraulic fluid', false, 2), ('C', 'Air', true, 3), ('D', 'Fuel', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The International Civil Aviation Organisation (ICAO) annex relevant to Aircraft Registration is', null, 'ICAO Annex 7: Aircraft Nationality and Registration Marks.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Annex 7', true, 1), ('B', 'Annex 6', false, 2), ('C', 'Annex 8', false, 3), ('D', 'Annex 1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on safety and aerofoils:

a) What are the four components of a Safety Management System? (1 mark)', 'a) ICAO''s four components of an SMS: (1) safety policy and objectives; (2) safety risk management (hazard identification and risk assessment/mitigation); (3) safety assurance (performance monitoring, management of change, continuous improvement); (4) safety promotion (training and safety communication).', null, '[{"point": "Safety policy and objectives; safety risk management; safety assurance; safety promotion", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2021-s1', 1, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on safety and aerofoils:

b) What is meant by the centre of pressure of an aerofoil? (1 mark)', 'b) The centre of pressure is the point on the chord line through which the resultant aerodynamic force (lift and drag) acts, so the pitching moment about it is zero. It moves forward as the angle of attack increases (on a cambered aerofoil).', null, '[{"point": "Point on the chord through which the resultant aerodynamic force acts (moment about it is zero)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2021-s1', 2, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on safety and aerofoils:

c) What is aspect ratio and what is its significance? (3 marks)', 'c) Aspect ratio is the ratio of the wing span to the mean chord, AR = b/c = b²/S. Significance: induced drag is CDi = CL²/(πeAR), so a high aspect ratio (gliders, airliners) gives lower induced drag, a better lift-to-drag ratio, longer range and better glide. But long thin wings are heavier, have larger bending moments and roll more slowly, so fighters and high-speed aircraft use low aspect ratios.', null, '[{"point": "AR = b²/S (span/mean chord)", "marks": 1}, {"point": "High AR lowers induced drag (CDi = CL²/πeAR), better L/D, range and glide", "marks": 1}, {"point": "Trade-offs: higher wing weight/bending, lower roll rate; low AR for manoeuvrability/high speed", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2021-s1', 3, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on flight:

a) Explain stall and what are the factors affecting stall? (2 marks)', 'a) A stall happens when the wing exceeds its critical (stalling) angle of attack, about 15-18°: the airflow separates from the upper surface, lift falls sharply and drag rises. Factors: angle of attack (the direct cause), weight and load factor (turns, pull-ups raise the stall speed), flap/slat configuration, centre of gravity position, ice, frost or dirt on the wing, air density/altitude (true airspeed), power and slipstream, and wing design (twist, sweep).', null, '[{"point": "Stall: above the critical angle of attack the flow separates from the upper surface, lift drops sharply", "marks": 1}, {"point": "Factors: angle of attack, weight/load factor, configuration (flaps), CG, ice/contamination, density, power", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2021-s2', 1, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on flight:

b) What are the six degrees of freedom of an aeroplane? (1 mark)', 'b) Three translations along the longitudinal, lateral and vertical axes (surge, sway, heave) and three rotations about them: roll, pitch and yaw.', null, '[{"point": "Three translations (forward, sideways, vertical) and three rotations (roll, pitch, yaw)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2021-s2', 2, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on flight:

c) What is the meaning of (i) subsonic and (ii) supersonic speeds? (2 marks)', 'c) (i) Subsonic: flight speed below the local speed of sound, Mach number less than 1 (in practice below about M 0.8, with no shock waves anywhere in the flow). (ii) Supersonic: flight speed greater than the speed of sound, M > 1 (up to about 5), where shock waves and expansion waves form.', null, '[{"point": "(i) Subsonic: speed below the speed of sound, M < 1 (everywhere in the flow, about M < 0.8)", "marks": 1}, {"point": "(ii) Supersonic: speed above the speed of sound, M > 1 (shock waves form)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2021-s2', 3, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on airworthiness and propellers:

a) What is meant by airworthiness of an aircraft? What makes an aircraft airworthy? Who is responsible for aircraft airworthiness? (3 marks)', 'a) Airworthiness is the state of an aircraft being fit for safe flight. An aircraft is airworthy when (1) it conforms to its approved type design (type certificate, approved modifications and repairs, ADs complied with) and (2) it is in a condition for safe operation (maintained, inspected and certified, defects rectified). The owner/operator is responsible for the continuing airworthiness of its aircraft (through its continuing airworthiness management and approved maintenance organisation, with licensed engineers certifying release to service); the pilot-in-command checks it before flight, and the civil aviation authority issues the certificate of airworthiness and oversees compliance.', null, '[{"point": "Airworthiness: aircraft fit for safe flight", "marks": 1}, {"point": "Airworthy: conforms to its type design (TC) and is in a condition for safe operation", "marks": 1}, {"point": "Responsibility: owner/operator (and its CAMO/AMO, certifying engineers); the authority oversees", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2021-s3', 1, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on airworthiness and propellers:

b) Why is the tip speed an important factor in propeller design? (2 marks)', 'b) The blade tip moves fastest - its helical speed combines rotation and forward speed. If it approaches the speed of sound, shock waves form at the tips, causing a large loss of thrust and efficiency, high noise and vibration and blade stresses. So the designer limits the tip Mach number (about 0.85), which sets the maximum diameter and RPM and may need a reduction gearbox or more, shorter blades.', null, '[{"point": "Tip speed (rotational + forward) is highest at the tip; near sonic speed shock waves form", "marks": 1}, {"point": "Loss of efficiency, high noise and vibration: limits diameter and RPM (tip Mach kept below about 0.85)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2021-s3', 2, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on forces, engines and high-speed flow:

a) What are the four forces acting on an aircraft in straight, level and unaccelerated flight? Briefly explain each of them. (3 marks)', 'a) Lift acts upward, perpendicular to the relative airflow, produced mainly by the wing; in level flight lift = weight. Weight acts vertically downward through the centre of gravity (mass × g). Thrust acts forward, produced by the engine or propeller. Drag acts rearward, parallel to the relative airflow, resisting motion (parasite + induced drag); in unaccelerated flight thrust = drag.', null, '[{"point": "Lift (up, from the wing, = weight) and weight (down, through CG)", "marks": 1.5}, {"point": "Thrust (forward, from engine/propeller, = drag) and drag (rearward, resists motion)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2021-s4', 1, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on forces, engines and high-speed flow:

b) Why is a turbine combustion chamber supplied with air very much in excess of what is needed to burn the fuel? (1 mark)', 'b) Only about 20-30% of the air (primary air) is used to burn the fuel near stoichiometric ratio. The large excess (secondary and dilution air) cools the combustion liner and mixes with the hot gases to bring their temperature down to a level the turbine blades and nozzle guide vanes can withstand.', null, '[{"point": "Only about a quarter of the air burns the fuel; the rest cools the liner and dilutes the gases to a temperature the turbine can stand", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2021-s4', 2, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on forces, engines and high-speed flow:

c) On what part of a wing does a shock wave first form? (1 mark)', 'c) On the upper surface of the wing, near the point of maximum thickness (maximum local velocity), once the free-stream Mach number exceeds the critical Mach number.', null, '[{"point": "On the upper surface, near the point of maximum thickness/curvature where the local flow first reaches Mach 1", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2021-s4', 3, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Complacency and non-adherence to the binding regulations could have a devastating impact in any organisation if not treated from the very outset. In the aviation industry there can be no room for complacency when the safety of the passengers is at stake. It is critical for the Civil Aviation Authority safety officer to use sound knowledge and judgement to prevent such non-compliance and so avoid any mishap.
In relation to the above, an incident occurred with ABC Airline. On 13 March 2015, an Airworthiness Directive (AD) was issued for the Airbus A320 fleet, mandating a special inspection of the flight controls. The due date for the AD was on or before 30 December 2015.
ABC Airline has five A320s in its fleet. The airline did not carry out the AD as mandated and continued to operate beyond the deadline.

Question 1: What is an Airworthiness Directive and who issues such directives? Why is it crucial to comply? (10 marks)', 'An Airworthiness Directive is a legally enforceable notice issued when an unsafe condition is found in an aircraft, engine, propeller or appliance type and is likely to exist in others of the same design. It states the affected models/serial numbers, the action required (inspection, repair, modification, part replacement or operating limitation) and the compliance time (by date, flight hours or cycles; one-time or repetitive).
It is issued by the airworthiness authority of the state of design - for the Airbus A320 that is EASA (the FAA issues them for US designs) - and the civil aviation authority of the state of registry (here the CAA) adopts it or issues its own, making it binding on operators of its registered aircraft.
Compliance is crucial because an AD addresses a known unsafe condition; an aircraft with an overdue AD does not conform to its type design and is not airworthy, so its certificate of airworthiness is effectively invalid and flights are illegal and uninsured. Here the AD concerns the flight controls: a missed defect could lead to loss of control and a catastrophic accident.', null, '[{"point": "Definition: legally enforceable rule/notice to correct an unsafe condition in an aircraft, engine, propeller or appliance - inspection, repair, modification, limits, compliance time", "marks": 4}, {"point": "Issued by the state of design authority (e.g. EASA for Airbus, FAA) and adopted/issued by the state of registry''s CAA", "marks": 3}, {"point": "Compliance is mandatory: aircraft not airworthy otherwise; prevents accidents from a known unsafe condition; legal requirement for the C of A", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2021-case1', 1, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Complacency and non-adherence to the binding regulations could have a devastating impact in any organisation if not treated from the very outset. In the aviation industry there can be no room for complacency when the safety of the passengers is at stake. It is critical for the Civil Aviation Authority safety officer to use sound knowledge and judgement to prevent such non-compliance and so avoid any mishap.
In relation to the above, an incident occurred with ABC Airline. On 13 March 2015, an Airworthiness Directive (AD) was issued for the Airbus A320 fleet, mandating a special inspection of the flight controls. The due date for the AD was on or before 30 December 2015.
ABC Airline has five A320s in its fleet. The airline did not carry out the AD as mandated and continued to operate beyond the deadline.

Question 2: What would be the consequences associated with such non-compliance? How can such non-compliances be mitigated in future? (10 marks)', 'Consequences: the five A320s flew with an unaddressed unsafe condition in the flight controls, risking jammed or failed controls and loss of the aircraft and lives. Legally the aircraft were not airworthy after 30 December 2015: every flight broke the regulations and the insurance could be void. The CAA would ground the fleet until the AD is done, and could fine the airline, suspend or revoke its Air Operator Certificate and maintenance approvals, and act against the accountable manager and certifying staff. The airline faces flight cancellations, cost, loss of reputation and passenger trust, and possible foreign restrictions.
Mitigation: a reliable AD tracking system (maintenance information software) linked to the continuing airworthiness management organisation, with alerts well before due dates; regular review of new ADs by planning and engineering; independent quality audits; CAA surveillance and audits of AD status; training of planning and engineering staff; clear accountability of the accountable manager and post holders; an SMS and just culture that encourage reporting of overdue tasks; and a rule that no aircraft is released with an overdue AD.', null, '[{"point": "Consequences: unsafe aircraft, risk of flight-control failure/accident; aircraft unairworthy, illegal flights, insurance void", "marks": 3}, {"point": "Regulatory action: grounding, suspension/revocation of AOC or approvals, penalties; reputational and financial loss", "marks": 2}, {"point": "Mitigation: AD tracking system (software), CAMO planning, independent quality audits, CAA oversight/surveillance", "marks": 3}, {"point": "Mitigation: training, just/safety culture and reporting, management accountability, SMS hazard review", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2021-case1', 2, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Complacency and non-adherence to the binding regulations could have a devastating impact in any organisation if not treated from the very outset. In the aviation industry there can be no room for complacency when the safety of the passengers is at stake. It is critical for the Civil Aviation Authority safety officer to use sound knowledge and judgement to prevent such non-compliance and so avoid any mishap.
In relation to the above, an incident occurred with ABC Airline. On 13 March 2015, an Airworthiness Directive (AD) was issued for the Airbus A320 fleet, mandating a special inspection of the flight controls. The due date for the AD was on or before 30 December 2015.
ABC Airline has five A320s in its fleet. The airline did not carry out the AD as mandated and continued to operate beyond the deadline.

Question 3: List down the probable causes of the non-compliance. (10 marks)', 'Probable causes: (1) no effective AD tracking or maintenance planning system - the AD was not recorded or its due date was missed; (2) the AD was not received or not distributed to engineering (poor document control); (3) misinterpretation of applicability or compliance time; (4) commercial and schedule pressure - aircraft could not be taken out of service, so the work was deferred; (5) lack of spare parts, tools, data or qualified manpower to do the inspection; (6) cost-cutting; (7) complacency and normalisation of deviance ("nothing has happened so far"); (8) lack of training and competence of planning and quality staff; (9) poor communication and handover between departments or with the contracted maintenance organisation; (10) weak internal quality audits and inadequate regulatory oversight; (11) poor safety culture and lack of management commitment.', null, '[{"point": "Organisational: weak continuing airworthiness management/ AD tracking, no planning system", "marks": 3}, {"point": "Commercial pressure: schedule, aircraft not available, cost, parts/tools/manpower shortage", "marks": 3}, {"point": "Human factors: complacency, lack of knowledge/training, communication failure, ADs not received or misread", "marks": 2}, {"point": "Oversight: weak quality system and CAA surveillance, poor safety culture/ management commitment", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2021-case1', 3, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Complacency and non-adherence to the binding regulations could have a devastating impact in any organisation if not treated from the very outset. In the aviation industry there can be no room for complacency when the safety of the passengers is at stake. It is critical for the Civil Aviation Authority safety officer to use sound knowledge and judgement to prevent such non-compliance and so avoid any mishap.
In relation to the above, an incident occurred with ABC Airline. On 13 March 2015, an Airworthiness Directive (AD) was issued for the Airbus A320 fleet, mandating a special inspection of the flight controls. The due date for the AD was on or before 30 December 2015.
ABC Airline has five A320s in its fleet. The airline did not carry out the AD as mandated and continued to operate beyond the deadline.

Question 4: What are the primary and secondary flight controls? Briefly describe the function of each flight control. (10 marks)', 'Primary flight controls give control of the aircraft about its three axes: ailerons (outer trailing edge of the wings, moving differentially) control roll about the longitudinal axis; the elevator (on the horizontal tail) controls pitch about the lateral axis; the rudder (on the fin) controls yaw about the vertical axis and is used for coordinated turns and engine-out.
Secondary flight controls change the wing''s characteristics or relieve control forces: trailing-edge flaps and leading-edge slats increase camber/lift so the aircraft can fly slower for take-off and landing; spoilers and speed brakes reduce lift and increase drag for descent and lift dumping after landing, and help the ailerons in roll (on the A320 roll spoilers); trim tabs and the trimmable horizontal stabiliser remove steady control forces so the aircraft holds its attitude.', null, '[{"point": "Primary: ailerons - roll about the longitudinal axis", "marks": 2}, {"point": "Primary: elevator (or stabilator) - pitch about the lateral axis", "marks": 2}, {"point": "Primary: rudder - yaw about the vertical axis", "marks": 2}, {"point": "Secondary: flaps and slats - more lift/lower stall speed for take-off and landing", "marks": 2}, {"point": "Secondary: spoilers/speed brakes (lift dumping, roll assistance) and trim (tabs/ trimmable stabiliser) relieve control forces", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2021-case1', 4, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Complacency and non-adherence to the binding regulations could have a devastating impact in any organisation if not treated from the very outset. In the aviation industry there can be no room for complacency when the safety of the passengers is at stake. It is critical for the Civil Aviation Authority safety officer to use sound knowledge and judgement to prevent such non-compliance and so avoid any mishap.
In relation to the above, an incident occurred with ABC Airline. On 13 March 2015, an Airworthiness Directive (AD) was issued for the Airbus A320 fleet, mandating a special inspection of the flight controls. The due date for the AD was on or before 30 December 2015.
ABC Airline has five A320s in its fleet. The airline did not carry out the AD as mandated and continued to operate beyond the deadline.

Question 5: Explain the following error models: (i) the PEAR model [5 marks]; (ii) James Reason''s ''Swiss cheese'' model [5 marks]. (10 marks)', '(i) PEAR is a human-factors model used in aviation maintenance (FAA). P - People who do the work: their physical size and strength, physiological state (fatigue, health), psychological factors (workload, stress) and psychosocial relations. E - Environment: the physical environment (weather, light, noise, hangar or ramp) and the organisational environment (culture, supervision, communication, pressure). A - Actions: the tasks people perform, the steps, procedures, information and skills needed (job task analysis). R - Resources needed to do the job safely: tools, equipment, spare parts, technical data, manpower, training and time. Matching the four elements reduces maintenance errors.
(ii) Reason''s Swiss cheese model shows an organisation''s defences as slices of cheese - organisational influences, unsafe supervision, preconditions for unsafe acts, and unsafe acts. Each slice has holes: active failures (errors and violations by front-line staff, short-lived) and latent conditions (poor decisions, procedures, training, resources, hidden for a long time). An accident happens only when the holes in all layers line up, letting a hazard pass through all defences. In this case the missed AD shows latent conditions (weak tracking, pressure, oversight). Prevention means finding and closing the holes in the system, not just blaming the last person.', null, '[{"point": "(i) PEAR: People (physical, physiological, psychological, psychosocial)", "marks": 2}, {"point": "(i) Environment (physical and organisational), Actions (tasks, procedures), Resources (tools, data, manpower)", "marks": 3}, {"point": "(ii) Layers of defence (organisation, supervision, preconditions, unsafe acts) each have holes", "marks": 2}, {"point": "(ii) Active failures and latent conditions; accident when holes line up; fix the system, not only the person", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2021-case1', 5, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The Covid-19 pandemic has tremendously impacted the global economy, especially the aviation and tourism industries. As most of the country''s economy relies upon tourism, the only way possible to open tourism is by resuming commercial air transportation. However, to do so, the aircraft owner has to make its aircraft airworthy, as most of the airline''s fleet was in parking and storage mode due to the Covid-19 pandemic.
With the lack of capable aircraft maintenance organisations in the country, the airline is facing challenges to accomplish the aircraft maintenance checks on time. The option of outsourcing the maintenance checks to foreign aircraft maintenance organisations seems even more daunting due to the financial cost and Covid-19 restrictions.
Write a proposal to tackle and mitigate the above problems. Your proposal should include the following, besides others:

Question 1: What is aircraft maintenance? Define the types of aircraft maintenance. (5 marks)', 'Aircraft maintenance is the performance of tasks needed to ensure the continuing airworthiness of an aircraft or component: any one or combination of overhaul, repair, inspection, replacement, modification or defect rectification.
Types: (1) scheduled (preventive) maintenance done at set intervals - daily/pre-flight and transit line checks, A-checks and heavy C/D checks, hard-time component replacement; (2) unscheduled (corrective) maintenance to rectify defects found in service or after events such as bird strikes or hard landings; (3) on-condition maintenance - parts inspected and replaced only when they fail a standard; (4) condition monitoring/predictive maintenance using trend data. Maintenance can also be split into line maintenance and base (hangar) maintenance.', null, '[{"point": "Definition: tasks to keep/restore an aircraft to an airworthy condition - overhaul, repair, inspection, replacement, modification, defect rectification", "marks": 2}, {"point": "Types: scheduled/preventive (line checks, A/C checks, hard time), unscheduled/corrective, on-condition and condition-monitoring (predictive)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2021-case2', 1, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The Covid-19 pandemic has tremendously impacted the global economy, especially the aviation and tourism industries. As most of the country''s economy relies upon tourism, the only way possible to open tourism is by resuming commercial air transportation. However, to do so, the aircraft owner has to make its aircraft airworthy, as most of the airline''s fleet was in parking and storage mode due to the Covid-19 pandemic.
With the lack of capable aircraft maintenance organisations in the country, the airline is facing challenges to accomplish the aircraft maintenance checks on time. The option of outsourcing the maintenance checks to foreign aircraft maintenance organisations seems even more daunting due to the financial cost and Covid-19 restrictions.
Write a proposal to tackle and mitigate the above problems. Your proposal should include the following, besides others:

Question 2: What is an aircraft maintenance organisation? What are the requirements for an aircraft maintenance organisation? (5 marks)', 'An aircraft maintenance organisation (AMO) is an organisation approved by the civil aviation authority (for example under Part-145 type rules) to perform maintenance on aircraft or components within its approved scope and to issue certificates of release to service.
Requirements: a maintenance organisation exposition describing its procedures and scope; an accountable manager and nominated post holders; sufficient qualified and licensed certifying staff with type and recurrent training; suitable hangars, workshops and stores; calibrated tools and equipment; current approved maintenance data; control of parts and materials; an independent quality system and a safety management system; occurrence reporting; and proper maintenance records.', null, '[{"point": "AMO: organisation approved by the authority to perform maintenance and certify release to service", "marks": 2}, {"point": "Requirements: approved exposition (MOE), accountable manager/post holders, licensed certifying staff, facilities, tools, data, quality system, records, SMS", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2021-case2', 2, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The Covid-19 pandemic has tremendously impacted the global economy, especially the aviation and tourism industries. As most of the country''s economy relies upon tourism, the only way possible to open tourism is by resuming commercial air transportation. However, to do so, the aircraft owner has to make its aircraft airworthy, as most of the airline''s fleet was in parking and storage mode due to the Covid-19 pandemic.
With the lack of capable aircraft maintenance organisations in the country, the airline is facing challenges to accomplish the aircraft maintenance checks on time. The option of outsourcing the maintenance checks to foreign aircraft maintenance organisations seems even more daunting due to the financial cost and Covid-19 restrictions.
Write a proposal to tackle and mitigate the above problems. Your proposal should include the following, besides others:

Question 3: Give recommendations on how to resume normal commercial operations amidst the Covid-19 pandemic in the interest of restoring the country''s tourism and economy. (10 marks)', '1. Make the fleet airworthy first: follow the manufacturer''s return-to-service procedures for stored aircraft, complete overdue checks, ADs and component replacements, and fly check flights where required.
2. Prepare the people: refresher and recency training for pilots (simulator), engineers and cabin crew; health checks and vaccination of staff.
3. Health and safety measures following ICAO''s Council Aviation Recovery Task Force (CART) guidance, WHO advice and national protocols: pre-travel testing or vaccination certificates, masks, temperature screening, contactless check-in, cleaning and disinfection of aircraft, HEPA filtration, managed boarding and passenger locator forms for contact tracing.
4. Phased restart: start with essential, repatriation and cargo flights, then travel bubbles with low-risk countries, adding routes as demand returns; flexible tickets to build confidence.
5. Coordination: joint planning with the civil aviation authority, health ministry, tourism council, airports and immigration, and use of any regulatory relief (exemptions, extensions) approved by the CAA without reducing safety.
6. Finance: seek government support (loans, fee relief), cut costs and use cargo to earn revenue; clear communication to passengers and tour operators.', null, '[{"point": "Return the stored fleet to service per manufacturer''s de-storage programme, test flights, crew recency/ refresher training", "marks": 3}, {"point": "Health measures: follow WHO/ICAO CART guidance and national protocols - testing/vaccination, masks, cleaning, HEPA, distancing, contact tracing, quarantine rules", "marks": 3}, {"point": "Phased restart of routes (travel bubbles, essential/charter flights), demand and financial plans, government support", "marks": 2}, {"point": "Coordinate with CAA, health and tourism authorities, airports; communicate to passengers to rebuild confidence", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2021-case2', 3, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The Covid-19 pandemic has tremendously impacted the global economy, especially the aviation and tourism industries. As most of the country''s economy relies upon tourism, the only way possible to open tourism is by resuming commercial air transportation. However, to do so, the aircraft owner has to make its aircraft airworthy, as most of the airline''s fleet was in parking and storage mode due to the Covid-19 pandemic.
With the lack of capable aircraft maintenance organisations in the country, the airline is facing challenges to accomplish the aircraft maintenance checks on time. The option of outsourcing the maintenance checks to foreign aircraft maintenance organisations seems even more daunting due to the financial cost and Covid-19 restrictions.
Write a proposal to tackle and mitigate the above problems. Your proposal should include the following, besides others:

Question 4: How shall the airline operator ensure the continued airworthiness of the grounded fleet during the Covid-19 pandemic? (5 marks)', 'Put each aircraft into an approved parking or storage programme from the manufacturer (Airbus/ATR maintenance planning data): fit covers and blanks on engines, probes and openings; preserve engines and fuel systems; move or rotate the aircraft to avoid tyre flat spots; keep batteries and hydraulic/fuel systems serviced; use desiccant and check for corrosion, birds, insects and water; run periodic (weekly/fortnightly) checks and system operations. Keep tracking calendar-limited tasks, ADs, life-limited parts and certificate validity, and keep records. Before flight, complete the manufacturer''s return-to-service programme and any checks agreed with the CAA.', null, '[{"point": "Follow manufacturer''s parking/storage programme: preservation tasks (covers, engines, tyre rotation, fuel/hydraulic, desiccant), periodic checks", "marks": 3}, {"point": "Track calendar-limited items, ADs, component lives and certificates; records; de-storage (return-to-service) programme approved with CAA", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2021-case2', 4, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The Covid-19 pandemic has tremendously impacted the global economy, especially the aviation and tourism industries. As most of the country''s economy relies upon tourism, the only way possible to open tourism is by resuming commercial air transportation. However, to do so, the aircraft owner has to make its aircraft airworthy, as most of the airline''s fleet was in parking and storage mode due to the Covid-19 pandemic.
With the lack of capable aircraft maintenance organisations in the country, the airline is facing challenges to accomplish the aircraft maintenance checks on time. The option of outsourcing the maintenance checks to foreign aircraft maintenance organisations seems even more daunting due to the financial cost and Covid-19 restrictions.
Write a proposal to tackle and mitigate the above problems. Your proposal should include the following, besides others:

Question 5: What would be the consequences if the airline resumed commercial operations immediately in the interest of restoring the company''s business? (10 marks)', 'Safety risks: aircraft hurried back without full de-storage may have blocked pitot/static ports (insect nests), contaminated fuel, corroded parts, flat-spotted tyres, dead batteries, overdue inspections and ADs - leading to unreliable airspeed, engine problems and accidents; several real incidents after the 2020 storage period were of this kind. Human factors: pilots and engineers who have not flown or worked for months lose recency and skills, increasing errors.
Health risks: without proper measures the virus can spread among passengers and crew, leading to outbreaks, crew quarantine, cancelled flights and loss of public trust.
Regulatory and business: the CAA may ground aircraft and fine or suspend the airline; low demand and travel restrictions can mean flights run at a loss; any accident or outbreak would damage the airline''s and the country''s reputation and set back tourism further.', null, '[{"point": "Safety: aircraft not properly de-stored (blocked pitot/static, fuel contamination, corrosion, overdue checks) - incidents/accidents", "marks": 3}, {"point": "Crew/engineers out of recency, skills fade, fatigue - human error", "marks": 2}, {"point": "Health: spread of Covid-19 among passengers and crew, quarantine, loss of trust", "marks": 2}, {"point": "Regulatory, financial and reputational: groundings, penalties, low demand/losses, damage to tourism", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2021-case2', 5, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The Covid-19 pandemic has tremendously impacted the global economy, especially the aviation and tourism industries. As most of the country''s economy relies upon tourism, the only way possible to open tourism is by resuming commercial air transportation. However, to do so, the aircraft owner has to make its aircraft airworthy, as most of the airline''s fleet was in parking and storage mode due to the Covid-19 pandemic.
With the lack of capable aircraft maintenance organisations in the country, the airline is facing challenges to accomplish the aircraft maintenance checks on time. The option of outsourcing the maintenance checks to foreign aircraft maintenance organisations seems even more daunting due to the financial cost and Covid-19 restrictions.
Write a proposal to tackle and mitigate the above problems. Your proposal should include the following, besides others:

Question 6: How could the company''s aircraft maintenance facilities be improved to avoid such circumstances in the future? (10 marks)', '1. Invest in local capability: a hangar and workshops large enough for heavy (C-) checks, with calibrated tools, ground support equipment and stores, so the airline''s own approved maintenance organisation can do line and base maintenance in the country.
2. People: train and license more engineers on each aircraft type, including type ratings and specialists (NDT, avionics, composites); plan succession; partner with manufacturers and foreign MROs for training and on-site support; use remote technical assistance (video links) when experts cannot travel.
3. Approvals and systems: obtain wider approvals for the AMO, use maintenance planning and records software, and pool spares or sign power-by-the-hour agreements.
4. Resilience: a business continuity plan for pandemics and other crises, stock of critical spares, and cooperation with other airlines and regional MROs.', null, '[{"point": "Build in-country capability: hangar, workshops, tools/equipment, stores, own AMO approval for line and base checks", "marks": 4}, {"point": "People: train and license engineers (type ratings), succession planning, partnerships/MoUs with OEMs and foreign MROs, remote technical support", "marks": 3}, {"point": "Systems: maintenance planning software, spares pooling, contingency/ business continuity plans, regional cooperation", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2021-case2', 6, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
The Covid-19 pandemic has tremendously impacted the global economy, especially the aviation and tourism industries. As most of the country''s economy relies upon tourism, the only way possible to open tourism is by resuming commercial air transportation. However, to do so, the aircraft owner has to make its aircraft airworthy, as most of the airline''s fleet was in parking and storage mode due to the Covid-19 pandemic.
With the lack of capable aircraft maintenance organisations in the country, the airline is facing challenges to accomplish the aircraft maintenance checks on time. The option of outsourcing the maintenance checks to foreign aircraft maintenance organisations seems even more daunting due to the financial cost and Covid-19 restrictions.
Write a proposal to tackle and mitigate the above problems. Your proposal should include the following, besides others:

Question 7: How could the civil aviation authority/government facilitate airline operators to tackle such issues? (5 marks)', 'The CAA can issue clear guidance on storage and return to service, grant time-limited, risk-assessed exemptions or extensions (licence validity, recurrent training, some maintenance intervals) with safety cases, accept remote audits and approvals, quickly approve foreign AMOs or visiting engineers, and support the airline in expanding its own maintenance approval. The government can give financial relief (soft loans, waived airport and navigation fees), arrange special travel and quarantine permission for foreign engineers and spare parts, invest in training and a national maintenance facility, and coordinate health protocols so flights can resume safely.', null, '[{"point": "CAA: timely guidance, risk-based exemptions/extensions (licences, checks) with safety cases, remote/ alternative oversight, approve foreign/ in-country maintenance quickly", "marks": 3}, {"point": "Government: financial relief (loans, fee waivers), travel and quarantine arrangements for engineers, support for training and maintenance facilities", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2021-case2', 7, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which fuel is normally used in piston-engine light aircraft?', null, 'Spark-ignition piston aero engines use aviation gasoline (Avgas 100LL); turbine engines use kerosene (Jet A-1).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Avgas 100LL', true, 1), ('B', 'Diesel', false, 2), ('C', 'Jet B', false, 3), ('D', 'Jet A-1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Running an aircraft tyre under-inflated mainly causes', null, 'An under-inflated tyre flexes too much: shoulder wear, heat build-up and sidewall damage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'lower rolling resistance', false, 1), ('B', 'rapid wear of the shoulders and overheating of the sidewalls', true, 2), ('C', 'rapid wear at the centre of the tread', false, 3), ('D', 'reduced brake wear', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Synthetic oils are used in gas turbine engines mainly because they', null, 'Synthetic turbine oils stay stable at high temperature and flow at low temperature.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'have a low flash point', false, 1), ('B', 'keep a stable viscosity and resist breakdown over a wide temperature range', true, 2), ('C', 'can be mixed freely with any mineral oil', false, 3), ('D', 'are cheaper than mineral oils', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
commit;

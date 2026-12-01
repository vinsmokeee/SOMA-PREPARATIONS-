-- ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'aeronautical-engineering', 'Aeronautical Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'aeronautical-engineering') is null then raise exception 'unknown specialisation aeronautical-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'International organisation ‘ICAO’ is an abbreviation of', null, 'ICAO = International Civil Aviation Organization, the UN agency for international civil aviation (Chicago Convention, 1944).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Intergovernmental Court of Atomic Operation', false, 1), ('B', 'International Court of Aviation Operation', false, 2), ('C', 'International Civil Aviation Organisation', true, 3), ('D', 'International Court of Atomic Operation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The aircraft lift depends on', null, 'L = ½ρV²SC_L: lift depends on air density, speed, wing area and C_L, which depends on angle of attack and the wing''s shape and profile.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', true, 1), ('B', 'Wing shape and profile', false, 2), ('C', 'Angle of attack', false, 3), ('D', 'Air density', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As aspect ratio ‘AR’ is increased, induced drag is decreased. Hence, subsonic airplanes designed to minimize induced drag have ____________ aspect ratio ‘AR’.', null, 'C_Di = C_L²/(πeAR): a high aspect ratio gives low induced drag, so subsonic aircraft designed for low induced drag use a high AR.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'very low', false, 1), ('B', 'very high', false, 2), ('C', 'low', false, 3), ('D', 'high', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ratio of lift to drag is', null, 'L/D is the direct measure of the aerodynamic efficiency of an aircraft (it sets range and glide ratio).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'one of the driving aspects that dictate the configuration of the landing gears.', false, 1), ('B', 'a direct measure of the stability of a given airplane.', false, 2), ('C', 'a major indicator of thrust available from the power of an airplane.', false, 3), ('D', 'a direct measure of the aerodynamic efficiency of a given airplane.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The gas temperature in the _________________ is not allowed to exceed the allowable structural temperature limits of the turbine.', null, 'Dilution air keeps the gas leaving the combustion chamber below the temperature the turbine nozzle guide vanes and blades can withstand.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'afterburner', false, 1), ('B', 'compressor section', false, 2), ('C', 'combustion chamber', true, 3), ('D', 'air inlet', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The wings of an airplane are designed to provide', null, 'Wings are designed to produce lift.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gravity', false, 1), ('B', 'Lift', true, 2), ('C', 'Thrust', false, 3), ('D', 'Drag', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Rotational motions about the x, y and z-axis are called _______________ respectively.', null, 'Body axes: rotation about the longitudinal x-axis is roll, about the lateral y-axis pitch, about the vertical z-axis yaw.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'pitch, roll and yaw', false, 1), ('B', 'roll, pitch and yaw', true, 2), ('C', 'yaw, pitch and roll', false, 3), ('D', 'pitch, yaw and roll', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If the fluid is incompressible, do thermodynamic properties play an important role in its behaviour at varying temperature and pressure?', null, 'In incompressible flow density is constant, so the flow is found from continuity and momentum alone; thermodynamic properties play no important role.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'No', true, 1), ('B', 'Depends on the fluid', false, 2), ('C', 'None of the above', false, 3), ('D', 'Yes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following Binary numbers is equivalent to decimal number 24?', null, '24 = 16 + 8 = 11000₂.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '11000', true, 1), ('B', '11011', false, 2), ('C', '11001', false, 3), ('D', '11111', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An element which consumes energy instead of storing it is', null, 'A resistor dissipates (consumes) energy as heat; inductors and capacitors store energy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Inductor', false, 1), ('B', 'Resistor', true, 2), ('C', 'Capacitor', false, 3), ('D', 'Conductor', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An engineering notation of 10⁻¹⁵ is called', null, 'femto = 10⁻¹⁵ (pico 10⁻¹², atto 10⁻¹⁸).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Atto', false, 1), ('B', 'Femto', true, 2), ('C', 'Giga', false, 3), ('D', 'Pico', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The figure given below is the simple equivalent circuit representation of', null, 'Two switches in series: the lamp lights only when A AND B are both closed - an AND gate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), '/papers/me/tech3-aero-2020-switches.png')
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'NOT gate', false, 1), ('B', 'OR gate', false, 2), ('C', 'NOR gate', false, 3), ('D', 'AND gate', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If the inputs to the circuits shown below are; A = 1, B = 1, C = 0 and D = 1, what will the output X be?', null, 'Gate 1: 1 AND 1 = 1; gate 2: 0 AND 1 = 0; gate 3: 1 OR 0 = 1.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), '/papers/me/tech3-aero-2020-logic.png')
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2', false, 1), ('B', '3', false, 2), ('C', '1', true, 3), ('D', '0', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In engineering drawing, the title block is usually placed in the', null, 'The title block is normally placed in the lower right-hand corner of the drawing sheet.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'lower left-hand side.', false, 1), ('B', 'lower right-hand side.', true, 2), ('C', 'upper left-hand side.', false, 3), ('D', 'upper right-hand side.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In orthographic projection drawing, the possible views of an object are', null, 'An object has six principal orthographic views: front, top, right side, left side, bottom and rear.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10', false, 1), ('B', '8', false, 2), ('C', '6', true, 3), ('D', '4', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The retractable main landing gear on an airplane is a good example of a', null, 'The retraction actuator acts between the pivot (fulcrum) and the wheel (load), so the gear is a third-class lever (FAA AMT handbook example).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Second class lever', false, 1), ('B', 'Third class lever', true, 2), ('C', 'First class lever', false, 3), ('D', 'None of the above.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '10 ft³ of nitrogen is under a pressure of 500 psi absolute. If the volume is reduced to 5 ft³, what will the new pressure be?', null, 'Boyle''s law at constant temperature: P₁V₁ = P₂V₂ → 500 × 10 = P₂ × 5 → P₂ = 1000 psi absolute.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4000 psi absolute', false, 1), ('B', '2000 psi absolute', false, 2), ('C', '1000 psi absolute', true, 3), ('D', '3000 psi absolute', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An airship is able to float in the atmosphere and a seaplane is able to float on water because', null, 'A body floats when the buoyant force (weight of air or water displaced) is at least equal to its weight; to rise it must be greater.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'buoyant force is more than weight.', true, 1), ('B', 'weight is more than buoyant force.', false, 2), ('C', 'buoyant force is less than weight.', false, 3), ('D', 'gravitational force exerted on the body is less.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dihedral design of the airplane wings improves', null, 'Dihedral gives a restoring rolling moment in a sideslip: it improves lateral (roll) stability.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Longitudinal stability', false, 1), ('B', 'Static stability', false, 2), ('C', 'Directional stability', false, 3), ('D', 'Lateral stability', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Identify the schematic symbol given below.', null, 'The arc between two terminals with a push button on top is the push-to-reset circuit breaker symbol.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), '/papers/me/tech3-aero-2020-symbol.png')
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fuse', false, 1), ('B', 'Rheostat', false, 2), ('C', 'Potentiometer', false, 3), ('D', 'Circuit breaker', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How is the fly-by-wire system implemented in an aircraft?', null, 'Fly-by-wire: pilot inputs go as electrical signals to flight control computers, which command actuators that move the control surfaces.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'By using high power radio transmitters and receivers.', false, 1), ('B', 'By using computers and actuators to control surfaces.', true, 2), ('C', 'Artificial intelligence.', false, 3), ('D', 'By using control rods and linkages connecting stick to control surfaces.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many ways can we select 6 people out of 10, of which a particular person is not included?', null, 'Leaving out the particular person leaves 9 people, from whom 6 are chosen: ⁹C₆ = 84.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '⁹C₆', true, 1), ('B', '¹⁰C₆', false, 2), ('C', '¹⁰C₅', false, 3), ('D', '⁹C₅', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many Primary Flight Displays are present in a typical civil aircraft cockpit?', null, 'A typical two-crew airliner cockpit has two PFDs, one in front of each pilot.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3', false, 1), ('B', '4', false, 2), ('C', '2', true, 3), ('D', '1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on avionics and radio:

a) Define Avionics System. Give 3 examples. (3 marks)', 'a) An avionics system is any electronic system on an aircraft (avionics = aviation + electronics) used to communicate, navigate, display information, control the aircraft and monitor its systems. Examples: VHF/HF communication radios; navigation systems such as VOR, ILS, DME and GPS; the transponder; weather radar; the autopilot and flight management system; electronic flight instrument displays (EFIS: PFD, ND).', null, '[{"point": "Definition: electronic systems used on aircraft (avionics = aviation electronics) for communication, navigation, display, flight control and monitoring", "marks": 2}, {"point": "Three examples: VHF communication radio, VOR/ILS/GPS navigation, weather radar, autopilot/ flight management system, transponder, EFIS displays", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2020-s1', 1, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on avionics and radio:

b) What are the basic components of a radio communication system? (2 marks)', 'b) A radio communication system has: a transmitter (microphone or data input, oscillator, modulator and power amplifier) and its antenna, which radiates the signal; the channel through which the radio waves travel; a receiving antenna; and a receiver (tuner, RF amplifier, demodulator/ detector and audio amplifier feeding a speaker or headset). Each unit needs a power supply; in aircraft the transmitter and receiver are usually combined in one transceiver with a control panel to select the frequency.', null, '[{"point": "Transmitter (microphone, modulator, oscillator/ amplifier), transmitting antenna, the propagation medium/ channel, receiving antenna, receiver (tuner, demodulator, amplifier, speaker/ headset); power supply", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2020-s1', 2, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on gas laws and aerodynamics:

a) State the Boyle''s Law. Give 3 applications of Boyle''s law in aviation. (4 marks)', 'a) Boyle''s law: at constant temperature, the volume of a fixed mass of gas is inversely proportional to its absolute pressure, PV = constant, so P₁V₁ = P₂V₂. Applications in aviation: (1) hydraulic accumulators and oleo-pneumatic shock struts - the nitrogen charge is compressed and its pressure rises as the volume falls; (2) human factors - trapped gas in the ears, sinuses, teeth and gut expands as cabin pressure falls during a climb (ear block, decompression effects); (3) high-pressure oxygen and air bottles, emergency inflation systems and sealed containers, where volume and pressure change with altitude; (4) aneroid capsules in altimeters and pitot-static instruments respond to pressure changes.', null, '[{"point": "Boyle''s law: at constant temperature, the volume of a fixed mass of gas is inversely proportional to its absolute pressure (PV = constant, P₁V₁ = P₂V₂)", "marks": 2}, {"point": "Three applications: hydraulic accumulators/ oleo struts charged with nitrogen; gas expansion in the body and cabin pressure changes (ear/ sinus block, gas in sealed containers); oxygen and air bottles, tyre and pitot-static/ aneroid instruments", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2020-s2', 1, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on gas laws and aerodynamics:

b) What do you understand by the term ''streamline shape''? (1 mark)', 'b) A streamline shape is a body shaped so that the air flows smoothly around it along streamlines - a rounded leading part and a gradually tapering rear - so the flow stays attached with little separation or wake, giving the least form (pressure) drag, as in aerofoils, fuselages and fairings.', null, '[{"point": "A body shaped (rounded nose, tapering tail) so that air flows smoothly round it with little separation and turbulence - minimum form (pressure) drag", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2020-s2', 2, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on the forces in flight:

a) If the drag of an aeroplane is equal to the thrust of the propeller in a straight and level flight, what makes the aeroplane go forward? (3 marks)', 'a) Nothing extra is needed. By Newton''s first law, a body keeps moving at constant velocity when the net force on it is zero. In straight and level flight thrust = drag and lift = weight, so the aeroplane does not accelerate - it simply keeps the speed it already has. That speed was gained earlier, during take-off and acceleration, when thrust was greater than drag. The thrust does not push the aeroplane faster; it just cancels the drag that would otherwise slow it down.', null, '[{"point": "Newton''s first law: with thrust = drag the net force is zero, so there is no acceleration - the aeroplane keeps moving at constant speed", "marks": 1.5}, {"point": "The forward speed was gained earlier (take-off/ acceleration when thrust exceeded drag); thrust only balances drag to maintain it", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Part a) of the paper (the four forces) repeats 2021 short answer 4 a) and was removed; the paper''s parts b) and c) are lettered a) and b) here, and a) was re-marked 2 -> 3."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2020-s3', 1, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on the forces in flight:

b) Is an aeroplane in a state of equilibrium during (i) a steady climb [1 mark]; (ii) take-off [1 mark]? (2 marks)', 'b) (i) Yes. In a steady climb (constant speed and constant climb angle) the forces are in balance: thrust = drag + W sin γ along the flight path, and lift = W cos γ perpendicular to it, so there is no acceleration. (ii) No. During take-off the aeroplane accelerates along the runway (thrust exceeds drag plus rolling friction) and then rotates and leaves the ground, so the forces and moments are not in balance.', null, '[{"point": "(i) Yes - steady climb at constant speed and angle: forces balanced (thrust = drag + W sin γ, lift = W cos γ)", "marks": 1}, {"point": "(ii) No - during take-off the aeroplane accelerates (thrust > drag + friction), and rotates; forces are not balanced", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Part a) of the paper (the four forces) repeats 2021 short answer 4 a) and was removed; the paper''s parts b) and c) are lettered a) and b) here, and a) was re-marked 2 -> 3."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2020-s3', 2, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on gas turbine engines:

a) A 13-stage compressor has a pressure ratio across each stage of 1.2 and an ambient inlet pressure of 14.7 psi. (i) What is the final pressure? [2 marks] (ii) What is the pressure or compressor ratio? [1 mark] (3 marks)', 'a) (i) The pressure is multiplied by 1.2 at each of the 13 stages: P = 14.7 × 1.2¹³ = 14.7 × 10.70 ≈ 157 psi (absolute).
(ii) The overall compressor pressure ratio = P_out/P_in = 1.2¹³ ≈ 10.7 : 1.', null, '[{"point": "(i) Final pressure = 14.7 × 1.2¹³ = 14.7 × 10.70 ≈ 157 psi", "marks": 2}, {"point": "(ii) Overall compressor pressure ratio = 1.2¹³ ≈ 10.7 : 1", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2020-s4', 1, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on gas turbine engines:

b) What are the three most important factors that will affect the thrust of a gas turbine engine during operation? (2 marks)', 'b) Thrust = mass flow × change in velocity, so anything changing mass flow or exhaust velocity matters: (1) air density - set by outside air temperature (hot air, less thrust), pressure altitude (less thrust with height) and humidity; (2) airspeed - ram pressure rise raises mass flow but the velocity change falls; (3) engine RPM/ throttle setting, which sets mass flow, compressor pressure ratio and turbine temperature.', null, '[{"point": "Air density (outside air temperature, pressure altitude, humidity), airspeed/ ram effect, and engine RPM (mass flow and exhaust velocity)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2020-s4', 2, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Aviation in Bhutan came into inception in 1983 with Royal decree and the establishment of Drukair as national flag carrier and only operator in the country since then. However, Air Transportation being one of the safest modes of transportation and cost effective, there was a surge in the number of passengers opting for Air transport in the recent year. Presently, there are three operators: two international operators and one domestic helicopter operator. Some aspirant operators are in the pipeline for approval.
Even with the current three operators, Paro International Airport has become crowded and is facing a space constraint for carrying out line and base maintenance on the aircrafts. To mitigate the problem and give equal opportunity to all operators, besides other options, formation of a single Maintenance and Repair Organisation (MRO) is therefore felt necessary in the country to cater the needs for all operators.
You as an aeronautical engineer, write a proposal for forming a single MRO in order to tackle the space congestion problem. Answer the following parts of your proposal.

Question 1: Define Maintenance and Repair Organisation (MRO) and explain the importance of an MRO. (10 marks)', 'A Maintenance and Repair (Repair and Overhaul) Organisation is an organisation approved by the civil aviation authority (under rules equivalent to EASA Part-145) to perform maintenance - inspection, overhaul, repair, modification, replacement and defect rectification - on aircraft, engines and components within its approved scope, and to issue certificates of release to service through its authorised certifying staff. It works to an approved exposition with a quality system, licensed engineers, facilities, tools and approved data.
Importance: (1) safety - it keeps aircraft airworthy by doing scheduled checks and rectifying defects to approved standards; (2) regulatory - every operator must have its aircraft maintained by an approved organisation; (3) reliability - timely line and base maintenance reduces delays, cancellations and aircraft on ground; (4) economy - for Bhutan, doing checks in the country saves the cost, foreign exchange and down-time of ferrying aircraft to foreign MROs; (5) human capital - it creates skilled jobs for Bhutanese engineers and technicians; (6) it supports the growth of new operators, tourism and the national aviation system, and gives the country a capability that does not depend on foreign MROs in crises (as seen during Covid-19).', null, '[{"point": "Definition: an organisation approved by the civil aviation authority to carry out maintenance, repair and overhaul of aircraft, engines and components within its approved scope and to certify release to service", "marks": 4}, {"point": "Importance: keeps aircraft airworthy and safe; regulatory requirement for operators; line and base checks done on time; reduces aircraft on ground", "marks": 3}, {"point": "Importance for Bhutan: saves foreign exchange/ cost of ferrying aircraft abroad; local jobs and skills; supports growth of operators and tourism; national capability", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2020-case1', 1, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Aviation in Bhutan came into inception in 1983 with Royal decree and the establishment of Drukair as national flag carrier and only operator in the country since then. However, Air Transportation being one of the safest modes of transportation and cost effective, there was a surge in the number of passengers opting for Air transport in the recent year. Presently, there are three operators: two international operators and one domestic helicopter operator. Some aspirant operators are in the pipeline for approval.
Even with the current three operators, Paro International Airport has become crowded and is facing a space constraint for carrying out line and base maintenance on the aircrafts. To mitigate the problem and give equal opportunity to all operators, besides other options, formation of a single Maintenance and Repair Organisation (MRO) is therefore felt necessary in the country to cater the needs for all operators.
You as an aeronautical engineer, write a proposal for forming a single MRO in order to tackle the space congestion problem. Answer the following parts of your proposal.

Question 2: How would the single MRO achieve the maintenance of the different types of aircraft registered in Bhutan? (10 marks)', 'First list the fleet the MRO must support: jet airliners of the Airbus A319/A320 family operated by the two international operators, turboprops (ATR) and the domestic operator''s helicopters, plus types of new operators. The MRO''s approval must include a rating for each type (airframe, engine and component ratings).
Line maintenance (pre-flight, transit, daily and weekly checks and defect rectification) is done on the apron by MRO teams for all operators under contract; base maintenance (A-checks and, as capability grows, C-checks, modifications and structural repairs) is done in a shared hangar, possibly at a less congested site, with a planning office that allocates hangar slots fairly among operators according to their maintenance programmes.
For each type the MRO needs current approved maintenance data from the manufacturers (AMM, IPC, SRM, wiring manuals), type-specific tooling and ground support equipment, type-rated licensed engineers, and a stores system with spares pooling and consignment agreements. Work beyond its capability - heavy checks, engine shop visits, component overhaul - is subcontracted to approved foreign MROs under the MRO''s quality control until local capability is built.', null, '[{"point": "Identify fleet: jet airliners (Airbus A319/A320 family), turboprops (ATR) and helicopters; scope/ ratings for each type in the approval", "marks": 3}, {"point": "Line maintenance at the airport (transit, daily, weekly checks) and base maintenance in a shared hangar (A/C checks), with a slot plan for all operators", "marks": 3}, {"point": "Type-specific: approved maintenance data from OEMs, tooling and GSE per type, type-rated licensed engineers, stores/ spares pooling; outsource heavy checks/ engine shop visits until capability grows", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["The fleet types named (Airbus A319/A320 family, ATR, helicopters) are given as examples: an expert should confirm the aircraft types currently registered in Bhutan."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2020-case1', 2, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Aviation in Bhutan came into inception in 1983 with Royal decree and the establishment of Drukair as national flag carrier and only operator in the country since then. However, Air Transportation being one of the safest modes of transportation and cost effective, there was a surge in the number of passengers opting for Air transport in the recent year. Presently, there are three operators: two international operators and one domestic helicopter operator. Some aspirant operators are in the pipeline for approval.
Even with the current three operators, Paro International Airport has become crowded and is facing a space constraint for carrying out line and base maintenance on the aircrafts. To mitigate the problem and give equal opportunity to all operators, besides other options, formation of a single Maintenance and Repair Organisation (MRO) is therefore felt necessary in the country to cater the needs for all operators.
You as an aeronautical engineer, write a proposal for forming a single MRO in order to tackle the space congestion problem. Answer the following parts of your proposal.

Question 3: How would the MRO achieve compliance with the regulatory requirements? (10 marks)', 'The MRO must apply to the civil aviation authority (the Bhutan Civil Aviation Authority) for an approved maintenance organisation certificate under its airworthiness requirements (equivalent to EASA Part-145/ ICAO Annexes 6 and 8). It must:
- submit a Maintenance Organisation Exposition describing its scope of work, organisation and procedures; appoint an accountable manager and acceptable post holders (base and line maintenance, quality);
- employ enough licensed and type-rated certifying staff and support staff, with initial, type and recurrent training, including human factors;
- hold current approved maintenance data, calibrated tools and equipment, suitable hangars, workshops and stores, and control parts and materials (approved sources, certificates of conformity, quarantine of unserviceable parts);
- keep maintenance records and issue certificates of release to service correctly;
- run an independent quality system (audits, findings closure) and a safety management system (hazard identification, risk assessment, occurrence reporting - ICAO Annex 19);
- accept CAA audits and surveillance and keep the approval renewed; and, where aircraft registered or maintained for other states are involved, obtain the foreign approvals the operators need.', null, '[{"point": "Obtain approval from the Bhutan Civil Aviation Authority (BCAA) under its airworthiness regulations (Part-145 equivalent): exposition (MOE), scope, accountable manager, post holders", "marks": 3}, {"point": "Licensed certifying staff, training programme, approved data, calibrated tools, facilities, parts control, records", "marks": 3}, {"point": "Quality system with independent audits, SMS (ICAO Annex 19), occurrence reporting, human factors; foreign approvals (e.g. EASA/ DGCA) if needed; continuous CAA oversight and renewal", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2020-case1', 3, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Aviation in Bhutan came into inception in 1983 with Royal decree and the establishment of Drukair as national flag carrier and only operator in the country since then. However, Air Transportation being one of the safest modes of transportation and cost effective, there was a surge in the number of passengers opting for Air transport in the recent year. Presently, there are three operators: two international operators and one domestic helicopter operator. Some aspirant operators are in the pipeline for approval.
Even with the current three operators, Paro International Airport has become crowded and is facing a space constraint for carrying out line and base maintenance on the aircrafts. To mitigate the problem and give equal opportunity to all operators, besides other options, formation of a single Maintenance and Repair Organisation (MRO) is therefore felt necessary in the country to cater the needs for all operators.
You as an aeronautical engineer, write a proposal for forming a single MRO in order to tackle the space congestion problem. Answer the following parts of your proposal.

Question 4: What types of aircraft maintenance engineers should the MRO employ? (10 marks)', 'The MRO should employ licensed aircraft maintenance engineers (AMEs) in the licence categories used under ICAO Annex 1 and EASA Part-66-type rules, with type ratings for every aircraft type it supports:
- Category B1 (mechanical): airframe, engine, mechanical and basic electrical systems - aeroplane turbine (A320 family, ATR) and helicopter turbine (helicopter types);
- Category B2 (avionics): electrical, instruments, radio, navigation and autoflight systems;
- Category A: line maintenance mechanics who may certify simple, minor scheduled tasks;
- Category C: base maintenance certifying engineers who release the aircraft after heavy (base) checks.
It also needs non-certifying technicians and specialists - structures and composite repair, NDT (eddy current, ultrasonic), engine borescope, wheel and brake, battery and component workshops - and support engineers: maintenance planning, technical records, reliability, technical services, quality auditors, safety officer, stores and trainers. At first experienced expatriate engineers may be needed for some ratings while Bhutanese engineers are trained and licensed.', null, '[{"point": "Licensed aircraft maintenance engineers by category: B1 (mechanical - airframe/ engine) and B2 (avionics/ electrical), type-rated for each fleet type", "marks": 4}, {"point": "Category A (line mechanics for minor tasks) and C (base maintenance certifying for heavy checks); helicopter-rated engineers", "marks": 3}, {"point": "Support: planning/ technical records engineers, quality auditors, NDT, composite/ structures, stores, trainers; mix of experienced expatriates initially and trained Bhutanese", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Licence categories follow ICAO Annex 1/ EASA Part-66 style (A, B1, B2, C): an expert should confirm the categories used by Bhutan''s civil aviation regulations."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2020-case1', 4, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Aviation in Bhutan came into inception in 1983 with Royal decree and the establishment of Drukair as national flag carrier and only operator in the country since then. However, Air Transportation being one of the safest modes of transportation and cost effective, there was a surge in the number of passengers opting for Air transport in the recent year. Presently, there are three operators: two international operators and one domestic helicopter operator. Some aspirant operators are in the pipeline for approval.
Even with the current three operators, Paro International Airport has become crowded and is facing a space constraint for carrying out line and base maintenance on the aircrafts. To mitigate the problem and give equal opportunity to all operators, besides other options, formation of a single Maintenance and Repair Organisation (MRO) is therefore felt necessary in the country to cater the needs for all operators.
You as an aeronautical engineer, write a proposal for forming a single MRO in order to tackle the space congestion problem. Answer the following parts of your proposal.

Question 5: Discuss the advantages and disadvantages of forming a single MRO for all operators, and the challenges in setting it up. (10 marks)', 'Advantages: one planned facility (possibly with its own hangar and apron away from the congested area) eases space pressure at Paro; shared hangars, tooling, ground equipment, spares pools and engineers give economies of scale and lower costs per check; all operators, including small and new ones, get equal access; local maintenance saves the cost and down-time of foreign MROs and foreign exchange; it builds national skills and jobs; and the CAA oversees one approved organisation instead of several.
Disadvantages: a single MRO is a monopoly - operators may face slot conflicts, slow service and higher prices without competition; every operator depends on one organisation, so its problems affect the whole industry; operators may worry about confidentiality and fairness, especially if the MRO is owned by one of them; it may not cover every type, so some work still goes abroad.
Challenges: large investment in hangars, workshops, tools and equipment; land and space at or near Paro in a narrow valley; recruiting and licensing enough type-rated engineers and keeping them; approvals for several aircraft types and access to manufacturers'' data and support; spares logistics in a landlocked country; deciding ownership (government, joint venture, operators), governance and fair pricing; and keeping enough work volume to be financially viable.', null, '[{"point": "Advantages: relieves congestion with one planned facility; economies of scale (shared hangar, tools, spares, engineers); lower cost; equal access; local jobs and capability; easier CAA oversight", "marks": 4}, {"point": "Disadvantages: monopoly - priority conflicts, slow service, less competition; dependence on one organisation; confidentiality/ commercial issues among operators", "marks": 3}, {"point": "Challenges: high investment (hangar, tools), land/ space at Paro, skilled licensed manpower, multiple type approvals and data, spares logistics, governance/ ownership and pricing, sustaining work volume", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2020-case1', 5, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
On March 23, 2014, in XYZ Airport, a ground vehicle runway incursion incident was reported. The ground vehicle involved in the runway incursion was being operated by a runway maintenance company contracted by the aerodrome operator. The vehicle was manned by a driver who held an appropriate permit along with Radiotelephony (R/T) and an assistant who did not hold R/T.
On that day, the first officer was pilot flying the aircraft and captain was monitoring the instruments; both pilots reported not having seen the vehicle until after touch down when the aircraft was decelerating through approximately 100 knots. As a result of the sighting the presence of the vehicle on the ground, to the left of the runway centreline, the Captain had taken control of the aircraft and applied manual braking to increase the deceleration rate and made a deviation to the right to avoid collision with the ground vehicle. The outer left wing passed over the ground vehicle.
The ground vehicle was instructed by the ground movement controller to proceed to a designated holding point and to wait there for three to five minutes.
The tower controller, responsible for issuing aircraft landing clearance, verified visually that the ground vehicle had arrived at the holding point. A minute later, a third tower controller "in a supervisory role", who was unaware of the earlier clearance issued by the ground controller but was aware that the vehicle needed access to the runway to remove a dead bird (foreign object debris), instructed it to proceed to the runway. The assistant driver was the one who had responded to the instruction given by the third tower controller. Neither the ground movement controller nor the previous tower controller had interrupted the instruction given by the controller in the supervisory position.
Following this clearance, the vehicle entered the runway with R/T switched off, crossing the red stop bar in accordance with prevailing procedure.
Eight seconds after the ground vehicle entered the runway, the tower controller also issued a landing clearance to the aircraft by visually scanning the runway but without checking the Advanced Surface Movement Guidance and Control System (A-SMGCS). It was a normal practice not to refer to the A-SMGCS display when the visibility is good.
The investigation concluded that, had there been a more systematic approach to utilise the full capabilities of the A-SMGCS system, the controllers would have been alerted by the aural and visual warnings of the incorrect ground vehicle presence in the runway and prevented the runway incursion incident.
Assuming you are one of the Safety Inspectors from the Civil Aviation Authority, perform an internal investigation with the information provided above in accordance with the following steps.

Question 1: Gather facts and chain events (sequential events from initiating event to incident realization) that led to the runway incursion. (20 marks)', 'Facts: 23 March 2014, XYZ Airport; the vehicle belonged to a runway maintenance contractor of the aerodrome operator; the driver held a permit and R/T qualification, the assistant did not; visibility was good; the airport had an A-SMGCS with aural and visual runway incursion alerts, but controllers normally did not look at it in good visibility; three controllers (ground movement, tower and a supervisor) were involved.
Chain of events: (1) the ground movement controller cleared the vehicle to a designated holding point and told it to wait three to five minutes; (2) the tower controller visually confirmed it had reached the holding point; (3) about a minute later the supervisory tower controller, unaware of the earlier instruction but aware the vehicle needed to remove a dead bird, instructed it to proceed onto the runway; (4) the instruction was acknowledged by the assistant, who had no R/T qualification, and neither the ground nor the tower controller intervened; (5) the vehicle entered the runway, crossing the red stop bar as allowed by the prevailing procedure, and switched its R/T off, so it could no longer hear the frequency; (6) eight seconds later the tower controller, scanning the runway by eye only and not checking the A-SMGCS, cleared the aircraft to land; (7) the first officer flew the approach; neither pilot saw the vehicle, to the left of the centreline, until after touchdown at about 100 knots; (8) the captain took control, braked manually and steered right; the outer left wing passed over the vehicle - a serious runway incursion that nearly became a collision.', null, '[{"point": "Facts: date/ place, contracted maintenance vehicle, driver with R/T permit and assistant without R/T, good visibility, A-SMGCS available but not used by practice", "marks": 5}, {"point": "Chain 1: ground controller cleared vehicle to holding point to wait 3-5 min; tower controller saw it arrive", "marks": 4}, {"point": "Chain 2: supervisory controller, unaware, instructed it onto the runway to remove the dead bird; assistant (no R/T) answered; other controllers did not intervene", "marks": 4}, {"point": "Chain 3: vehicle crossed the lit red stop bar per procedure, R/T switched off; 8 s later tower cleared the aircraft to land by visual scan without A-SMGCS", "marks": 4}, {"point": "Chain 4: crew saw vehicle only after touchdown at ~100 kt; captain took control, braked and deviated right; left wing passed over the vehicle - serious incident, no collision", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2020-case2', 1, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
On March 23, 2014, in XYZ Airport, a ground vehicle runway incursion incident was reported. The ground vehicle involved in the runway incursion was being operated by a runway maintenance company contracted by the aerodrome operator. The vehicle was manned by a driver who held an appropriate permit along with Radiotelephony (R/T) and an assistant who did not hold R/T.
On that day, the first officer was pilot flying the aircraft and captain was monitoring the instruments; both pilots reported not having seen the vehicle until after touch down when the aircraft was decelerating through approximately 100 knots. As a result of the sighting the presence of the vehicle on the ground, to the left of the runway centreline, the Captain had taken control of the aircraft and applied manual braking to increase the deceleration rate and made a deviation to the right to avoid collision with the ground vehicle. The outer left wing passed over the ground vehicle.
The ground vehicle was instructed by the ground movement controller to proceed to a designated holding point and to wait there for three to five minutes.
The tower controller, responsible for issuing aircraft landing clearance, verified visually that the ground vehicle had arrived at the holding point. A minute later, a third tower controller "in a supervisory role", who was unaware of the earlier clearance issued by the ground controller but was aware that the vehicle needed access to the runway to remove a dead bird (foreign object debris), instructed it to proceed to the runway. The assistant driver was the one who had responded to the instruction given by the third tower controller. Neither the ground movement controller nor the previous tower controller had interrupted the instruction given by the controller in the supervisory position.
Following this clearance, the vehicle entered the runway with R/T switched off, crossing the red stop bar in accordance with prevailing procedure.
Eight seconds after the ground vehicle entered the runway, the tower controller also issued a landing clearance to the aircraft by visually scanning the runway but without checking the Advanced Surface Movement Guidance and Control System (A-SMGCS). It was a normal practice not to refer to the A-SMGCS display when the visibility is good.
The investigation concluded that, had there been a more systematic approach to utilise the full capabilities of the A-SMGCS system, the controllers would have been alerted by the aural and visual warnings of the incorrect ground vehicle presence in the runway and prevented the runway incursion incident.
Assuming you are one of the Safety Inspectors from the Civil Aviation Authority, perform an internal investigation with the information provided above in accordance with the following steps.

Question 2: Identify contributing safety factors. (10 marks)', '(1) Poor coordination among controllers: three controllers dealt with the same vehicle; the supervisor gave a runway entry instruction without knowing the ground controller''s clearance, and nobody challenged it (no clear role or handover procedure). (2) The tower controller did not use the A-SMGCS - not referring to it in good visibility had become normal practice - so its alerts were not seen; the landing clearance relied on a visual scan that missed the vehicle. (3) Radio discipline: the instruction was answered by the assistant without an R/T qualification, without a proper readback and position check, and the vehicle then switched its R/T off while on the runway, so it could not hear the landing clearance. (4) The stop bar procedure allowed the vehicle to cross the red stop bar, so this barrier did not work. (5) Organisational: weaknesses in ATC procedures, team resource management, training and supervision; weak oversight of the contracted maintenance company; and the hazard not addressed by the safety management system. (6) The flight crew''s lookout did not detect the vehicle before touchdown.', null, '[{"point": "ATC: multiple controllers giving instructions to the same vehicle without coordination; supervisor acting outside a defined role; no challenge by others", "marks": 3}, {"point": "No use of A-SMGCS in good visibility (normalised practice); visual scan missed vehicle; landing clearance with runway occupied", "marks": 3}, {"point": "Vehicle: R/T switched off on runway, unqualified assistant handling R/T, readback/ position not confirmed; stop bar crossing procedure allowed entry", "marks": 2}, {"point": "Organisational: weak procedures/ training/ CRM/ TRM, contractor oversight, SMS hazard not identified; crew lookout limited", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2020-case2', 2, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
On March 23, 2014, in XYZ Airport, a ground vehicle runway incursion incident was reported. The ground vehicle involved in the runway incursion was being operated by a runway maintenance company contracted by the aerodrome operator. The vehicle was manned by a driver who held an appropriate permit along with Radiotelephony (R/T) and an assistant who did not hold R/T.
On that day, the first officer was pilot flying the aircraft and captain was monitoring the instruments; both pilots reported not having seen the vehicle until after touch down when the aircraft was decelerating through approximately 100 knots. As a result of the sighting the presence of the vehicle on the ground, to the left of the runway centreline, the Captain had taken control of the aircraft and applied manual braking to increase the deceleration rate and made a deviation to the right to avoid collision with the ground vehicle. The outer left wing passed over the ground vehicle.
The ground vehicle was instructed by the ground movement controller to proceed to a designated holding point and to wait there for three to five minutes.
The tower controller, responsible for issuing aircraft landing clearance, verified visually that the ground vehicle had arrived at the holding point. A minute later, a third tower controller "in a supervisory role", who was unaware of the earlier clearance issued by the ground controller but was aware that the vehicle needed access to the runway to remove a dead bird (foreign object debris), instructed it to proceed to the runway. The assistant driver was the one who had responded to the instruction given by the third tower controller. Neither the ground movement controller nor the previous tower controller had interrupted the instruction given by the controller in the supervisory position.
Following this clearance, the vehicle entered the runway with R/T switched off, crossing the red stop bar in accordance with prevailing procedure.
Eight seconds after the ground vehicle entered the runway, the tower controller also issued a landing clearance to the aircraft by visually scanning the runway but without checking the Advanced Surface Movement Guidance and Control System (A-SMGCS). It was a normal practice not to refer to the A-SMGCS display when the visibility is good.
The investigation concluded that, had there been a more systematic approach to utilise the full capabilities of the A-SMGCS system, the controllers would have been alerted by the aural and visual warnings of the incorrect ground vehicle presence in the runway and prevented the runway incursion incident.
Assuming you are one of the Safety Inspectors from the Civil Aviation Authority, perform an internal investigation with the information provided above in accordance with the following steps.

Question 3: Based on the causal factors, provide a safety recommendation that would solve or alleviate the problem. Target your recommendation at an organisation or company that is empowered to take the action. (20 marks)', 'Recommendations, each to the body that can act:
To the air navigation service provider (ATC): (1) make use of the A-SMGCS and its runway incursion alerts mandatory at all times, whatever the visibility, and require controllers to confirm on the A-SMGCS that the runway is clear before every landing or take-off clearance; (2) assign runway entry and exit clearances to one controller only (the runway/ tower controller) and define the supervisor''s role so that supervisors do not give direct instructions without coordinating; set coordination and handover procedures, and require other controllers to challenge conflicting instructions; (3) train controllers in team resource management, standard phraseology and readback/ hearback, and use strip marking or memory aids for an occupied runway.
To the aerodrome operator and its contractor: (4) vehicles on the manoeuvring area must keep the R/T on and listening watch continuously, and only the R/T-qualified driver may communicate; vehicles must read back clearances, report position and report the runway vacated; (5) red stop bars must never be crossed when lit - change the procedure so that the controller switches off the stop bar only for an authorised entry; (6) train and audit the contractor''s staff, include contractors in the airport''s SMS, and hold refresher runway safety briefings.
To the civil aviation authority: (7) amend regulations and oversight to require the above; set up a local runway safety team (ICAO Doc 9870 Manual on the Prevention of Runway Incursions) and review the hazard in the SMS; (8) through operators, remind flight crews to keep a lookout for runway occupancy and use runway awareness and advisory systems.', null, '[{"point": "To the ANSP/ ATC unit: mandatory use of A-SMGCS and its alerts at all times regardless of visibility; check runway clear on A-SMGCS before every landing clearance", "marks": 5}, {"point": "To the ANSP: single controller responsible for runway entry; clear roles for supervisors, coordination/ handover procedures, TRM training and phraseology", "marks": 5}, {"point": "To the aerodrome operator: stop bars never crossed when lit; vehicle procedures - R/T on and monitored at all times on the runway, only qualified driver communicates, readback and runway-vacated reports; contractor training and oversight", "marks": 5}, {"point": "To the CAA: review regulations/ oversight, runway safety team (ICAO Doc 9870), SMS hazard analysis; to airlines: crew awareness, lookout and use of runway awareness systems", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2020-case2', 3, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In steady level flight, which type of drag decreases as airspeed increases?', null, 'Induced drag varies roughly with 1/V² (lift coefficient falls as speed rises); the parasite drags (skin friction, form, interference) grow with V².', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Induced drag', true, 1), ('B', 'Interference drag', false, 2), ('C', 'Form drag', false, 3), ('D', 'Skin friction drag', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Creep in gas turbine blades is mainly caused by', null, 'Creep is slow plastic stretching under sustained stress at high temperature - turbine blades see high gas temperatures and large centrifugal loads.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'foreign object damage', false, 1), ('B', 'low temperature and vibration', false, 2), ('C', 'high temperature combined with centrifugal stress over time', true, 3), ('D', 'corrosion from the fuel only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Movement of the elevator controls the aeroplane about its', null, 'The elevator changes the tailplane''s lift and so pitches the aeroplane about the lateral axis; ailerons roll it, the rudder yaws it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'longitudinal and vertical axes together', false, 1), ('B', 'vertical axis (yaw)', false, 2), ('C', 'longitudinal axis (roll)', false, 3), ('D', 'lateral axis (pitch)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT a part of the empennage (tail unit)?', null, 'The empennage consists of the vertical and horizontal stabilisers with the rudder and elevator (and trim tabs); ailerons are on the wings.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Aileron', true, 1), ('B', 'Elevator', false, 2), ('C', 'Rudder', false, 3), ('D', 'Vertical stabiliser', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hydraulic power is widely used to move control surfaces and landing gear on large aircraft mainly because it', null, 'Hydraulic fluid is nearly incompressible, so small actuators give large forces with smooth, precise and quick response.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'needs no maintenance', false, 1), ('B', 'cannot leak', false, 2), ('C', 'works without any pumps', false, 3), ('D', 'gives large, precisely controlled forces from compact, light actuators', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
commit;

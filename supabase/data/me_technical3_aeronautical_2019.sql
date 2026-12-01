-- ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'aeronautical-engineering', 'Aeronautical Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'aeronautical-engineering') is null then raise exception 'unknown specialisation aeronautical-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Calculate the equivalent resistance between A and B (see the figure).', null, '4 Ω in parallel with [1.5 Ω + (5 Ω ∥ (3 Ω + 2 Ω))]: 5 ∥ 5 = 2.5 Ω; 2.5 + 1.5 = 4 Ω; 4 ∥ 4 = 2 Ω.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), '/papers/me/tech3-aero-2019-resistors.png')
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2 ohm', true, 1), ('B', '6 ohm', false, 2), ('C', '4 ohm', false, 3), ('D', '8 ohm', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The binary number 10101 is equivalent to decimal number ________.', null, '10101₂ = 16 + 4 + 1 = 21.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '19', false, 1), ('B', '21', true, 2), ('C', '12', false, 3), ('D', '27', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a pnp transistor, the current carriers are ______________.', null, 'In a pnp transistor the majority carriers are holes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'donor ions', false, 1), ('B', 'holes', true, 2), ('C', 'free electrons', false, 3), ('D', 'acceptor ions', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Slow plastic deformation of metals under a constant stress is known as', null, 'Creep is slow, time-dependent plastic deformation under constant stress (often at high temperature).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Endurance', false, 1), ('B', 'Plastic deformation', false, 2), ('C', 'Fatigue', false, 3), ('D', 'Creep', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following instruments does NOT use the pitot-static probe for its input?', null, 'The attitude indicator is gyroscopic; airspeed, altimeter and vertical speed indicators use pitot and/or static pressure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Airspeed indicator', false, 1), ('B', 'Attitude indicator', true, 2), ('C', 'Vertical speed indicator', false, 3), ('D', 'Altitude indicator', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In turbofan engine, the bypass ratio is the ratio of', null, 'Bypass ratio = mass flow through the fan (bypass) duct divided by mass flow through the engine core (turbine exhaust).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the mass flow rate of stream from turbine exhaust to the mass flow rate of stream from fan exhaust.', false, 1), ('B', 'total mass flow rate of exhaust stream to the mass flow rate of stream from fan exhaust.', false, 2), ('C', 'total mass flow rate of exhaust stream to the mass flow rate of stream from turbine exhaust.', false, 3), ('D', 'the mass flow rate of stream from fan exhaust to the mass flow rate of stream from turbine exhaust.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The transfer of heat between a wall and a fluid system in motion is called', null, 'Heat transfer between a surface and a moving fluid is convection.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Radiation', false, 1), ('B', 'Evaporation', false, 2), ('C', 'Convection', true, 3), ('D', 'Conduction', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which philosophy adheres to the concept whereby no single structure supports the entire load?', null, 'Fail-safe design: several load paths, so no single member carries the entire load and failure of one does not cause collapse.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Damage tolerant structure', false, 1), ('B', 'Monocoque structure', false, 2), ('C', 'Fail-safe structure', true, 3), ('D', 'Semi-monocoque structure', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bernoulli''s equation shows that', null, 'Bernoulli: p + ½ρV² + ρgh = constant; at constant height a change in speed changes the static pressure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'at constant velocity, the kinetic energy of the air changes with a change of height.', false, 1), ('B', 'at constant kinetic energy, the velocity of the air changes with a change of height.', false, 2), ('C', 'with a change in speed at constant height, both kinetic and potential energies change.', false, 3), ('D', 'with a change in velocity at constant height, the static pressure will change.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A piezoelectric device generates electricity through', null, 'Piezoelectric crystals produce a voltage when mechanically stressed (pressure).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'pressure.', true, 1), ('B', 'All of the above.', false, 2), ('C', 'light.', false, 3), ('D', 'friction.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What gate does the following Boolean expression represent F = A.B.C.', null, 'A.B.C is the logical AND of three inputs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'AND', true, 1), ('B', 'NOT', false, 2), ('C', 'None of the above.', false, 3), ('D', 'OR', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'On a modern ''glass cockpit'' aircraft, engine information will be displayed on', null, 'On Airbus-type glass cockpits engine data is shown on the ECAM (Boeing: EICAS); EFIS shows flight instruments.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'FMS', false, 1), ('B', 'EFIS', false, 2), ('C', 'ECU', false, 3), ('D', 'ECAM', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Nitriding is', null, 'Nitriding diffuses nitrogen into the surface of steel: a case-hardening process.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'anodising.', false, 1), ('B', 'None of the above', false, 2), ('C', 'case hardening.', true, 3), ('D', 'tempering.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most appropriate fire extinguisher for an aircraft wheel and brake fire would be', null, 'Dry powder is the recommended agent for wheel and brake fires (hot, often magnesium-alloy wheels).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'foam.', false, 1), ('B', 'dry powder.', true, 2), ('C', 'water.', false, 3), ('D', 'carbon dioxide.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The purpose of a slot in a wing is to', null, 'A slot lets high-energy air flow through to the upper surface, re-energising the boundary layer and delaying separation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'act as venturi, accelerate the air and re-energize boundary layer.', true, 1), ('B', 'provide housing for the slat.', false, 2), ('C', 'increase the stall speed.', false, 3), ('D', 'speed up the airflow and increase lift.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In semi-monocoque construction, compression loads are taken by', null, 'In semi-monocoque structures, stringers (longerons) carry the longitudinal compression and bending loads; the skin carries shear.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'frames.', false, 1), ('B', 'bulkheads.', false, 2), ('C', 'stringers.', true, 3), ('D', 'skin.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a free turbine:', null, 'In a free (power) turbine there is no mechanical connection to the compressor: it is driven by the gas stream alone.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'there is no mechanical connection with the compressor.', true, 1), ('B', 'None of the above.', false, 2), ('C', 'there is a direct drive with a free-wheel unit.', false, 3), ('D', 'there is a clutch between compressor and power output shaft.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What type of equation is this? ax² + bx + c = 0.', null, 'ax² + bx + c = 0 is the general quadratic equation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Quadratic equation.', true, 1), ('B', 'Gradient of the line.', false, 2), ('C', 'Polynomic equation.', false, 3), ('D', 'Linear', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The centre of gravity (c.g.) of an aircraft is adjusted by two weights, 10 kg and 5 kg, placed 4 m and 2 m aft of the c.g. At what distance from the c.g. must a 20 kg weight be added to balance the c.g.?', null, 'Moments about the c.g.: 10 × 4 + 5 × 2 = 50 kg·m aft; 20 × d = 50, so d = 2.5 m on the forward side.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.33m', false, 1), ('B', '4m', false, 2), ('C', '2m', false, 3), ('D', '2.5m', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A pressure gauge is fitted to a Dead Weight Tester. The piston area is 0.25 sq.in. and the total mass of the mass carrier and masses is 5lb. If the pressure gauge is accurate, what pressure in pounds per square inch (PSI) will it read?', null, 'p = F/A = 5 lb / 0.25 in² = 20 psi.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.5 psi', false, 1), ('B', '20 psi', true, 2), ('C', '200 psi', false, 3), ('D', '1.25 psi', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A NAND gate is called a universal logic element because', null, 'NAND (and NOR) gates can build every other gate, so any logic function can be realised with NAND alone.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'it is used by everybody.', false, 1), ('B', 'all the minimization techniques are applicable for optimum NAND gate realization.', false, 2), ('C', 'any logic function can be realized by NAND gates alone.', true, 3), ('D', 'many digital computers use NAND gates.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'At what point in an axial flow turbojet engine will the highest gas pressures occur?', null, 'The compressor delivery (outlet) has the highest pressure; pressure falls slightly through the burner and then across the turbine.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'At the compressor outlet.', true, 1), ('B', 'Within the burner section.', false, 2), ('C', 'At the exhaust outlet.', false, 3), ('D', 'At the turbine entrance.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What controls pitch and roll on a delta wing aircraft?', null, 'Elevons combine elevator and aileron functions on delta wings (pitch and roll).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Elevators', false, 1), ('B', 'Elevons', true, 2), ('C', 'Ailerons', false, 3), ('D', 'Rudder', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Technical drawings are normally drawn in 2D standard formats, but extra views are sometimes needed to show the shape of a part better.

a) What do you understand by Orthographic Projection Drawings? (1 mark)', 'a) Orthographic projection shows an object by two or more 2D views (front view, top view, side view) obtained by projecting from the object onto planes at right angles to each other, with projectors perpendicular to the plane. The views together give the true shape and size.', null, '[{"point": "Several 2D views (front, top, side) of an object drawn on mutually perpendicular planes by projectors perpendicular to each plane", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2019-s1', 1, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Technical drawings are normally drawn in 2D standard formats, but extra views are sometimes needed to show the shape of a part better.

b) Name three types of Pictorial Drawings frequently used by engineers. (1 mark)', 'b) Pictorial drawings show the object in one view that looks three-dimensional: isometric, oblique (cavalier, cabinet) and perspective drawings.', null, '[{"point": "Any three: isometric, oblique, perspective (axonometric)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2019-s1', 2, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Technical drawings are normally drawn in 2D standard formats, but extra views are sometimes needed to show the shape of a part better.

c) A pentagonal prism with side of base 25 mm and axis 50 mm long is resting on its base on the HP such that one of its rectangular faces is parallel to the VP and 10 mm away from it. Draw the projections of the prism. (3 marks)', 'c) Top view (plan): draw the xy line. Draw a regular pentagon of side 25 mm whose side nearest the viewer is parallel to xy and 10 mm below it (the face 10 mm from the VP). The pentagon is 40.5 mm wide across its widest corners and about 38.5 mm deep (circumradius 21.3 mm). Front view (elevation): the prism stands on its base on the HP, so the front view stands on xy and is 50 mm high. Project each corner of the plan upwards; the vertical edges appear at about ±20.2 mm and ±12.5 mm from the centre line, and the edge from the farthest corner (on the centre line) is hidden, drawn dashed. Draw a top line 50 mm above xy. Label the views F.V. and T.V.', null, '[{"point": "Top view: regular pentagon of side 25 mm with one side parallel to xy and 10 mm below it", "marks": 1}, {"point": "Front view: rectangle-type view 50 mm high standing on xy, width about 40.5 mm, vertical edges projected up from the top view", "marks": 1}, {"point": "Correct line types: hidden edge dashed, projectors, labels", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2019-s1', 3, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'a) A die is rolled. Find the probability that an odd number is obtained. (2 marks)', 'a) The sample space is {1, 2, 3, 4, 5, 6}; the odd numbers are 1, 3 and 5. P(odd) = 3/6 = 1/2 = 0.5.', null, '[{"point": "Favourable outcomes 1, 3, 5 = 3 out of 6", "marks": 1}, {"point": "P = 3/6 = 1/2 = 0.5", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2019-s2', 1, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'b) At Paro International Airport, on average 10 bird strikes with aircraft are reported annually. Calculate the probability of k = 0, 5 and 15 bird strikes in a year, assuming that the Poisson model is appropriate. (3 marks)', 'b) For a Poisson model P(k) = e^(−λ) λ^k / k! with λ = 10 per year.
P(0) = e⁻¹⁰ = 0.0000454.
P(5) = e⁻¹⁰ × 10⁵ / 5! = 0.0378.
P(15) = e⁻¹⁰ × 10¹⁵ / 15! = 0.0347.', null, '[{"point": "Poisson: P(k) = e^(−λ) λ^k / k!, λ = 10", "marks": 1}, {"point": "P(0) = e⁻¹⁰ = 4.54 × 10⁻⁵; P(5) = 0.0378", "marks": 1}, {"point": "P(15) = 0.0347", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2019-s2', 2, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'a) Consider an arbitrary number system with the independent digits 0, 1 and M. (i) What is the radix of this number system? (ii) List the first 10 numbers in this number system. (2 marks)', 'a) (i) Three independent digits are used, so the radix (base) is 3.
(ii) Counting like base 3 with digits 0, 1, M (M plays the role of 2): 0, 1, M, 10, 11, 1M, M0, M1, MM, 100.', null, '[{"point": "(i) Radix = 3 (three digits)", "marks": 1}, {"point": "(ii) 0, 1, M, 10, 11, 1M, M0, M1, MM, 100", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2019-s3', 1, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'b) Draw a circuit diagram corresponding to the Boolean expression A''B + (B + C)''. (3 marks)', 'b) Circuit for F = A''B + (B + C)'': pass A through a NOT gate and feed the result and B to an AND gate (gives A''B). Feed B and C to a NOR gate (gives (B + C)''). Feed the AND output and the NOR output to a two-input OR gate; its output is F. (The NOR gate may be drawn as an OR gate followed by a NOT gate.)', null, '[{"point": "A'' from a NOT gate, ANDed with B", "marks": 1}, {"point": "(B + C)'' from a NOR gate (or OR followed by NOT)", "marks": 1}, {"point": "Outputs of the AND gate and the NOR gate joined by an OR gate", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2019-s3', 2, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'a) An aircraft X with an elliptical wing was registered in Bhutan and made its maiden flight in Bhutanese airspace in 1997. Its maximum speed at 18,500 ft altitude was 362 mi/h. Its weight was 5820 lb, wing area 242 ft² and wing span 36.1 ft. Calculate the induced drag coefficient at this flight condition. (At this altitude the density is ρ = 0.0013329 slug/ft³; also assume τ = δ.) (4 marks)', 'a) V = 362 × 5280/3600 = 530.9 ft/s. Dynamic pressure q = ½ρV² = 0.5 × 0.0013329 × 530.9² = 187.9 lb/ft². In level flight L = W, so CL = W/(qS) = 5820/(187.9 × 242) = 0.128. Aspect ratio AR = b²/S = 36.1²/242 = 5.385. For an elliptical wing the span efficiency factor is 1 (τ = δ = 0), so CDi = CL²/(π AR) = 0.128²/(π × 5.385) = 9.7 × 10⁻⁴.', null, '[{"point": "V = 362 mi/h = 530.9 ft/s; q = ½ρV² = 187.9 lb/ft²", "marks": 1}, {"point": "CL = W/(q S) = 5820/(187.9 × 242) = 0.128", "marks": 1}, {"point": "AR = b²/S = 36.1²/242 = 5.385", "marks": 1}, {"point": "CDi = CL²/(π AR) (elliptical wing, e = 1) ≈ 9.7 × 10⁻⁴", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2019-s4', 1, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'b) To find the relevant dimensionless groups for the lift generated by incompressible flow past a given aerofoil profile, the relevant variables are: angle of incidence α (radian), freestream velocity V∞ (m/s), chord length c (m), air density ρ (kg/m³), air dynamic viscosity μ (N·s/m²) and lift per unit span L′ (N/m). How many unique fundamental dimensions are represented amongst these variables? (1 mark)', 'b) The variables contain three fundamental dimensions: mass [M], length [L] and time [T] (the angle is dimensionless). By the Buckingham Pi theorem, 6 variables − 3 dimensions = 3 dimensionless groups (for example α, the Reynolds number ρV∞c/μ and the lift coefficient L′/(½ρV∞²c)).', null, '[{"point": "Three: mass, length and time", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2019-s4', 2, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Approximately 80 percent of airplane accidents are due to human error (pilots, air traffic controllers, mechanics, etc.) and 20 percent are due to machine (equipment) failures. Aviation Human Factors is the silent relationship that exists between the person, machine and environment. Understanding this intangible relationship is often the key to determining the causation of an accident.
Human factors are issues affecting how people do their jobs. They are the social and personal skills, such as communication and decision making, which complement our technical skills. These are important for safe and efficient aviation.
The study of human factors involves applying scientific knowledge about the human body and mind to help understand human capabilities and limitations. Human factors knowledge can be used to reduce the likelihood of errors and build more error tolerant and more resilient systems.

Question 1: Define: (i) aircraft accident [3 marks]; (ii) aircraft incident [3 marks]; (iii) aircraft serious incident [4 marks]. (10 marks)', '(i) Aircraft accident (ICAO Annex 13): an occurrence associated with the operation of an aircraft, from the time any person boards it with the intention of flight until all persons have disembarked, in which a person is fatally or seriously injured, or the aircraft sustains damage or structural failure that adversely affects its strength, performance or flight characteristics and would normally require major repair, or the aircraft is missing or completely inaccessible.
(ii) Aircraft incident: an occurrence, other than an accident, associated with the operation of an aircraft which affects or could affect the safety of operation.
(iii) Serious incident: an incident involving circumstances indicating that an accident nearly occurred (for example a near collision, a runway incursion with a narrowly avoided collision, or a take-off or landing from a closed or occupied runway).', null, '[{"point": "(i) Accident: occurrence during operation (boarding to disembarking) in which a person is fatally or seriously injured, or the aircraft is substantially damaged or structurally failed, or is missing/inaccessible", "marks": 3}, {"point": "(ii) Incident: occurrence, other than an accident, that affects or could affect the safety of operation", "marks": 3}, {"point": "(iii) Serious incident: an incident whose circumstances show that an accident nearly occurred", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Re-laid: Question 2 of the paper (explain any TWO error models: PEAR, SHELL, Reason''s Swiss cheese, Dirty Dozen) repeats a live question and was dropped; Case I questions re-marked 10 + 8 + 20 + 12 = 50."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2019-case1', 1, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Approximately 80 percent of airplane accidents are due to human error (pilots, air traffic controllers, mechanics, etc.) and 20 percent are due to machine (equipment) failures. Aviation Human Factors is the silent relationship that exists between the person, machine and environment. Understanding this intangible relationship is often the key to determining the causation of an accident.
Human factors are issues affecting how people do their jobs. They are the social and personal skills, such as communication and decision making, which complement our technical skills. These are important for safe and efficient aviation.
The study of human factors involves applying scientific knowledge about the human body and mind to help understand human capabilities and limitations. Human factors knowledge can be used to reduce the likelihood of errors and build more error tolerant and more resilient systems.

Question 2: Classify each of the following aviation occurrences as an ERROR or a VIOLATION: (i) failure to follow published technical data or local instructions; (ii) inattention to detail or complacency; (iii) incorrectly installed hardware on an aircraft or engine; (iv) performing an unauthorised modification to the aircraft. (8 marks)', 'An error is an unintentional action or decision that does not achieve the intended result; a violation is a deliberate deviation from rules, procedures or approved practice.
(i) Failure to follow published technical data or local instructions: violation.
(ii) Inattention to detail or complacency: error (unintentional).
(iii) Incorrectly installed hardware: error (the person intended to install it correctly).
(iv) Performing an unauthorised modification: violation (deliberate and unauthorised).', null, '[{"point": "(i) Violation (deliberate departure from procedure)", "marks": 2}, {"point": "(ii) Error (unintentional)", "marks": 2}, {"point": "(iii) Error (unintentional slip/mistake)", "marks": 2}, {"point": "(iv) Violation (deliberate, unauthorised act)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Re-laid: Question 2 of the paper (explain any TWO error models: PEAR, SHELL, Reason''s Swiss cheese, Dirty Dozen) repeats a live question and was dropped; Case I questions re-marked 10 + 8 + 20 + 12 = 50."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2019-case1', 2, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Approximately 80 percent of airplane accidents are due to human error (pilots, air traffic controllers, mechanics, etc.) and 20 percent are due to machine (equipment) failures. Aviation Human Factors is the silent relationship that exists between the person, machine and environment. Understanding this intangible relationship is often the key to determining the causation of an accident.
Human factors are issues affecting how people do their jobs. They are the social and personal skills, such as communication and decision making, which complement our technical skills. These are important for safe and efficient aviation.
The study of human factors involves applying scientific knowledge about the human body and mind to help understand human capabilities and limitations. Human factors knowledge can be used to reduce the likelihood of errors and build more error tolerant and more resilient systems.

Question 3: Aviation personnel need to be mindful of many human and environmental factors to minimise human error and prevent incidents or accidents. Name and briefly explain at least (i) two human performance and limitation factors [10 marks]; (ii) two environmental factors [10 marks]. (20 marks)', '(i) Human performance and limitations:
1. Fatigue: tiredness from long duty, night work or disturbed circadian rhythm reduces alertness, memory and judgement and raises errors. Controlled by duty-time limits, rest, shift planning and napping.
2. Stress: high workload, time pressure or personal worries narrow attention and cause errors; acute stress can help short-term but chronic stress harms performance. Controlled by realistic planning, support, and training for peak workload.
(Others: complacency, poor communication, limited memory and attention, vision and hearing limits, lack of knowledge or assertiveness.)
(ii) Environmental factors:
1. Noise: high noise on the ramp or in the hangar masks communication, causes fatigue and can damage hearing. Controlled with hearing protection, quieter areas and clear hand signals.
2. Temperature and weather: heat, cold, rain and wind reduce dexterity, concentration and comfort and can make people rush; controlled with shelter, suitable clothing, breaks and scheduling.
(Others: poor lighting, vibration, cramped or unsafe workspace, hazardous materials.)', null, '[{"point": "(i) Two human factors named, e.g. fatigue, stress, complacency, communication, vision/hearing limits, memory, attention", "marks": 2}, {"point": "(i) Each explained with its effect and how to manage it", "marks": 8}, {"point": "(ii) Two environmental factors named, e.g. noise, temperature, lighting, weather, vibration, workspace", "marks": 2}, {"point": "(ii) Each explained with its effect and how to manage it", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Re-laid: Question 2 of the paper (explain any TWO error models: PEAR, SHELL, Reason''s Swiss cheese, Dirty Dozen) repeats a live question and was dropped; Case I questions re-marked 10 + 8 + 20 + 12 = 50."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2019-case1', 3, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Approximately 80 percent of airplane accidents are due to human error (pilots, air traffic controllers, mechanics, etc.) and 20 percent are due to machine (equipment) failures. Aviation Human Factors is the silent relationship that exists between the person, machine and environment. Understanding this intangible relationship is often the key to determining the causation of an accident.
Human factors are issues affecting how people do their jobs. They are the social and personal skills, such as communication and decision making, which complement our technical skills. These are important for safe and efficient aviation.
The study of human factors involves applying scientific knowledge about the human body and mind to help understand human capabilities and limitations. Human factors knowledge can be used to reduce the likelihood of errors and build more error tolerant and more resilient systems.

Question 4: The Deming wheel (plan-do-check-act) and feedback systems are essential in any aviation product or organisation for safety and continuous improvement. Briefly explain the following systems integrated in an aviation organisation: (i) Quality Management System [4 marks]; (ii) Safety Management System [4 marks]; (iii) Occurrence Reporting System [4 marks]. (12 marks)', '(i) Quality Management System (QMS): the organisation''s documented policies, procedures and responsibilities that make sure its products and services consistently meet customer and regulatory requirements. It uses the Deming (PDCA) cycle: plan procedures, carry them out, check by audits and inspections, and act with corrective and preventive action for continuous improvement.
(ii) Safety Management System (SMS): a systematic, organisation-wide approach to managing safety, with four components: safety policy and objectives, safety risk management (hazard identification and risk assessment), safety assurance (monitoring and measuring performance) and safety promotion (training and communication). It aims to find and control hazards before they cause accidents.
(iii) Occurrence Reporting System: a confidential, non-punitive system in which staff report incidents, errors and hazards. The reports are analysed for causes, trends and corrective actions and the lessons are shared with the organisation and the regulator, which feeds the SMS and QMS (a just culture encourages reporting).', null, '[{"point": "(i) QMS: planned system that ensures products and services meet requirements and standards; audits, corrective action, continuous improvement", "marks": 4}, {"point": "(ii) SMS: systematic approach to managing safety: policy, risk management, assurance, promotion", "marks": 4}, {"point": "(iii) Occurrence reporting: system for reporting incidents/hazards, investigating, finding causes, sharing lessons; just culture", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Re-laid: Question 2 of the paper (explain any TWO error models: PEAR, SHELL, Reason''s Swiss cheese, Dirty Dozen) repeats a live question and was dropped; Case I questions re-marked 10 + 8 + 20 + 12 = 50."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2019-case1', 4, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Assume you are one of the investigators of an aircraft accident. Read the accident scenario below of the runway overrun accident at Anytown City Airport and identify and list the active failures, the latent failures and the latent failures at the decision-making and line-management level.

Anytown City Airport accident scenario:
1. In the late hours of a summer Friday evening, while landing on a runway heavily contaminated with water, a twin-engine jet transport aircraft with four crew members and 65 passengers on board overran the westerly end of the runway at Anytown City airport. The aircraft came to rest in the mud a short distance beyond the end of the runway. There were no injuries to crew or passengers, and there was no apparent damage to the aircraft as a consequence of the overrun. However, a fire started and subsequently destroyed the aircraft.
2. Anytown City is a popular summer resort. The predominant weather for a typical summer day is low stratus and fog in the early morning, which gradually develops into convective cloud as the air warms. Severe thunderstorms are common in the early afternoon and persist until the late evening hours. The whole region where Anytown City is situated is "thunderstorm country" during summer.
3. The runway at Anytown is 4,520 feet long. It is a relatively wide runway with a steep downward slope to the west. The runway has poor construction and paving, and has lack of adequate drainage during rainy season. It is served by a low-power, short-range, non-directional beacon (NDB), unreliable in convective weather. Runway lighting is low-intensity, and there are no approach lights or visual approach aids. It is a classic "black-hole" approach during night landings. These were reported on numerous occasions by previous flight crew but no attempt was made to rectify the problem.
4. The flight had originated at the airline''s main base, 400 km away. This was the second-to-last flight for the flight crew that day. They had reported for duty at 1130 hours and were due to be relieved at 2200 hours. The crew had been flying a different schedule for the last three weeks. This was the beginning of a new four-day schedule on another route. It had been a typical summer afternoon, with thunderstorms throughout the entire region. Anytown City had been affected by thunderstorms during the early afternoon. No forecast was available, and the captain had elected to delay the departure.
5. The flight schedule was very tight, working on a turnaround time of 15 minutes, and the captain''s decision to delay created a number of additional delays for subsequent flights. The dispatcher working the flight did not bring to the flight crew''s attention the need to consider a contaminated runway operation at Anytown, and did not review the landing performance limitations with them. After a long delay, the captain decided to add contingency fuel and depart.
6. Visual conditions were present at Anytown, although there were thunderstorms in the vicinity of the airport, as well as a persistent drizzle. With no other reported traffic, they were cleared for a night visual approach. After touchdown, the aircraft hydroplaned and overran the end of the runway slightly above taxiing speed.
7. The captain was a very experienced pilot. He had been with the airline for many years, accumulating several thousand hours of flying time as a first officer in two other types of large jet aircraft. However, he had limited experience with the aircraft type he was flying on the night of the accident. He had not had the occasion to fly into Anytown before because the larger aircraft types he had been flying previously did not operate into Anytown. This was his first month as a captain. He was a well-balanced individual, with no personal or professional behavioural extremes.
8. At the time of the accident the first officer was very inexperienced. He had recently been hired by the airline and had only been flying on the line for about a month. He had flown into Anytown on two other occasions with another captain, but only during the day. His training records indicated standard performance during induction into the airline''s operations.

Question 1: Identify and list the active failures: the factors directly causing the accident. (20 marks)', 'Active failures are unsafe acts by the people at the sharp end whose effects are felt at once:
1. The aircraft landed on a runway heavily contaminated with water and hydroplaned; the crew did not allow for the reduced braking action.
2. The crew accepted a night visual approach in thunderstorms and drizzle to a short, wet runway without visual aids, instead of choosing a safer option (hold, divert or different approach).
3. The captain did not check landing performance for a contaminated runway (and the dispatcher also did not bring it up).
4. The aircraft touched down and overran the end of the runway at slightly above taxi speed, ending in soft mud, where a fire started and destroyed the aircraft.
5. Decisions made under time pressure: the captain''s delayed departure with no forecast available, and the choice to add contingency fuel (more landing weight) and carry on despite thunderstorms at the destination.', null, '[{"point": "Landing on a runway heavily contaminated with water at night; hydroplaning", "marks": 5}, {"point": "Captain''s decisions: accepting a night visual approach, landing without checking the contaminated-runway landing performance", "marks": 5}, {"point": "Delay and rush: tight schedule pressure, no forecast, add contingency fuel and depart", "marks": 5}, {"point": "Aircraft overran the end of the runway at taxiing speed; fire in the mud", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2019-case2', 1, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Assume you are one of the investigators of an aircraft accident. Read the accident scenario below of the runway overrun accident at Anytown City Airport and identify and list the active failures, the latent failures and the latent failures at the decision-making and line-management level.

Anytown City Airport accident scenario:
1. In the late hours of a summer Friday evening, while landing on a runway heavily contaminated with water, a twin-engine jet transport aircraft with four crew members and 65 passengers on board overran the westerly end of the runway at Anytown City airport. The aircraft came to rest in the mud a short distance beyond the end of the runway. There were no injuries to crew or passengers, and there was no apparent damage to the aircraft as a consequence of the overrun. However, a fire started and subsequently destroyed the aircraft.
2. Anytown City is a popular summer resort. The predominant weather for a typical summer day is low stratus and fog in the early morning, which gradually develops into convective cloud as the air warms. Severe thunderstorms are common in the early afternoon and persist until the late evening hours. The whole region where Anytown City is situated is "thunderstorm country" during summer.
3. The runway at Anytown is 4,520 feet long. It is a relatively wide runway with a steep downward slope to the west. The runway has poor construction and paving, and has lack of adequate drainage during rainy season. It is served by a low-power, short-range, non-directional beacon (NDB), unreliable in convective weather. Runway lighting is low-intensity, and there are no approach lights or visual approach aids. It is a classic "black-hole" approach during night landings. These were reported on numerous occasions by previous flight crew but no attempt was made to rectify the problem.
4. The flight had originated at the airline''s main base, 400 km away. This was the second-to-last flight for the flight crew that day. They had reported for duty at 1130 hours and were due to be relieved at 2200 hours. The crew had been flying a different schedule for the last three weeks. This was the beginning of a new four-day schedule on another route. It had been a typical summer afternoon, with thunderstorms throughout the entire region. Anytown City had been affected by thunderstorms during the early afternoon. No forecast was available, and the captain had elected to delay the departure.
5. The flight schedule was very tight, working on a turnaround time of 15 minutes, and the captain''s decision to delay created a number of additional delays for subsequent flights. The dispatcher working the flight did not bring to the flight crew''s attention the need to consider a contaminated runway operation at Anytown, and did not review the landing performance limitations with them. After a long delay, the captain decided to add contingency fuel and depart.
6. Visual conditions were present at Anytown, although there were thunderstorms in the vicinity of the airport, as well as a persistent drizzle. With no other reported traffic, they were cleared for a night visual approach. After touchdown, the aircraft hydroplaned and overran the end of the runway slightly above taxiing speed.
7. The captain was a very experienced pilot. He had been with the airline for many years, accumulating several thousand hours of flying time as a first officer in two other types of large jet aircraft. However, he had limited experience with the aircraft type he was flying on the night of the accident. He had not had the occasion to fly into Anytown before because the larger aircraft types he had been flying previously did not operate into Anytown. This was his first month as a captain. He was a well-balanced individual, with no personal or professional behavioural extremes.
8. At the time of the accident the first officer was very inexperienced. He had recently been hired by the airline and had only been flying on the line for about a month. He had flown into Anytown on two other occasions with another captain, but only during the day. His training records indicated standard performance during induction into the airline''s operations.

Question 2: Identify and list the latent failures: the pre-conditions hidden within the system that contributed indirectly to the accident. (15 marks)', 'Latent failures are conditions that stayed hidden in the system until combined with active failures:
1. Runway: only 4,520 ft long, steep downward slope to the west, poor construction and paving and inadequate drainage, so it floods and hydroplaning is likely.
2. Aids: low-power, short-range NDB unreliable in convective weather; low-intensity runway lighting; no approach lights or visual approach aids, so a black-hole approach at night.
3. Crew experience: captain in his first month as a captain, limited time on type and never into Anytown; first officer very inexperienced (about a month on the line, only daytime visits).
4. Crew fatigue and workload: on duty since 1130, new four-day schedule after three weeks on a different one, delayed flight.
5. Environment: Anytown is thunderstorm country in summer and a tight 15-minute turnaround added schedule pressure.', null, '[{"point": "Runway: short (4,520 ft), steep downslope to the west, poor paving and drainage", "marks": 4}, {"point": "Poor navigation and visual aids: unreliable NDB, low-intensity lighting, no approach lights, black-hole approach", "marks": 4}, {"point": "Crew: new captain on type and at Anytown, inexperienced first officer, fatigue/change of schedule/long duty", "marks": 4}, {"point": "Weather and operational: thunderstorm country, tight turnaround", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2019-case2', 2, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Assume you are one of the investigators of an aircraft accident. Read the accident scenario below of the runway overrun accident at Anytown City Airport and identify and list the active failures, the latent failures and the latent failures at the decision-making and line-management level.

Anytown City Airport accident scenario:
1. In the late hours of a summer Friday evening, while landing on a runway heavily contaminated with water, a twin-engine jet transport aircraft with four crew members and 65 passengers on board overran the westerly end of the runway at Anytown City airport. The aircraft came to rest in the mud a short distance beyond the end of the runway. There were no injuries to crew or passengers, and there was no apparent damage to the aircraft as a consequence of the overrun. However, a fire started and subsequently destroyed the aircraft.
2. Anytown City is a popular summer resort. The predominant weather for a typical summer day is low stratus and fog in the early morning, which gradually develops into convective cloud as the air warms. Severe thunderstorms are common in the early afternoon and persist until the late evening hours. The whole region where Anytown City is situated is "thunderstorm country" during summer.
3. The runway at Anytown is 4,520 feet long. It is a relatively wide runway with a steep downward slope to the west. The runway has poor construction and paving, and has lack of adequate drainage during rainy season. It is served by a low-power, short-range, non-directional beacon (NDB), unreliable in convective weather. Runway lighting is low-intensity, and there are no approach lights or visual approach aids. It is a classic "black-hole" approach during night landings. These were reported on numerous occasions by previous flight crew but no attempt was made to rectify the problem.
4. The flight had originated at the airline''s main base, 400 km away. This was the second-to-last flight for the flight crew that day. They had reported for duty at 1130 hours and were due to be relieved at 2200 hours. The crew had been flying a different schedule for the last three weeks. This was the beginning of a new four-day schedule on another route. It had been a typical summer afternoon, with thunderstorms throughout the entire region. Anytown City had been affected by thunderstorms during the early afternoon. No forecast was available, and the captain had elected to delay the departure.
5. The flight schedule was very tight, working on a turnaround time of 15 minutes, and the captain''s decision to delay created a number of additional delays for subsequent flights. The dispatcher working the flight did not bring to the flight crew''s attention the need to consider a contaminated runway operation at Anytown, and did not review the landing performance limitations with them. After a long delay, the captain decided to add contingency fuel and depart.
6. Visual conditions were present at Anytown, although there were thunderstorms in the vicinity of the airport, as well as a persistent drizzle. With no other reported traffic, they were cleared for a night visual approach. After touchdown, the aircraft hydroplaned and overran the end of the runway slightly above taxiing speed.
7. The captain was a very experienced pilot. He had been with the airline for many years, accumulating several thousand hours of flying time as a first officer in two other types of large jet aircraft. However, he had limited experience with the aircraft type he was flying on the night of the accident. He had not had the occasion to fly into Anytown before because the larger aircraft types he had been flying previously did not operate into Anytown. This was his first month as a captain. He was a well-balanced individual, with no personal or professional behavioural extremes.
8. At the time of the accident the first officer was very inexperienced. He had recently been hired by the airline and had only been flying on the line for about a month. He had flown into Anytown on two other occasions with another captain, but only during the day. His training records indicated standard performance during induction into the airline''s operations.

Question 3: Identify and list the latent failures that existed at the decision-making and line-management level. (15 marks)', 'Latent failures at management level (organisation, airline and airport/regulator):
1. The airport operator and authorities did not act on repeated reports by previous crews about the unreliable NDB, low-intensity lighting, lack of approach lights, poor paving and drainage.
2. The airline set a very tight flight schedule (15-minute turnaround) which pushed crews to avoid or shorten delays.
3. Crew pairing and training: a captain in his first month and a first officer with a month''s experience were rostered together on an unfamiliar route and airport, without route qualification or extra briefing; the schedule change and long duty day were not managed against fatigue.
4. Dispatch procedures were weak: the dispatcher did not raise contaminated-runway operation or review landing performance limits; no weather forecast was available for the airfield.
5. No effective safety management or hazard-reporting system closed these gaps, and the regulator did not require runway and navigation-aid standards to be met.', null, '[{"point": "Management ignored repeated crew reports of the poor runway, NDB and lighting: no action to rectify", "marks": 5}, {"point": "Tight schedules with a 15-minute turnaround; no allowance for weather delay", "marks": 4}, {"point": "Crew assignment and training: inexperienced captain/first officer paired and sent to a demanding airport without route briefing or checks", "marks": 3}, {"point": "Dispatch and weather: no forecast available; dispatcher did not review contaminated-runway performance limits; poor procedures", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Aeronautical Engineering", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-aero2019-case2', 3, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which gas is used to fill modern airships because it is lifting and non-flammable?', null, 'Helium is the second-lightest gas and does not burn; hydrogen is lighter but flammable.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Oxygen', false, 1), ('B', 'Methane', false, 2), ('C', 'Helium', true, 3), ('D', 'Hydrogen', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT one of the ''Dirty Dozen'' human factors that lead to maintenance error?', null, 'The Dirty Dozen include lack of communication, complacency, lack of knowledge, distraction, lack of teamwork, fatigue, lack of resources, pressure, lack of assertiveness, stress, lack of awareness and norms; good lighting is not one.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Excellent lighting', true, 1), ('B', 'Pressure', false, 2), ('C', 'Complacency', false, 3), ('D', 'Lack of teamwork', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The output of a two-input NOR gate is 1 only when', null, 'NOR = NOT(A + B): the output is 1 only when A = 0 and B = 0.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'either input is 1', false, 1), ('B', 'the inputs are different', false, 2), ('C', 'both inputs are 0', true, 3), ('D', 'both inputs are 1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The total permissible variation in the size of a manufactured dimension is called', null, 'Tolerance is the permitted variation of a dimension (upper limit minus lower limit); allowance is the intended difference between mating parts.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'clearance', false, 1), ('B', 'interference', false, 2), ('C', 'allowance', false, 3), ('D', 'tolerance', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ACARS stands for', null, 'ACARS is the digital datalink that sends short messages between aircraft and ground stations.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Aircraft Cabin Air Regulation System', false, 1), ('B', 'Aircraft Communications Addressing and Reporting System', true, 2), ('C', 'Automatic Control And Recording Sensor', false, 3), ('D', 'Air Cargo Accounting and Routing Service', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A three-terminal variable resistor used as an adjustable voltage divider is called a', null, 'A potentiometer has two fixed end terminals and a sliding wiper that gives an adjustable output voltage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'aeronautical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Aeronautical Engineering): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'aeronautical-engineering'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'varistor', false, 1), ('B', 'thermistor', false, 2), ('C', 'capacitor', false, 3), ('D', 'potentiometer', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
commit;

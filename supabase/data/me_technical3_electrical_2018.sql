-- ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'electrical-engineering', 'Electrical Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'electrical-engineering-2025') is null then raise exception 'unknown specialisation electrical-engineering-2025'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two electric bulbs have transparent filament of same thickness and material composition. If one of them generates 60W and other one with 100W, then', null, 'At the same voltage P = V squared / R, so the 60 W lamp has the higher resistance, i.e. the longer (same thickness) filament.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '60W lamp filament has longer length.', true, 1), ('B', '100W lamp filament has longer length.', false, 2), ('C', 'Both the lamps have equal length of filament.', false, 3), ('D', '60W lamp filament has shorter length.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The path of magnetic flux in a transformer should have', null, 'The core gives the flux an easy path: low reluctance means a small magnetising current.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'High reactance', false, 1), ('B', 'Low reluctance', true, 2), ('C', 'Low resistance', false, 3), ('D', 'Low impedance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What should be the permittivity of the dielectric medium to obtain the high value of capacitance?', null, 'C = permittivity x area / distance, so a high-permittivity dielectric gives a high capacitance.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Low', false, 1), ('B', 'Unity', false, 2), ('C', 'Zero', false, 3), ('D', 'High', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In analysing a hydropower site, it is found that the turbines should rotate close to 350 rpm. If the directly coupled generators must generate a frequency of 60 Hz, what is the number of poles on the rotor?', null, 'N = 120 f / P: 20 poles give 360 rpm, the closest even pole number to 350 rpm (22 poles give 327 rpm, 24 poles 300 rpm).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25', false, 1), ('B', '24', false, 2), ('C', '20', true, 3), ('D', '22', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Maxwell-Wien Bridge is used for measuring:', null, 'The Maxwell-Wien bridge measures inductance (a Schering bridge measures capacitance and dielectric loss).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Inductance', true, 1), ('B', 'Phase angle', false, 2), ('C', 'Capacitance', false, 3), ('D', 'Dielectric loss', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The possible voltage and current phasors for the circuit shown (an AC source V connected to an inductor L, current I) would be:', null, 'In a purely inductive circuit the current lags the voltage by 90 degrees (V on the right, I pointing down).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), '/papers/me/tech3-electrical-2018-phasor.png')
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'V and I are in phase (arrows in the same direction)', false, 1), ('B', 'I leads V by 90 degrees (V to the right, I pointing up)', false, 2), ('C', 'I lags V by 90 degrees (V to the right, I pointing down)', true, 3), ('D', 'I lags V by a small angle (about 20 degrees)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In series circuit which of the following will remain same in all parts of circuit?', null, 'In a series circuit the same current flows through every part; voltage and power divide.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Resistance', false, 1), ('B', 'Current', true, 2), ('C', 'Voltage', false, 3), ('D', 'Power', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'High inductive load can result in:', null, 'An inductive load draws lagging reactive power (kvar) from the supply.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Drawing less current.', false, 1), ('B', 'Less voltage-drop in the power line.', false, 2), ('C', 'Drawing more reactive power.', true, 3), ('D', 'Drawing more active power.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Wattless current is said to flow when phase angle between voltage and current is:', null, 'Wattless (reactive) current is 90 degrees out of phase with the voltage, so it does no work.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '60 o', false, 1), ('B', '90o', true, 2), ('C', '180 o', false, 3), ('D', '0 o', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For low head and large discharge, the hydraulic turbine used is:', null, 'A Kaplan (propeller type) turbine suits low head and large discharge.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Francis Turbine', false, 1), ('B', 'Kaplan Turbine', true, 2), ('C', 'Pelton Turbine', false, 3), ('D', 'Micro turbine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the output of the gate below for the inputs 00, 01, 10 and 11 (in that order)?', null, 'A NAND gate gives 0 only when both inputs are 1: outputs 1 1 1 0 for inputs 00, 01, 10, 11.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), '/papers/me/tech3-electrical-2018-gate.png')
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1 0 1 0', false, 1), ('B', '0 0 0 1', false, 2), ('C', '1 1 1 0', true, 3), ('D', '0 1 0 1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following logic gates with two inputs will generate the outputs as 1 0 0 0', null, 'A NOR gate gives 1 only when both inputs are 0: outputs 1 0 0 0.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'NOR gates', true, 1), ('B', 'NOT gates', false, 2), ('C', 'XOR gates', false, 3), ('D', 'OR gates', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Please calculate the equivalent capacitance of the five (5) capacitors that are connected in series having value of 5 microfarads each:', null, 'Series capacitors: 1/C = 5 x (1/5), so C = 1 microfarad.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25 microfarad', false, 1), ('B', '15 microfarad', false, 2), ('C', '5 microfarad', false, 3), ('D', '1 microfarad', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The voltage induced in an inductor is', null, 'v = L di/dt: inductance times the rate of change of current.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Product of its inductance and rate of change of current passing through it.', true, 1), ('B', 'Ratio of its current passing through it to its inductance.', false, 2), ('C', 'Ratio of its inductance to current passing through it.', false, 3), ('D', 'Product of its inductance and current passing through it.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Root Mean Square (RMS) value is defined based on which of the following?', null, 'The RMS value of an AC is the DC value that produces the same heating effect.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Frequency', false, 1), ('B', 'Charge transfer rate', false, 2), ('C', 'Heating effect', true, 3), ('D', 'Resistive value', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a AC - RLC series circuit, the voltage across the resistor, inductor and capacitor are 5V, 2V and 2V respectively. What would be the total voltage?', null, 'V = square root of (5 squared + (2 - 2) squared) = 5 V; the inductor and capacitor voltages cancel.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25V', false, 1), ('B', '5V', true, 2), ('C', '4V', false, 3), ('D', '2V', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The frequency of EMF generated by the generator depends upon its', null, 'f = N P / 120: the frequency depends on both speed and number of poles.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Speed', false, 1), ('B', 'The supply voltage', false, 2), ('C', 'Number poles', false, 3), ('D', 'Both the speed and number of poles', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If frequency is increased, then the skin effect will', null, 'Skin effect increases with frequency: current crowds toward the surface of the conductor.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'decrease.', false, 1), ('B', 'increase.', true, 2), ('C', 'remain constant.', false, 3), ('D', 'fluctuate at a wavelength of increased frequency.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following decides the insulation level of 400kV lines?', null, 'For EHV lines of about 400 kV and above, switching over-voltages decide the insulation level.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Switching over-voltages', true, 1), ('B', 'Skin effect', false, 2), ('C', 'Radio interferences', false, 3), ('D', 'Lightning voltages', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Due to corona,', null, 'Corona causes radio interference, power loss and a rise in charging current.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Interference increases', false, 1), ('B', 'Power loss increases', false, 2), ('C', 'All of the above', true, 3), ('D', 'Charging current increases', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 500 V DC shunt motor draws a line current of 5 A at light load. The armature resistance is 0.15 ohm and the field resistance is 200 ohm. Determine the efficiency of the machine running as a generator delivering a load current of 40 A. (5 marks)', 'Light-load test of the machine as a motor: input = 500 x 5 = 2500 W. Field current If = 500 / 200 = 2.5 A, so armature current = 5 - 2.5 = 2.5 A. Field loss = 500 x 2.5 = 1250 W; armature copper loss = 2.5 squared x 0.15 = 0.94 W. The rest is the constant (iron, friction and windage) loss = 2500 - 1250 - 0.94 = 1249 W, taken as the same when it runs as a generator at 500 V.
As a generator at 500 V delivering IL = 40 A: Ish = 2.5 A, so Ia = 40 + 2.5 = 42.5 A. Armature copper loss = 42.5 squared x 0.15 = 270.9 W. Field loss = 1250 W. Constant loss = 1249 W. Total loss = 2770 W.
Output = 500 x 40 = 20,000 W. Input = 20,000 + 2770 = 22,770 W. Efficiency = 20,000 / 22,770 = 0.878 = 87.8 %.', null, '[{"point": "Motor no-load test: field current 2.5 A, armature current 2.5 A; input 500 x 5 = 2500 W; field loss 1250 W, armature copper loss 0.94 W, so constant (rotational) loss = 1249 W", "marks": 2}, {"point": "Generator: field current 2.5 A, armature current Ia = 40 + 2.5 = 42.5 A; armature copper loss = 42.5 squared x 0.15 = 270.9 W; field loss 1250 W", "marks": 1.5}, {"point": "Output 500 x 40 = 20,000 W; total losses 270.9 + 1250 + 1249 = 2770 W; input 22,770 W; efficiency = 20,000 / 22,770 = 87.8 %", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The following data are given for a 300 kW, 600 V long-shunt compound generator: shunt field resistance 75 ohm; armature resistance (including brushes) 0.03 ohm; commutating (interpole) field winding resistance 0.011 ohm; series field resistance 0.012 ohm; divertor resistance 0.036 ohm.

a) Draw the circuit diagram of the generator (describe the connections). (2 marks)', 'a) Circuit: the armature, the commutating (interpole) winding and the series field winding are connected in series; the divertor resistor (0.036 ohm) is connected in parallel with the series field only. The shunt field (75 ohm) is connected across the whole of this series branch, that is, across the load terminals (long shunt), and the load is connected to the same two terminals.', null, '[{"point": "Armature in series with the commutating winding and with the series field (the divertor connected across the series field); this whole branch is in parallel with the shunt field, and the combination feeds the load terminals (long shunt)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2018-s3', 1, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The following data are given for a 300 kW, 600 V long-shunt compound generator: shunt field resistance 75 ohm; armature resistance (including brushes) 0.03 ohm; commutating (interpole) field winding resistance 0.011 ohm; series field resistance 0.012 ohm; divertor resistance 0.036 ohm.

b) When the machine delivers full load, calculate the voltage generated by the armature and the power generated by the armature. (3 marks)', 'b) Full-load current IL = 300,000 / 600 = 500 A. Shunt field current Ish = 600 / 75 = 8 A. Armature current Ia = 500 + 8 = 508 A. The series field and divertor are in parallel: 0.012 x 0.036 / (0.012 + 0.036) = 0.009 ohm. Total resistance in the armature circuit = 0.03 + 0.011 + 0.009 = 0.05 ohm. Voltage drop = 508 x 0.05 = 25.4 V. Generated voltage Eg = 600 + 25.4 = 625.4 V. Power generated by the armature = Eg x Ia = 625.4 x 508 = 317,703 W, about 317.7 kW.', null, '[{"point": "Load current 300,000 / 600 = 500 A; Ish = 600 / 75 = 8 A; Ia = 508 A; series field with divertor 0.012 x 0.036 / (0.012 + 0.036) = 0.009 ohm", "marks": 1}, {"point": "Internal drop = 508 x (0.03 + 0.011 + 0.009) = 25.4 V; generated voltage Eg = 600 + 25.4 = 625.4 V", "marks": 1}, {"point": "Power generated = Eg x Ia = 625.4 x 508 = 317.7 kW", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2018-s3', 2, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What do you understand by MCB (miniature circuit breaker), MCCB (moulded case circuit breaker), ELCB (earth leakage circuit breaker) and RCCB (residual current circuit breaker)? Why is an RCCB preferred over an ELCB? (5 marks)', 'MCB: a small automatic switch (rated up to about 100 A) that opens a circuit on overload (thermal bimetal element) and on short circuit (magnetic coil). The trip current is fixed. Used for final sub-circuits of buildings.
MCCB: a bigger breaker in a moulded insulating case (up to about 1600-2500 A and higher fault-breaking capacity) whose thermal and magnetic trip levels can be adjusted; used in main distribution boards, feeders and for motors.
ELCB: the older voltage-operated earth leakage breaker. A trip coil is connected between the metal frame of the equipment and a separate earth electrode; if the frame becomes live above a safe voltage (about 50 V) the coil trips the breaker. It senses only leakage to the frame that is connected to it and depends on a good earth electrode.
RCCB (residual current device): a current-operated breaker. The phase and neutral conductors pass through a core-balance transformer; in a healthy circuit the currents are equal and opposite and the flux is zero. A leakage (for example through a person) makes the currents unequal, and the residual current drives a trip coil. A 30 mA RCCB protects people against shock.
Why RCCB is preferred: it responds to any leakage current to earth, wherever it flows, without relying on a separate earth electrode; it is much more sensitive (10-300 mA), more reliable, and does not trip falsely because of stray voltages. Note: an RCCB gives no overload or short-circuit protection, so it is used together with an MCB (or as an RCBO).', null, '[{"point": "MCB: small thermal-magnetic breaker (up to about 100 A) for overload and short-circuit protection of final circuits; fixed trip setting", "marks": 1}, {"point": "MCCB: larger moulded-case breaker (up to about 1600-2500 A) with adjustable thermal and magnetic trip settings and a higher breaking capacity, for feeders and motors", "marks": 1}, {"point": "ELCB: older voltage-operated device; senses a voltage (above about 50 V) on the earthed metal body through a coil to the earth electrode and trips", "marks": 1}, {"point": "RCCB: current-operated; a core-balance (differential) transformer compares phase and neutral currents and trips when the difference (leakage, 30 mA for personal protection) appears", "marks": 1}, {"point": "RCCB preferred: needs no earth electrode as sensing reference, detects leakage current wherever it flows, more sensitive and reliable, fewer nuisance trips; it does not protect against overload (use with an MCB or an RCBO)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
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
  values ('ME', 'passage', 'CASE I
You are one of the newly selected electrical engineers in the Department of Hydropower and Power System, Ministry of Economic Affairs. The Department is selecting the best candidate among the newly recruited electrical engineers to depute as an "official on special assignment" for a year to hydropower plants in the country and to the Bhutan Power Corporation Limited, to enhance knowledge in hydropower generation and power system operation. The newly recruited engineers are therefore examined on their fundamental knowledge of power system engineering. Assuming you are one of the candidates, answer the following.

1. Explain the working principle of the distance relay. From the perspective of distance relaying, explain the zone protection system of power transmission lines, including the zone 1, zone 2 and zone 3 settings. (4+6 marks) (10 marks)', 'Principle: a distance (impedance) relay takes the voltage and current at the relay point and finds the apparent impedance Z = V / I. In normal service this is large (load impedance). In a fault the voltage falls and the current rises, so Z falls to the line impedance up to the fault. As the line impedance per km is constant, the measured impedance is proportional to the distance to the fault. The relay trips when the measured impedance enters its set characteristic (reach), for example a mho or quadrilateral characteristic, so its operation does not depend on the fault current magnitude.
Zones (stepped distance protection): Zone 1 is set to reach about 80-85 % of the protected line and trips instantly; the 15-20 % margin avoids over-reaching because of errors in CT, VT and line data. Zone 2 reaches 100 % of the protected line plus about 50 % of the shortest adjacent line (about 120 % of the line); it covers the last part of the line that zone 1 misses and gives backup to the adjacent line, with a time delay of about 0.3-0.5 s so that adjacent zone 1 relays clear their own faults first. Zone 3 covers the protected line plus the whole of the longest adjacent line (with a margin, about 120-125 % of the sum), with a longer delay (about 1 s or more); it is remote backup if an adjacent breaker or relay fails. Zone 3 settings must be checked against load impedance and power swings.', null, '[{"point": "Principle: relay measures impedance Z = V / I at its location; line impedance is proportional to distance, so the relay operates when the measured Z is less than the set reach (fault inside the zone)", "marks": 4}, {"point": "Zone 1: about 80-85 % of the protected line, instantaneous (no intentional delay)", "marks": 2}, {"point": "Zone 2: 100 % of the protected line plus about 50 % of the shortest adjacent line (about 120 % of the line), time delay about 0.3-0.5 s; covers the end of the line and backs up the next section", "marks": 2}, {"point": "Zone 3: protected line plus 100 % of the longest adjacent line plus margin, delay about 1 s or more; remote backup for adjacent lines and buses", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2018-case1', 1, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
You are one of the newly selected electrical engineers in the Department of Hydropower and Power System, Ministry of Economic Affairs. The Department is selecting the best candidate among the newly recruited electrical engineers to depute as an "official on special assignment" for a year to hydropower plants in the country and to the Bhutan Power Corporation Limited, to enhance knowledge in hydropower generation and power system operation. The newly recruited engineers are therefore examined on their fundamental knowledge of power system engineering. Assuming you are one of the candidates, answer the following.

2. Explain in detail what you understand by (i) the excitation system, (ii) under-excitation and (iii) over-excitation of a synchronous hydro-generator that is connected to the grid. (12 marks)', '(i) The excitation system supplies the direct current to the rotor (field) winding that creates the main magnetic flux. It consists of an exciter (static, with a rectifier transformer and thyristors; brushless, with a rotating diode bridge; or a DC machine), the automatic voltage regulator (AVR), limiters and protection. For a generator on the grid the real power is set by the turbine (governor), while the field current determines the internal emf and therefore the reactive power exchanged with the grid and the terminal voltage. A fast excitation system also improves transient stability and damps oscillations (power system stabiliser).
(ii) Under-excitation: the field current is smaller than the value that gives unity power factor, so the internal emf is smaller than the grid voltage; the generator then absorbs reactive power from the grid (leading power factor) and the terminal voltage tends to drop. It is limited by the stator end-core heating and by the steady-state stability limit; if the excitation is too low or lost, the machine can pull out of step. It is controlled by an under-excitation limiter, and loss-of-excitation relay protection trips the unit.
(iii) Over-excitation: the field current is larger than the unity power factor value; the internal emf exceeds the grid voltage and the generator delivers reactive power (lagging power factor) to the grid, raising the voltage. It is limited by rotor field winding heating (the capability curve) and the stator current limit; an over-excitation limiter and over-fluxing (V/Hz) protection protect the unit. Hydro generators are often over-excited at peak load to support the voltage.', null, '[{"point": "(i) Excitation system: supplies DC field current to the rotor winding (static exciter, brushless exciter or DC exciter) and with the AVR controls the terminal voltage and the reactive power output; also supports stability", "marks": 4}, {"point": "(ii) Under-excitation: field current lower than that needed for unity power factor; the generator absorbs reactive power (operates at leading power factor), the terminal voltage tends to fall; limits: stator end-region heating, loss of synchronism (stability limit); under-excitation limiter and loss-of-excitation protection", "marks": 4}, {"point": "(iii) Over-excitation: field current higher than that needed for unity power factor; the generator delivers (supplies) reactive power to the grid (lagging power factor) and supports voltage; limits: rotor field heating, over-excitation limiter and V/Hz protection", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2018-case1', 2, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
You are one of the newly selected electrical engineers in the Department of Hydropower and Power System, Ministry of Economic Affairs. The Department is selecting the best candidate among the newly recruited electrical engineers to depute as an "official on special assignment" for a year to hydropower plants in the country and to the Bhutan Power Corporation Limited, to enhance knowledge in hydropower generation and power system operation. The newly recruited engineers are therefore examined on their fundamental knowledge of power system engineering. Assuming you are one of the candidates, answer the following.

3. Extra-high voltage (EHV) transmission lines (for example 400 kV) carry power over long distances, so they have significant shunt capacitances. (i) Explain the shunt capacitance generated between the individual phases (the phase conductors). (4 marks) (ii) Explain the shunt capacitance between the lines (phase conductors) and the ground/earth. (4 marks) (iii) A 63 MVAR shunt reactor is connected to the bus of the 1020 MW Tala Hydropower Plant. Explain the purpose of the shunt reactor in power system operation, considering the case of the Tala plant. (5 marks) (13 marks)', '(i) Capacitance between phases: any two phase conductors are at different potentials and are separated by air (the dielectric), so they behave as the plates of a capacitor. The capacitance grows with the conductor diameter and the line length and falls with the spacing between the conductors. When the line is energised, an AC charging current flows between the phases through this capacitance, even if no load is connected.
(ii) Capacitance to earth: each phase conductor and the ground (a conducting plane) form a capacitor with air as the dielectric; it increases with larger conductor size and lower height above the ground. The charging current of each phase is Ic = V w C, and the line generates reactive power Q = V squared w C. On a long, lightly loaded EHV line this charging current (and reactive power) is large; it flows through the line inductance and raises the voltage at the receiving end above the sending end value (Ferranti effect).
(iii) Purpose of the shunt reactor: a shunt reactor is an inductor connected in parallel with the system; it absorbs reactive power. The Tala plant (1020 MW) exports power over long 400 kV lines, which generate much reactive power by line charging, especially at light load or when a line is charged from the plant end. The 63 MVAR reactor absorbs the surplus reactive power, limits the voltage rise (Ferranti effect) and the switching over-voltages, keeps the bus voltage within the permitted range, and spares the generators from running heavily under-excited (which would risk stability and stator end heating). It is switched in at light load and out at heavy load.', null, '[{"point": "(i) Two phase conductors at different potentials separated by air form a capacitor; the capacitance depends on the conductor size, spacing and line length; it is the same idea as for a pair of parallel wires and causes charging current between phases", "marks": 4}, {"point": "(ii) Each conductor and the earth (a conducting plane) form a capacitor with air as dielectric; capacitance to earth rises with a lower height and larger conductor size; charging current Ic = V wC flows, giving reactive power generation V squared wC per phase; raises voltage at light load (Ferranti effect)", "marks": 4}, {"point": "(iii) Reactor absorbs the excess reactive power (line charging) at light load / during energisation, limits the voltage rise and switching over-voltages, keeps the voltage within limits, and relieves the generators from absorbing reactive power (under-excitation); for Tala, the long EHV export line has large charging MVAr", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 13,
    1404, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2018-case1', 3, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
You are one of the newly selected electrical engineers in the Department of Hydropower and Power System, Ministry of Economic Affairs. The Department is selecting the best candidate among the newly recruited electrical engineers to depute as an "official on special assignment" for a year to hydropower plants in the country and to the Bhutan Power Corporation Limited, to enhance knowledge in hydropower generation and power system operation. The newly recruited engineers are therefore examined on their fundamental knowledge of power system engineering. Assuming you are one of the candidates, answer the following.

4. In a synchronous hydro-generator the governor controls the active power or load (and thereby the frequency), while the automatic voltage regulator (through excitation) controls the reactive power for voltage control of the grid. Thus frequency depends on the active power balance of the system, and the system voltage depends on reactive power. Explain how the governor of a hydropower generator has a direct role in load frequency control of the grid. (6 marks)', 'The frequency of a synchronous system is tied to the speed of its generators. If the electrical load is greater than the mechanical power input, the rotors slow down and the frequency falls; if the load drops, the rotors accelerate and the frequency rises. The governor holds the balance: a speed sensor measures the speed (frequency) and compares it with the set value. When the frequency falls (load increase), the governor opens the nozzle needle (Pelton) or guide vanes (Francis/Kaplan), so more water flows and the turbine power rises until the mechanical power equals the electrical load again and the speed is restored. When the frequency rises, it closes them. The governor has a droop (speed regulation of about 4-5 %), so that a frequency change causes each unit to change its output in proportion, which shares the load among the units (primary frequency control). The set-point (speed changer) is adjusted manually or by the load frequency control / AGC (secondary control) to bring the frequency back to exactly 50 Hz and to keep the exchange power on schedule. Thus the governor directly controls active power and hence frequency.', null, '[{"point": "Governor senses speed (frequency) with a speed sensor; when load rises, speed and frequency fall below the set value", "marks": 2}, {"point": "It opens the guide vanes / nozzle needle, increasing water flow and turbine mechanical power until power generated equals load (Pm = Pe), restoring speed; the reverse when load falls", "marks": 2}, {"point": "Droop characteristic (about 4-5 %) shares load among units (primary control); a speed changer / AGC set-point adjusts the load and restores frequency to 50 Hz (secondary control)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2018-case1', 4, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
You are one of the newly selected electrical engineers in the Department of Hydropower and Power System, Ministry of Economic Affairs. The Department is selecting the best candidate among the newly recruited electrical engineers to depute as an "official on special assignment" for a year to hydropower plants in the country and to the Bhutan Power Corporation Limited, to enhance knowledge in hydropower generation and power system operation. The newly recruited engineers are therefore examined on their fundamental knowledge of power system engineering. Assuming you are one of the candidates, answer the following.

5. What do you understand by N-1 contingency planning in an electric transmission system? Explain. (3 marks)', 'N-1 contingency planning means designing and operating the transmission system so that it can lose any one component (a line, a transformer, a generator or a busbar section) and still supply the load safely: no equipment is overloaded, voltages stay within limits, the system stays stable and no load is lost or only the minimum is shed. "N" is the number of elements in service; "N-1" is that number minus one. Planners run contingency analysis (outage of each element in turn) and provide the alternate paths (double-circuit lines, ring or meshed networks), reserve generation and reactive power support needed. Operators keep loading below the limit that would allow this and set the protection accordingly. It is the basic reliability standard for transmission systems.', null, '[{"point": "N-1 criterion: the system must remain secure after the loss of any single element (line, transformer, generator, bus section) without overloads, voltage violations, instability or loss of supply", "marks": 1.5}, {"point": "Planning/operation: contingency studies; keep spare capacity, alternate paths (double-circuit, ring); reserves; protection and operating limits set so that single outages are tolerated", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2018-case1', 5, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
You are one of the newly selected electrical engineers in the Department of Hydropower and Power System, Ministry of Economic Affairs. The Department is selecting the best candidate among the newly recruited electrical engineers to depute as an "official on special assignment" for a year to hydropower plants in the country and to the Bhutan Power Corporation Limited, to enhance knowledge in hydropower generation and power system operation. The newly recruited engineers are therefore examined on their fundamental knowledge of power system engineering. Assuming you are one of the candidates, answer the following.

6. What is a power swing? Explain. Discuss its impact on the power system, especially on distance relaying. (6 marks)', 'A power swing is the oscillation of the active power flow, voltages, currents and generator rotor angles in a power system after a disturbance, such as the clearing of a fault, tripping of a line or generator, or a sudden change of load. The rotors of generators swing against each other about a new equilibrium. If the oscillation dies out the swing is stable; if the angle keeps increasing, the machines lose synchronism (out-of-step condition).
Impact: voltage and current change continuously. The impedance measured by a distance relay (V / I) moves along a path across the impedance plane and can enter the zone 1, 2 or 3 characteristic, so the relay may trip unnecessarily, although there is no fault, and weaken the system further and cause cascading outages. Therefore distance relays are fitted with power swing blocking (PSB), which detects a slow impedance movement (compared with the quick jump of a fault) and blocks tripping, and out-of-step tripping (OOST) that deliberately separates the system at selected points if the swing is unstable.', null, '[{"point": "Power swing: oscillation of the power flow and rotor angles of the generators (voltages and currents) after a disturbance such as a fault clearing, line tripping or load/generation change; may be stable or lead to loss of synchronism (out of step)", "marks": 3}, {"point": "Impact: variation of voltage and current, the apparent impedance seen by distance relays moves along a locus and may enter the zones, causing unwanted tripping and cascading outages", "marks": 1.5}, {"point": "Remedy: power swing blocking (PSB) to block tripping during stable swings and out-of-step tripping (OOST) to separate the system in a controlled way if swings are unstable", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2018-case1', 6, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A draft Hydropower Project Studies Report contains the following information.
(i) Hydrology data of one river basin where the hydropower plant will be built show the following 90% dependable average inflows (m3/s), collected from 1980 to 2017: January 23.425; February 23.123; March 25.001; April 39.716; May 85.717; June 145.988; July 146.893; August 130.787; September 127.793; October 118.742; November 55.219; December 35.712.
(ii) The report indicates that the project is feasible as a Run of River (ROR) scheme with some live storage capacity.
(iii) The dam will be a concrete gravity dam with its foundation at elevation (EL) 1250 m and the average river bed level at EL 1342 m. The length of the dam is 80 m and the crest of the dam is at EL 1412 m. The full reservoir level (FRL) is EL 1409 m. The minimum draw down level (MDDL) is 3.5 m above the top of the intake gate.
(iv) The dam will have 3 intake gates with the bottom (crest) level at EL 1389.5 m. The breadth of each gate is 4 m and the height 4.5 m.
(v) The head race tunnel is around 15 km long, including a 600 m penstock.
(vi) The centre line of the turbine is at EL 609 m.
(vii) Materials can reach the power house location only by road. There are 5 bridges on the road: two can withstand a maximum load of 100 tons, and the weakest can bear only 80 tons.
With the information provided, answer the questions below.

1. What do you understand by: (i) 90% dependable inflow, (ii) Run of River (ROR) scheme, (iii) FRL or full reservoir level, (iv) MDDL or minimum draw down level, (v) concrete gravity dam? (1 mark each) (5 marks)', '(i) A 90% dependable inflow is the discharge that is equalled or exceeded for 90 % of the time (or is available in 9 years out of 10), read from the flow duration curve; it is the flow on which firm power is planned.
(ii) A run of river scheme diverts the natural flow of the river through an intake to the turbines with little or no storage; only a small pondage may be used for daily regulation, so the power generated follows the river flow.
(iii) FRL is the full reservoir level, the highest water level kept in the reservoir under normal operating conditions.
(iv) MDDL is the minimum draw down level, the lowest level to which the reservoir can be lowered for generation; the intake must stay below it so that no air or vortices enter the tunnel.
(v) A concrete gravity dam is a dam of mass concrete whose own weight resists the horizontal water pressure and prevents sliding and overturning; it has an almost triangular cross-section and needs a sound rock foundation.', null, '[{"point": "(i) 90% dependable inflow: the flow equalled or exceeded 90 % of the time (in 9 years out of 10), from the flow duration curve", "marks": 1}, {"point": "(ii) ROR scheme: uses the natural river flow with little or no storage (only a small pondage); output follows the river flow", "marks": 1}, {"point": "(iii) FRL: the highest water level of the reservoir in normal operation", "marks": 1}, {"point": "(iv) MDDL: the lowest level to which the reservoir can be drawn down for normal generation, keeping the intake submerged", "marks": 1}, {"point": "(v) Concrete gravity dam: a massive concrete dam that resists the water thrust by its own weight (triangular section, rock foundation)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2018-case2', 1, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A draft Hydropower Project Studies Report contains the following information.
(i) Hydrology data of one river basin where the hydropower plant will be built show the following 90% dependable average inflows (m3/s), collected from 1980 to 2017: January 23.425; February 23.123; March 25.001; April 39.716; May 85.717; June 145.988; July 146.893; August 130.787; September 127.793; October 118.742; November 55.219; December 35.712.
(ii) The report indicates that the project is feasible as a Run of River (ROR) scheme with some live storage capacity.
(iii) The dam will be a concrete gravity dam with its foundation at elevation (EL) 1250 m and the average river bed level at EL 1342 m. The length of the dam is 80 m and the crest of the dam is at EL 1412 m. The full reservoir level (FRL) is EL 1409 m. The minimum draw down level (MDDL) is 3.5 m above the top of the intake gate.
(iv) The dam will have 3 intake gates with the bottom (crest) level at EL 1389.5 m. The breadth of each gate is 4 m and the height 4.5 m.
(v) The head race tunnel is around 15 km long, including a 600 m penstock.
(vi) The centre line of the turbine is at EL 609 m.
(vii) Materials can reach the power house location only by road. There are 5 bridges on the road: two can withstand a maximum load of 100 tons, and the weakest can bear only 80 tons.
With the information provided, answer the questions below.

2. Why do we need several years of hydrological inflow data for the planning and design of a hydropower plant? (3 marks)', 'River flow changes between seasons and from year to year, with wet, average and dry years. A long record (preferably 25-30 years or more) shows the true variability and trends, including climate change. From it the flow duration curve and the dependable flows (for example 90 % and 50 %) are derived, which decide the firm power, average annual energy, installed capacity and number of units. The data are also needed to estimate design floods for the dam, spillway and diversion, to size any storage, and to judge the revenue and financial viability of the project. With only a few years of data the design may be wrong: the plant may be too large for dry years or lose energy in wet ones.', null, '[{"point": "River flow varies from season to season and year to year (wet, normal and dry years); long records show the true variability", "marks": 1}, {"point": "Needed for the flow duration curve, 90 % dependable flow, firm and average energy, and sizing of the plant and units", "marks": 1}, {"point": "Also for flood estimation, storage and spillway design, revenue and financial viability, and climate trends", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2018-case2', 2, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A draft Hydropower Project Studies Report contains the following information.
(i) Hydrology data of one river basin where the hydropower plant will be built show the following 90% dependable average inflows (m3/s), collected from 1980 to 2017: January 23.425; February 23.123; March 25.001; April 39.716; May 85.717; June 145.988; July 146.893; August 130.787; September 127.793; October 118.742; November 55.219; December 35.712.
(ii) The report indicates that the project is feasible as a Run of River (ROR) scheme with some live storage capacity.
(iii) The dam will be a concrete gravity dam with its foundation at elevation (EL) 1250 m and the average river bed level at EL 1342 m. The length of the dam is 80 m and the crest of the dam is at EL 1412 m. The full reservoir level (FRL) is EL 1409 m. The minimum draw down level (MDDL) is 3.5 m above the top of the intake gate.
(iv) The dam will have 3 intake gates with the bottom (crest) level at EL 1389.5 m. The breadth of each gate is 4 m and the height 4.5 m.
(v) The head race tunnel is around 15 km long, including a 600 m penstock.
(vi) The centre line of the turbine is at EL 609 m.
(vii) Materials can reach the power house location only by road. There are 5 bridges on the road: two can withstand a maximum load of 100 tons, and the weakest can bear only 80 tons.
With the information provided, answer the questions below.

3. What do you understand by the live storage of the dam? In this case, up to what level can the live storage be utilised for generation and what is the total height of the live storage? At what elevation is the MDDL? (4 marks)', 'Live storage is the volume of the reservoir between the full reservoir level (FRL) and the minimum draw down level (MDDL); this is the water that can be drawn for generation. The water below the MDDL is dead storage.
Top of the intake gate = 1389.5 + 4.5 = EL 1394.0 m. MDDL is 3.5 m above it: MDDL = 1394.0 + 3.5 = EL 1397.5 m. The live storage can be used from the FRL (EL 1409 m) down to the MDDL (EL 1397.5 m). Total height of live storage = 1409 - 1397.5 = 11.5 m.', null, '[{"point": "Live storage: the volume of water between FRL and MDDL that can be used for generation", "marks": 1}, {"point": "Intake top = 1389.5 + 4.5 = 1394.0 m; MDDL = 1394.0 + 3.5 = EL 1397.5 m", "marks": 1.5}, {"point": "Live storage is used from FRL EL 1409 m down to MDDL EL 1397.5 m; height of live storage = 1409 - 1397.5 = 11.5 m", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2018-case2', 3, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A draft Hydropower Project Studies Report contains the following information.
(i) Hydrology data of one river basin where the hydropower plant will be built show the following 90% dependable average inflows (m3/s), collected from 1980 to 2017: January 23.425; February 23.123; March 25.001; April 39.716; May 85.717; June 145.988; July 146.893; August 130.787; September 127.793; October 118.742; November 55.219; December 35.712.
(ii) The report indicates that the project is feasible as a Run of River (ROR) scheme with some live storage capacity.
(iii) The dam will be a concrete gravity dam with its foundation at elevation (EL) 1250 m and the average river bed level at EL 1342 m. The length of the dam is 80 m and the crest of the dam is at EL 1412 m. The full reservoir level (FRL) is EL 1409 m. The minimum draw down level (MDDL) is 3.5 m above the top of the intake gate.
(iv) The dam will have 3 intake gates with the bottom (crest) level at EL 1389.5 m. The breadth of each gate is 4 m and the height 4.5 m.
(v) The head race tunnel is around 15 km long, including a 600 m penstock.
(vi) The centre line of the turbine is at EL 609 m.
(vii) Materials can reach the power house location only by road. There are 5 bridges on the road: two can withstand a maximum load of 100 tons, and the weakest can bear only 80 tons.
With the information provided, answer the questions below.

4. Simulation of the whole water conducting system (from the dam to the turbine nozzle) gives a head loss of 15 m. What are the gross head and the net head of this hydropower scheme? (4 marks)', 'Gross head is the difference between the reservoir water level and the turbine centre line (the nozzle level for a Pelton turbine): taking the full reservoir level, 1409 - 609 = 800 m. Net head is the head actually available to the turbine after the hydraulic losses in the intake, tunnel and penstock: 800 - 15 = 785 m. (At the minimum draw down level the gross head would be 1397.5 - 609 = 788.5 m, so the net head about 773.5 m.)', null, '[{"point": "Gross head = FRL - turbine (nozzle) centre line = 1409 - 609 = 800 m", "marks": 2}, {"point": "Net head = gross head - head loss = 800 - 15 = 785 m", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2018-case2', 4, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A draft Hydropower Project Studies Report contains the following information.
(i) Hydrology data of one river basin where the hydropower plant will be built show the following 90% dependable average inflows (m3/s), collected from 1980 to 2017: January 23.425; February 23.123; March 25.001; April 39.716; May 85.717; June 145.988; July 146.893; August 130.787; September 127.793; October 118.742; November 55.219; December 35.712.
(ii) The report indicates that the project is feasible as a Run of River (ROR) scheme with some live storage capacity.
(iii) The dam will be a concrete gravity dam with its foundation at elevation (EL) 1250 m and the average river bed level at EL 1342 m. The length of the dam is 80 m and the crest of the dam is at EL 1412 m. The full reservoir level (FRL) is EL 1409 m. The minimum draw down level (MDDL) is 3.5 m above the top of the intake gate.
(iv) The dam will have 3 intake gates with the bottom (crest) level at EL 1389.5 m. The breadth of each gate is 4 m and the height 4.5 m.
(v) The head race tunnel is around 15 km long, including a 600 m penstock.
(vi) The centre line of the turbine is at EL 609 m.
(vii) Materials can reach the power house location only by road. There are 5 bridges on the road: two can withstand a maximum load of 100 tons, and the weakest can bear only 80 tons.
With the information provided, answer the questions below.

5. From the head derived, what would be the suitable runner for this power house? Which head (net or gross) is taken into consideration for choosing the runner? With a simple justification, say why you chose that runner. What other types of runners are available? What is the function of a turbine in a hydropower plant? (5 marks)', 'The suitable runner is a Pelton (impulse) runner. The net head (800 - 15 = 785 m), not the gross head, is used to choose the turbine, because the net head is what is really available at the nozzle after the losses. A Pelton wheel is best above about 300-400 m head with a small flow per jet; at 785 m a Francis runner would suffer from very high pressure, speed and cavitation or erosion problems, while a Pelton wheel works at atmospheric pressure in the casing, has high efficiency over a wide range of loads (by using several jets) and is easy to maintain. Other types: Francis (reaction, medium head), Kaplan or propeller (low head, large flow), Turgo and cross-flow (Banki) for small hydro. The turbine converts the pressure and kinetic energy of the water into mechanical rotational energy, which drives the generator.', null, '[{"point": "Pelton runner (impulse), suitable for very high head (above about 300-400 m) and relatively low discharge per jet", "marks": 1.5}, {"point": "Net head is used, because it is the head actually acting on the runner", "marks": 1}, {"point": "Justification: with 785 m net head a Francis runner would have very high pressure and speed and cavitation problems; Pelton has high efficiency over a wide load range", "marks": 1}, {"point": "Other runners: Francis (reaction), Kaplan/propeller, Turgo, cross-flow (Banki)", "marks": 0.5}, {"point": "Function: converts the hydraulic (pressure and kinetic) energy of water into mechanical rotation to drive the generator", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2018-case2', 5, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A draft Hydropower Project Studies Report contains the following information.
(i) Hydrology data of one river basin where the hydropower plant will be built show the following 90% dependable average inflows (m3/s), collected from 1980 to 2017: January 23.425; February 23.123; March 25.001; April 39.716; May 85.717; June 145.988; July 146.893; August 130.787; September 127.793; October 118.742; November 55.219; December 35.712.
(ii) The report indicates that the project is feasible as a Run of River (ROR) scheme with some live storage capacity.
(iii) The dam will be a concrete gravity dam with its foundation at elevation (EL) 1250 m and the average river bed level at EL 1342 m. The length of the dam is 80 m and the crest of the dam is at EL 1412 m. The full reservoir level (FRL) is EL 1409 m. The minimum draw down level (MDDL) is 3.5 m above the top of the intake gate.
(iv) The dam will have 3 intake gates with the bottom (crest) level at EL 1389.5 m. The breadth of each gate is 4 m and the height 4.5 m.
(v) The head race tunnel is around 15 km long, including a 600 m penstock.
(vi) The centre line of the turbine is at EL 609 m.
(vii) Materials can reach the power house location only by road. There are 5 bridges on the road: two can withstand a maximum load of 100 tons, and the weakest can bear only 80 tons.
With the information provided, answer the questions below.

6. The product of turbine efficiency and generator efficiency gives the overall efficiency of the hydro-generator. The maximum inflow from the 90% dependable chart is used to derive the maximum power capacity and the average of the three leanest inflows is used to derive the minimum power capacity. As a thumb rule the number of units equals the maximum discharge divided by the minimum discharge. Turbine efficiency is 92 % and generator efficiency is 98.5 %. (i) Calculate the firm power in MW, taking g = 9.8 m/s2. (5 marks) (ii) How many generators should be installed and what is the rated power of each generator? (2 marks) (iii) What is the rated power of the power plant? (1 mark) (iv) The generator power factor is designed to be 0.9: what is the MVA rating of each generator? (1 mark) (v) Why are power plants rated in MW while generators and transformers are rated in MVA? How much would a 50 MW turbine connected to a 90 MVA alternator generate at full load? (4 marks) (13 marks)', '(i) Overall efficiency = 0.92 x 0.985 = 0.9062. Power P = g x Q x H x efficiency (water density 1000 kg/m3 gives kW with Q in m3/s). With the maximum 90% dependable inflow Q = 146.893 m3/s (July) and net head 785 m: P = 9.8 x 146.893 x 785 x 0.9062 = 1,024,000 kW, about 1024 MW. This is the maximum power capacity. With the lean flow (average of the three lowest inflows, 23.123, 23.425 and 25.001 = 23.85 m3/s) the minimum capacity is 9.8 x 23.85 x 785 x 0.9062 = 166 MW, which is the firm (dependable) output in the driest months.
(ii) Number of units = maximum / minimum discharge = 146.893 / 23.85 = 6.16, so 6 generators. Rated power of each = 1024 / 6 = about 170 MW.
(iii) Rated power of the plant = 6 x 170 = 1020 MW.
(iv) Generator MVA = 170 / 0.9 = 188.9, about 189 MVA.
(v) A power plant is rated in MW because the turbine (prime mover) produces real power only, and this is what is sold. A generator or transformer is limited by its winding current and voltage (heating), which depend on the apparent power (MVA) whatever the power factor, so it is rated in MVA. A 50 MW turbine connected to a 90 MVA alternator can deliver at most 50 MW of real power (about 49 MW electrical after generator losses); at 0.9 power factor this is only about 55 MVA, so the alternator is not fully loaded, and the rest of its capacity could supply reactive power.', null, '[{"point": "(i) Overall efficiency 0.92 x 0.985 = 0.906; P = 9.8 x Q x H x efficiency = 9.8 x 146.893 x 785 x 0.906 = about 1024 MW (maximum capacity); with the average lean flow 23.85 m3/s the minimum (firm) capacity = about 166 MW", "marks": 5}, {"point": "(ii) Lean flow: average of the three lowest (23.123, 23.425, 25.001) = 23.85 m3/s; units = 146.893 / 23.85 = 6.16, so 6 generators; rated power each about 1024 / 6 = 170 MW", "marks": 2}, {"point": "(iii) Plant rated power = 6 x 170 = 1020 MW", "marks": 1}, {"point": "(iv) MVA = MW / power factor = 170 / 0.9 = about 189 MVA per generator", "marks": 1}, {"point": "(v) Plant output is the real power limited by the turbine, while generators and transformers are limited by current and voltage (heating), whatever the power factor, so they are rated in MVA; the 50 MW turbine limits the output to 50 MW (about 49 MW after generator losses), although the alternator could carry 90 MVA", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 13,
    1404, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2018-case2', 6, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A draft Hydropower Project Studies Report contains the following information.
(i) Hydrology data of one river basin where the hydropower plant will be built show the following 90% dependable average inflows (m3/s), collected from 1980 to 2017: January 23.425; February 23.123; March 25.001; April 39.716; May 85.717; June 145.988; July 146.893; August 130.787; September 127.793; October 118.742; November 55.219; December 35.712.
(ii) The report indicates that the project is feasible as a Run of River (ROR) scheme with some live storage capacity.
(iii) The dam will be a concrete gravity dam with its foundation at elevation (EL) 1250 m and the average river bed level at EL 1342 m. The length of the dam is 80 m and the crest of the dam is at EL 1412 m. The full reservoir level (FRL) is EL 1409 m. The minimum draw down level (MDDL) is 3.5 m above the top of the intake gate.
(iv) The dam will have 3 intake gates with the bottom (crest) level at EL 1389.5 m. The breadth of each gate is 4 m and the height 4.5 m.
(v) The head race tunnel is around 15 km long, including a 600 m penstock.
(vi) The centre line of the turbine is at EL 609 m.
(vii) Materials can reach the power house location only by road. There are 5 bridges on the road: two can withstand a maximum load of 100 tons, and the weakest can bear only 80 tons.
With the information provided, answer the questions below.

7. One of the key deciding factors in choosing the power transformer is its weight. It is estimated that 1 MVA is roughly 1 ton. With this assumption, which transformer would be most preferable (three-phase or single-phase) and why? (3 marks)', 'The materials have to come by road and the weakest bridge can carry only 80 tons. A three-phase transformer for one generator (about 190 MVA) would weigh about 190 tons, which no bridge could carry. A bank of three single-phase transformers of about 63 MVA each weighs about 63 tons each (less than 80 tons), so each unit can be transported by road and assembled at site. Therefore single-phase transformers are preferred; a fourth spare single-phase unit also makes it easy to replace a failed phase. (A three-phase unit is lighter and cheaper in total and needs less space, but transport limits decide here.)', null, '[{"point": "A three-phase unit of about 190 MVA would weigh about 190 tons, far above the weakest road bridge (80 tons)", "marks": 1}, {"point": "Three single-phase units of about 63 MVA each weigh about 63 tons each, below the 80 ton limit, so they can be moved by road", "marks": 1.5}, {"point": "So single-phase transformers (a bank of three, with one spare possible) are preferred for transport", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2018-case2', 7, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A draft Hydropower Project Studies Report contains the following information.
(i) Hydrology data of one river basin where the hydropower plant will be built show the following 90% dependable average inflows (m3/s), collected from 1980 to 2017: January 23.425; February 23.123; March 25.001; April 39.716; May 85.717; June 145.988; July 146.893; August 130.787; September 127.793; October 118.742; November 55.219; December 35.712.
(ii) The report indicates that the project is feasible as a Run of River (ROR) scheme with some live storage capacity.
(iii) The dam will be a concrete gravity dam with its foundation at elevation (EL) 1250 m and the average river bed level at EL 1342 m. The length of the dam is 80 m and the crest of the dam is at EL 1412 m. The full reservoir level (FRL) is EL 1409 m. The minimum draw down level (MDDL) is 3.5 m above the top of the intake gate.
(iv) The dam will have 3 intake gates with the bottom (crest) level at EL 1389.5 m. The breadth of each gate is 4 m and the height 4.5 m.
(v) The head race tunnel is around 15 km long, including a 600 m penstock.
(vi) The centre line of the turbine is at EL 609 m.
(vii) Materials can reach the power house location only by road. There are 5 bridges on the road: two can withstand a maximum load of 100 tons, and the weakest can bear only 80 tons.
With the information provided, answer the questions below.

8. What is a power transformer? How is a power transformer different from a distribution transformer? For this power plant, what would be a suitable rating for the power transformer? (4 marks)', 'A power transformer is a large transformer used in power stations and transmission substations to step the voltage up (generator transformer) or down at high voltage, with high MVA ratings (tens to hundreds of MVA) and voltages usually above 33 kV. It is designed to be most efficient near full load, because it is normally loaded heavily. A distribution transformer is installed at the end of the network to step 11 kV or 33 kV down to 415/230 V for consumers; its rating is small (up to a few MVA), its load changes through the day and it is energised 24 hours, so its iron (no-load) loss is kept low and it is designed for maximum efficiency at about half load (all-day efficiency).
For this power plant the generator unit rating is about 190 MVA, so the generator transformer should be about 190 MVA per unit (rating equal to or a little above the generator MVA), for example a bank of three single-phase 63 MVA transformers (because of the transport limit), stepping up from the generator voltage to the transmission voltage.', null, '[{"point": "Power transformer: large transformer for transmission level (generator step-up, substations), high voltage and high rating", "marks": 1}, {"point": "Difference: power transformer runs near full load, high efficiency at full load, no-load losses less critical, high voltage (above about 33 kV), large MVA; distribution transformer is at the end of the network, 11 kV or 33 kV to 415/230 V, small rating (up to about 2.5 MVA), loaded 24 h with varying load, designed for all-day efficiency (low iron loss)", "marks": 2}, {"point": "Rating for this plant: about 190 MVA per generator unit (e.g. three single-phase 63 MVA units), generator voltage to 400 kV", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2018-case2', 8, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A draft Hydropower Project Studies Report contains the following information.
(i) Hydrology data of one river basin where the hydropower plant will be built show the following 90% dependable average inflows (m3/s), collected from 1980 to 2017: January 23.425; February 23.123; March 25.001; April 39.716; May 85.717; June 145.988; July 146.893; August 130.787; September 127.793; October 118.742; November 55.219; December 35.712.
(ii) The report indicates that the project is feasible as a Run of River (ROR) scheme with some live storage capacity.
(iii) The dam will be a concrete gravity dam with its foundation at elevation (EL) 1250 m and the average river bed level at EL 1342 m. The length of the dam is 80 m and the crest of the dam is at EL 1412 m. The full reservoir level (FRL) is EL 1409 m. The minimum draw down level (MDDL) is 3.5 m above the top of the intake gate.
(iv) The dam will have 3 intake gates with the bottom (crest) level at EL 1389.5 m. The breadth of each gate is 4 m and the height 4.5 m.
(v) The head race tunnel is around 15 km long, including a 600 m penstock.
(vi) The centre line of the turbine is at EL 609 m.
(vii) Materials can reach the power house location only by road. There are 5 bridges on the road: two can withstand a maximum load of 100 tons, and the weakest can bear only 80 tons.
With the information provided, answer the questions below.

9. The proposed hydropower plant has a turbine deflector in addition to its nozzle. What are the functions of the turbine nozzle and the deflector? Explain, especially in relation to load following of the grid. (4 marks)', 'The nozzle converts the pressure head into a high-velocity jet and, through the needle (spear), controls the quantity of water hitting the runner. The governor moves the needle to follow the load of the grid (load following): when the load increases the needle opens, when it decreases the needle closes, but slowly, so that the pressure rise in the long penstock (water hammer) stays within limits. If the generator is suddenly disconnected (load rejection), the runner would speed up, but the needle cannot close quickly without a dangerous pressure surge. The deflector is a plate that moves quickly between the jet and the buckets and diverts the jet away from the runner at once, so the speed rise is limited; the needle then closes slowly, and the deflector returns to the free position. Thus the nozzle gives slow, accurate regulation for load following and the deflector gives fast protection against sudden load rejection.', null, '[{"point": "Nozzle (with needle/spear): forms the water jet and controls the flow (and power) by moving the needle slowly in and out, following the load changes", "marks": 2}, {"point": "Deflector: diverts the jet away from the buckets quickly in case of sudden load rejection, so the turbine does not overspeed, while the needle closes slowly, avoiding a high water hammer pressure rise in the penstock", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2018-case2', 9, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A draft Hydropower Project Studies Report contains the following information.
(i) Hydrology data of one river basin where the hydropower plant will be built show the following 90% dependable average inflows (m3/s), collected from 1980 to 2017: January 23.425; February 23.123; March 25.001; April 39.716; May 85.717; June 145.988; July 146.893; August 130.787; September 127.793; October 118.742; November 55.219; December 35.712.
(ii) The report indicates that the project is feasible as a Run of River (ROR) scheme with some live storage capacity.
(iii) The dam will be a concrete gravity dam with its foundation at elevation (EL) 1250 m and the average river bed level at EL 1342 m. The length of the dam is 80 m and the crest of the dam is at EL 1412 m. The full reservoir level (FRL) is EL 1409 m. The minimum draw down level (MDDL) is 3.5 m above the top of the intake gate.
(iv) The dam will have 3 intake gates with the bottom (crest) level at EL 1389.5 m. The breadth of each gate is 4 m and the height 4.5 m.
(v) The head race tunnel is around 15 km long, including a 600 m penstock.
(vi) The centre line of the turbine is at EL 609 m.
(vii) Materials can reach the power house location only by road. There are 5 bridges on the road: two can withstand a maximum load of 100 tons, and the weakest can bear only 80 tons.
With the information provided, answer the questions below.

10. Why are surge shafts (also called surge tanks) required in medium-head and high-head hydropower schemes? (2 marks)', 'A surge shaft is a vertical shaft or chamber connected to the water conveyance system close to the powerhouse. When the turbine nozzle or valve closes suddenly, the moving water in the long headrace tunnel would cause a severe pressure rise (water hammer); the surge shaft gives the water a free surface, so the water level rises in the shaft and absorbs the pressure wave, protecting the tunnel and the penstock. When the load increases suddenly, the shaft supplies the extra water until the flow in the tunnel builds up, and so it helps the governor to regulate the speed. It is needed in medium and high head schemes with a long tunnel and a long, high-pressure penstock.', null, '[{"point": "Control the pressure rise (water hammer) in the penstock and tunnel when the flow is stopped suddenly by closing the nozzle or valve, by reflecting the pressure wave", "marks": 1}, {"point": "Supply the extra water when load increases suddenly, and so improve regulation; protect the long tunnel from pressure variation", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2018-case2', 10, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A draft Hydropower Project Studies Report contains the following information.
(i) Hydrology data of one river basin where the hydropower plant will be built show the following 90% dependable average inflows (m3/s), collected from 1980 to 2017: January 23.425; February 23.123; March 25.001; April 39.716; May 85.717; June 145.988; July 146.893; August 130.787; September 127.793; October 118.742; November 55.219; December 35.712.
(ii) The report indicates that the project is feasible as a Run of River (ROR) scheme with some live storage capacity.
(iii) The dam will be a concrete gravity dam with its foundation at elevation (EL) 1250 m and the average river bed level at EL 1342 m. The length of the dam is 80 m and the crest of the dam is at EL 1412 m. The full reservoir level (FRL) is EL 1409 m. The minimum draw down level (MDDL) is 3.5 m above the top of the intake gate.
(iv) The dam will have 3 intake gates with the bottom (crest) level at EL 1389.5 m. The breadth of each gate is 4 m and the height 4.5 m.
(v) The head race tunnel is around 15 km long, including a 600 m penstock.
(vi) The centre line of the turbine is at EL 609 m.
(vii) Materials can reach the power house location only by road. There are 5 bridges on the road: two can withstand a maximum load of 100 tons, and the weakest can bear only 80 tons.
With the information provided, answer the questions below.

11. For this project the head race tunnel is 15 km long. What do you understand by a pressurised tunnel? (3 marks)', 'A pressurised (pressure) tunnel is a head race tunnel that is always completely filled with water and flows under pressure, with no free water surface; the internal pressure is greater than the atmospheric pressure and depends on the reservoir level and, during transients, the surge shaft level. Such a tunnel is designed and lined (concrete, reinforced concrete or steel lining) to resist the internal water pressure and the surge pressure, and the rock cover must be sufficient to prevent hydraulic fracturing and leakage. It lets the tunnel follow the shortest route below the hydraulic gradient line and the reservoir fall to the MDDL without air entry. It differs from a free-flow tunnel, which flows only partly full like an open channel under atmospheric pressure.', null, '[{"point": "A tunnel running full of water under pressure (internal pressure above atmosphere), with no free surface", "marks": 1.5}, {"point": "Must be lined (concrete or steel) and designed for the internal water pressure including surges; used where the head is high, or for the intake level below the water level; in contrast with a free-flow (open-channel) tunnel", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Electrical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2018-case2', 11, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q11' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A resistive load is supplied from a 50 Hz AC source. The instantaneous power in the load pulsates at', null, 'p = v i = Vm Im sin squared (wt), which has twice the supply frequency: 100 Hz for a 50 Hz supply.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '100 Hz', true, 1), ('B', 'It does not pulsate', false, 2), ('C', '50 Hz', false, 3), ('D', '25 Hz', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For the same power transmitted at the same power factor, if the transmission voltage is doubled, the I squared R loss in the line becomes', null, 'I = P / (root 3 V pf), so doubling V halves I and the I squared R loss falls to one quarter.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Half', false, 1), ('B', 'Four times', false, 2), ('C', 'Double', false, 3), ('D', 'One quarter', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which instrument is normally used to measure the insulation resistance of a cable or a motor winding?', null, 'A megger (insulation resistance tester) applies a high DC voltage (500 V to 5 kV) and reads megohms.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ohm-meter with a 1.5 V cell', false, 1), ('B', 'Tong tester (clamp meter)', false, 2), ('C', 'Wattmeter', false, 3), ('D', 'Megger', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
commit;

-- ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'electrical-engineering', 'Electrical Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'electrical-engineering-2025') is null then raise exception 'unknown specialisation electrical-engineering-2025'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The transfer function of any system is used to calculate the', null, 'Output(s) = G(s) × Input(s): the transfer function gives the output for any given input.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Output for any given input', true, 1), ('B', 'Time constant', false, 2), ('C', 'Order of the system', false, 3), ('D', 'Steady state gains', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The protection from negative sequence current is provided for', null, 'Unbalanced (negative-sequence) currents overheat the rotor of alternators, so generators have negative-sequence protection.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Motors', false, 1), ('B', 'Transmission line', false, 2), ('C', 'Transformers', false, 3), ('D', 'Generators', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Transmission line is protected by', null, 'Transmission lines use distance protection and time- and current-graded overcurrent protection.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Inrush protection', false, 1), ('B', 'Time graded and current graded overcurrent protection', false, 2), ('C', 'Both (b) and (c)', true, 3), ('D', 'Distance protection', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which relay is preferred for phase fault on short transmission line?', null, 'The reactance relay is used for phase faults on short lines: it is not affected by arc resistance.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'Impedance type', false, 2), ('C', 'Induction type', false, 3), ('D', 'Reactance type', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The weight of copper of both armature and field windings decreases with ___________ in number of poles.', null, 'More poles: less armature current per path and shorter end connections, so less copper.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'increasing', true, 1), ('B', 'None of the above', false, 2), ('C', 'decreasing', false, 3), ('D', 'Both (a) and (b)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Material exhibiting zero values of resistivity are known as', null, 'Superconductors have zero resistivity below their critical temperature.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Conductors', false, 1), ('B', 'Insulators', false, 2), ('C', 'Semiconductors', false, 3), ('D', 'Superconductors', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Frequency Modulation:', null, 'In FM the carrier amplitude stays constant, its frequency follows the signal and there are (theoretically) infinite sidebands.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the amplitude of the carrier remains the same.', false, 1), ('B', 'All of the above', true, 2), ('C', 'the frequency of the carrier varies in accordance with the modulating signal.', false, 3), ('D', 'the number of side bands are infinite.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In AC waveform, the relationship between frequency and time period is', null, 'f = 1/T.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'f = T', false, 1), ('B', 'f = 1/T2', false, 2), ('C', 'f = 1/T', true, 3), ('D', 'f = T2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Power transformers are generally designed to have maximum efficiency at', null, 'Power transformers run near full load, so they are designed for maximum efficiency close to full load.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Closer to full load', true, 1), ('B', '10% overload', false, 2), ('C', 'Half-load', false, 3), ('D', 'No-load', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When the excitation is increased (over-excitation), the synchronous generator operates at', null, 'An over-excited generator supplies reactive power, i.e. operates at a lagging power factor.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Unity power factor', false, 1), ('B', 'Any of the above depending on the grid', false, 2), ('C', 'Leading power factor', false, 3), ('D', 'Lagging power factor', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A good voltage regulation of a transformer means', null, 'Good regulation: the secondary voltage changes least from no load to full load.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'output voltage fluctuation with power factor is least.', false, 1), ('B', 'output voltage fluctuation from no load to full load is least.', true, 2), ('C', 'difference between primary and secondary voltage is least.', false, 3), ('D', 'difference between primary and secondary voltage is maximum.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 3-phase, 300 rpm synchronous motor connected to a 4 kV, 50 Hz line draws a current of 320 A and absorbs 2000 kW. What is the apparent power (kVA) supplied to the motor?', null, 'S = √3 × 4 kV × 320 A = 2217 kVA.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2117', false, 1), ('B', '2217', true, 2), ('C', '2317', false, 3), ('D', '2017', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 3-phase, 300 rpm synchronous motor connected to a 4 kV, 50 Hz line draws a current of 320 A and absorbs 2000 kW. What would be the reactive power absorbed (kvar)?', null, 'Q = √(2217² − 2000²) ≈ 956 kvar.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '976', false, 1), ('B', '966', false, 2), ('C', '946', false, 3), ('D', '956', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 3-phase, 300 rpm synchronous motor connected to a 4 kV, 50 Hz line draws a current of 320 A and absorbs 2000 kW. The number of poles on the rotor is', null, 'p = 120f/N = 120 × 50/300 = 20 poles.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '18', false, 1), ('B', '20', true, 2), ('C', '16', false, 3), ('D', '22', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which statement best describes reactance in a series circuit?', null, 'In a series circuit the larger reactance dominates (net X = XL − XC).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Inductive reactance is always dominant.', false, 1), ('B', 'Capacitive reactance is always dominant.', false, 2), ('C', 'Resistance is always dominant.', false, 3), ('D', 'The larger of the two reactance is dominant.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most economical area of conductor is that for which the total annual cost of transmission line is minimum. Which law states this?', null, 'Kelvin''s law gives the most economical conductor size.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Faraday’s Law', false, 1), ('B', 'Ohm’s Law', false, 2), ('C', 'Kelvin’s Law', true, 3), ('D', 'Lenz’s Law', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the reluctance of a material that has a length of 0.045 m, a cross-sectional area of 0.015 m² and a permeability of 2500 µWb/AT-m?', null, 'S = l/(µA) = 0.045/(2500 × 10⁻⁶ × 0.015) = 1200 AT/Wb.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '833.33 µAT/Wb', false, 1), ('B', '1200 AT/Wb', true, 2), ('C', '0.27 AT/Wb', false, 3), ('D', 'More information required to find reluctance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If three currents are in the same direction at any instant of time in a given branch of circuit, the net current at that instant', null, 'Currents in the same direction in a branch add.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'is the difference of three currents.', false, 1), ('B', 'cannot be determined.', false, 2), ('C', 'is sum of three currents.', true, 3), ('D', 'is zero.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The output C of a logic gate is given below:
A = 0, B = 0 → C = 0
A = 0, B = 1 → C = 1
A = 1, B = 0 → C = 1
A = 1, B = 1 → C = 0
Which gate has been used to determine Output C?', null, 'Output is 1 only when the inputs differ: XOR.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'XOR', true, 1), ('B', 'AND', false, 2), ('C', 'NOR', false, 3), ('D', 'NAND', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For an ideal transformer, Ns/Np = Vs/Vp. Which of the statement below is TRUE?', null, 'A transformer works by Faraday''s law of induction and cannot increase power (only voltage/current).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Transformer makes use of Faraday’s law.', false, 1), ('B', 'None of the above.', false, 2), ('C', 'Both (a) and (b)', true, 3), ('D', 'Transformer cannot increase Power.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A stepper motor may be considered as a', null, 'A stepper motor turns digital pulses into discrete angular steps: a digital-to-analogue converter.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'DC to DC converter', false, 1), ('B', 'Digital to analogue converter', true, 2), ('C', 'AC to AC converter', false, 3), ('D', 'DC to AC converter', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A transformer in which both the primary and secondary are in single winding is called', null, 'An autotransformer has one winding common to primary and secondary.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ideal transformer', false, 1), ('B', 'Step up by step down transformer', false, 2), ('C', 'Step down transformer', false, 3), ('D', 'Auto transformer', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The force exerted on a charged particle q moving with velocity v through an electric field E and magnetic field B. The entire electromagnetic force F on the charged particle is called', null, 'F = q(E + v × B) is the Lorentz force.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lorentz Force', true, 1), ('B', 'Lenz Force', false, 2), ('C', 'Miller’s Force', false, 3), ('D', 'Newton’s Force', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An ammeter is _______________ instrument.', null, 'An ammeter is a secondary (deflecting, calibrated) instrument.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'absolute', false, 1), ('B', 'integrating', false, 2), ('C', 'secondary', true, 3), ('D', 'recording', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Relay gets its operating energy from', null, 'Relays are energised from CT and PT secondaries.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'CT and PT', true, 1), ('B', 'Alternator', false, 2), ('C', 'Conductor', false, 3), ('D', 'Transformer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer both parts.

a) A 3-phase, 75 hp, 440 V induction motor has a full-load efficiency of 91% and a power factor of 83%. Calculate the nominal current per phase. (2 marks)', 'a) Output = 75 × 746 = 55,950 W. Input = 55,950/0.91 = 61,484 W. Line current I = P/(√3 V cos φ) = 61,484/(√3 × 440 × 0.83) = 61,484/632.5 ≈ 97.2 A. For a star-connected motor the phase current equals the line current, 97.2 A (for delta it would be 97.2/√3 ≈ 56.1 A in each winding).', null, '[{"point": "Output = 75 × 746 = 55.95 kW; input = 55.95/0.91 = 61.48 kW", "marks": 1}, {"point": "I = 61,480/(√3 × 440 × 0.83) ≈ 97.2 A per phase (star: line = phase current)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-elec2020-s1', 1, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer both parts.

b) If we slightly increase the rotor resistance of an induction motor, what effect does this have (increase or decrease) on: (i) starting torque, (ii) starting current, (iii) full-load speed, (iv) efficiency, (v) power factor, (vi) temperature rise of the motor at its rated power output? (3 marks)', 'b) A slightly higher rotor resistance (rotor resistance still below rotor reactance):
(i) starting torque increases (maximum torque moves towards standstill);
(ii) starting current decreases (higher rotor impedance);
(iii) full-load speed decreases (slip for the same torque is proportional to rotor resistance);
(iv) efficiency decreases (rotor copper loss = s × air-gap power rises);
(v) power factor increases - clearly at starting, where the rotor circuit is more resistive; at full load the change is small;
(vi) temperature rise at rated output increases (higher losses).', null, '[{"point": "Starting torque increases; starting current decreases", "marks": 1}, {"point": "Full-load speed decreases (more slip); efficiency decreases (more rotor copper loss)", "marks": 1}, {"point": "Power factor increases (mainly at starting; little change at full load); temperature rise increases", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-elec2020-s1', 2, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 3-phase generator has a synchronous reactance of 6 Ω (line reactance between source and load) and its excitation voltage E0 is 3 kV (source) per phase. Calculate the line-to-neutral voltage E for a resistive load of 8 Ω. Draw a simple circuit diagram and the phasor diagram. (5 marks)', 'Per-phase equivalent circuit: the source E0 = 3000 V in series with the synchronous reactance jXs = j6 Ω, connected to the resistive load R = 8 Ω (line to neutral).
Impedance Z = 8 + j6 Ω, |Z| = √(8² + 6²) = 10 Ω. Current I = 3000/10 = 300 A.
Terminal (line-to-neutral) voltage E = I × R = 300 × 8 = 2400 V (the line voltage would be √3 × 2400 ≈ 4157 V).
Phasor diagram: take I as reference; E = 2400 V is in phase with I (resistive load); the reactance drop jIXs = 300 × 6 = 1800 V leads I by 90°; E0 is the phasor sum: √(2400² + 1800²) = 3000 V, with E lagging E0 by tan⁻¹(1800/2400) = 36.9°.', null, '[{"point": "Per-phase circuit: E0 in series with jXs = j6 Ω feeding R = 8 Ω", "marks": 1}, {"point": "Z = 8 + j6 Ω, |Z| = 10 Ω; I = 3000/10 = 300 A", "marks": 1.5}, {"point": "E = I R = 300 × 8 = 2400 V (line to neutral)", "marks": 1.5}, {"point": "Phasor diagram: E and I in phase; jIXs = 1800 V at 90° to I; E0 = E + jIXs, E lags E0 by 36.9°", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer both parts.

a) Three 5 Ω resistors are connected in wye across a 3-phase, 480 V line. Calculate the current flowing in each. If one of the resistors is disconnected, calculate the current that flows in the remaining two. (2 marks)', 'a) In wye, each resistor has the phase voltage 480/√3 = 277.1 V, so I = 277.1/5 = 55.4 A in each. If one resistor is disconnected, the other two are in series across the 480 V line: I = 480/(5 + 5) = 48 A.', null, '[{"point": "V_ph = 480/√3 = 277 V; I = 277/5 ≈ 55.4 A", "marks": 1}, {"point": "One removed: two resistors in series across 480 V: I = 480/10 = 48 A", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-elec2020-s3', 1, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer both parts.

b) Three resistors are connected in delta. If the line voltage is 13.2 kV and the line current is 1202 A, calculate: (i) the current in each resistor, (ii) the voltage across each resistor, (iii) the power supplied to each resistor, (iv) the power supplied to the 3-phase load, (v) the ohmic value of each resistor. (3 marks)', 'b) Delta connection:
(i) current in each resistor = line current/√3 = 1202/√3 ≈ 694 A;
(ii) voltage across each resistor = line voltage = 13.2 kV;
(iii) power in each resistor = 13,200 × 694 ≈ 9.16 MW;
(iv) total power = 3 × 9.16 ≈ 27.5 MW (check: √3 × 13,200 × 1202 = 27.5 MW);
(v) R = 13,200/694 ≈ 19.0 Ω.', null, '[{"point": "(i) I_ph = 1202/√3 ≈ 694 A; (ii) 13.2 kV across each", "marks": 1}, {"point": "(iii) 13,200 × 694 ≈ 9.16 MW each; (iv) 3 × 9.16 ≈ 27.5 MW (= √3 × 13.2 kV × 1202 A)", "marks": 1}, {"point": "(v) R = 13,200/694 ≈ 19.0 Ω", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-elec2020-s3', 2, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In a no-load test of a single-phase transformer, the following data were obtained: primary voltage 220 V; secondary voltage 110 V; primary current 0.5 A; power (wattmeter reading) 30 W. Based on the test data, find:

a) The turns ratio. (1 mark)', 'a) Turns ratio N1/N2 = V1/V2 = 220/110 = 2 (step-down 2:1; transformation ratio K = N2/N1 = 0.5).', null, '[{"point": "N1/N2 = 220/110 = 2 (K = N2/N1 = 0.5)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-elec2020-s4', 1, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In a no-load test of a single-phase transformer, the following data were obtained: primary voltage 220 V; secondary voltage 110 V; primary current 0.5 A; power (wattmeter reading) 30 W. Based on the test data, find:

b) The magnetising component of the no-load current. (2 marks)', 'b) No-load power factor cos φ0 = W0/(V1 I0) = 30/(220 × 0.5) = 0.2727, so sin φ0 = 0.962. Magnetising component Iμ = I0 sin φ0 = 0.5 × 0.962 ≈ 0.481 A.', null, '[{"point": "cos φ0 = 30/(220 × 0.5) = 0.273; sin φ0 = 0.962; Iμ = 0.5 × 0.962 ≈ 0.48 A", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-elec2020-s4', 2, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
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
  values ('ME', 'short_answer', 'In a no-load test of a single-phase transformer, the following data were obtained: primary voltage 220 V; secondary voltage 110 V; primary current 0.5 A; power (wattmeter reading) 30 W. Based on the test data, find:

c) Its working (or loss) component. (1 mark)', 'c) Working (loss) component Iw = I0 cos φ0 = 0.5 × 0.2727 ≈ 0.136 A.', null, '[{"point": "Iw = 0.5 × 0.273 ≈ 0.136 A", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-elec2020-s4', 3, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In a no-load test of a single-phase transformer, the following data were obtained: primary voltage 220 V; secondary voltage 110 V; primary current 0.5 A; power (wattmeter reading) 30 W. Based on the test data, find:

d) The iron loss, if the resistance of the primary winding is 0.6 Ω. (1 mark)', 'd) The wattmeter reading includes a small primary copper loss: I0² R1 = 0.5² × 0.6 = 0.15 W. Iron loss = 30 − 0.15 = 29.85 W.', null, '[{"point": "Iron loss = 30 − 0.5² × 0.6 = 30 − 0.15 = 29.85 W", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-elec2020-s4', 4, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S4d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
The Royal Government of Bhutan has initiated major activities for economic revival and has been making relentless efforts in industrial development and promotion of industrial activities. Therefore, 10 industries in Jigmeling Industrial Park and another 11 industries are gearing up for construction in Dhamdum Industrial Park. The industrial park will see industries along with housing colonies and other infrastructure developments. To cater to the industrial load, a proper electrical distribution system is required whereby the right equipment with the right ratings are installed.

1. As a newly appointed electrical engineer, you are given the responsibility to oversee the electrical part of the Jigmeling Industrial Park. The 10 industries in Jigmeling Industrial Park have a load of 5 MW each.
(a) What are the three schemes of connection for a distribution system? Explain each of them with their single-line diagrams. (15 marks)', 'The three schemes of connection are:
1. Radial system: separate feeders radiate from the substation, each feeding a distributor from one end only. SLD: substation bus → feeder → distributor with loads tapped along it. Advantages: simplest and cheapest, easy protection. Drawbacks: a fault on the feeder or distributor cuts off all consumers beyond it; consumers at the far end get poor voltage when load changes. Used for short distances and low-priority loads.
2. Ring main system: the primaries of distribution transformers form a closed loop starting and ending at the substation bus, with sectionalising switches/breakers. SLD: substation bus → loop through substations A, B, C... → back to the bus. Each load point is fed from two directions, so a faulted section can be isolated while supply continues; voltage fluctuations are smaller. Costs more and needs directional/unit protection.
3. Interconnected system: the ring (or feeder network) is energised by two or more substations or generating stations. SLD: two sources connected to the same ring/mesh. It gives the highest reliability (loss of one source does not cut supply), allows load sharing and peak-load support, and needs less reserve capacity, but is the most expensive and complex to protect and operate.', null, '[{"point": "Radial system: single feeder from one end, SLD; simple and cheap, but a fault cuts all consumers beyond it, poor voltage at far end", "marks": 5}, {"point": "Ring main system: feeders form a closed loop fed from the substation, SLD; each consumer fed from two sides, faults isolated, better voltage, more reliable, costlier", "marks": 5}, {"point": "Interconnected system: ring/feeders energised from two or more substations/generating stations, SLD; highest reliability and flexibility, most expensive, complex protection", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-elec2020-case1', 1, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
The Royal Government of Bhutan has initiated major activities for economic revival and has been making relentless efforts in industrial development and promotion of industrial activities. Therefore, 10 industries in Jigmeling Industrial Park and another 11 industries are gearing up for construction in Dhamdum Industrial Park. The industrial park will see industries along with housing colonies and other infrastructure developments. To cater to the industrial load, a proper electrical distribution system is required whereby the right equipment with the right ratings are installed.

(b) Design the distribution system for the Jigmeling Industrial Park. You are required to provide the list of equipment and their ratings. You may provide single-line diagrams along with the connections of the equipment and calculations showing how you have chosen the equipment ratings. [Your answer need not be exact; it is assessed on your own design and your understanding of a power distribution system.] (15 marks)', 'Illustrative design (other reasonable designs are accepted).
Load: 10 industries × 5 MW = 50 MW. At an assumed power factor of 0.9, S = 50/0.9 ≈ 55.6 MVA; allow about 20% for growth, the housing colony and street lighting.
Supply substation: a 132/33 kV substation fed by a 132 kV line (double circuit or LILO for reliability). Transformers: 2 × 63 MVA, 132/33 kV, ONAN/ONAF, with on-load tap changers - either can carry the whole load if the other fails (N-1). 132 kV full-load current = 55.6 × 10⁶/(√3 × 132 × 10³) ≈ 243 A, so 132 kV SF6 breakers of 1250 A, 31.5 kA, with isolators, earth switches, CTs, CVTs and lightning arresters. Protection: transformer differential, Buchholz, REF, overcurrent/earth fault; distance protection on the 132 kV line.
33 kV distribution: 33 kV indoor switchboard (VCBs 1250 A, 25 kA) with outgoing feeders arranged as a ring main (or two radial feeders with tie) around the park, using XLPE cables or overhead lines. Each industry: 5 MW/0.9 ≈ 5.6 MVA, current at 33 kV = 5.56 × 10⁶/(√3 × 33 × 10³) ≈ 97 A, so a 33 kV ring main unit/VCB (630 A) and a 6.3 MVA 33/11 kV (or 2 × 3.15 MVA 33/0.415 kV) transformer at each industry, with metering CTs/PTs and an energy meter (with maximum demand) for billing. Capacitor banks for power-factor correction, station earthing grid, and a SCADA/RTU complete the design.
Single-line diagram: 132 kV line → isolator → breaker → 2 × 63 MVA transformers → 33 kV bus (sectionalised) → feeder breakers → ring feeders → RMUs → industry transformers → LV/11 kV panels.', null, '[{"point": "Load estimate: 10 × 5 MW = 50 MW; at pf ≈ 0.9 → ≈ 55.6 MVA; allowance for growth and housing", "marks": 3}, {"point": "Substation: e.g. 132/33 kV with 2 × 50/63 MVA transformers (N-1 redundancy), with switchgear, lightning arresters, CTs/PTs, protection", "marks": 4}, {"point": "Distribution: 33 kV ring/double-radial feeders to industries; each industry ≈ 5.6 MVA → e.g. 33/11 kV or 33/0.415 kV transformer(s) of 6.3 MVA or 2 × 3.15 MVA; feeder current ≈ 97 A", "marks": 4}, {"point": "Rating calculations for breakers/cables (e.g. 132 kV current ≈ 243 A; 33 kV VCBs 1250 A, 25 kA), protection (overcurrent/earth fault, differential), metering, pf correction; clear SLD", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-elec2020-case1', 2, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
The Royal Government of Bhutan has initiated major activities for economic revival and has been making relentless efforts in industrial development and promotion of industrial activities. Therefore, 10 industries in Jigmeling Industrial Park and another 11 industries are gearing up for construction in Dhamdum Industrial Park. The industrial park will see industries along with housing colonies and other infrastructure developments. To cater to the industrial load, a proper electrical distribution system is required whereby the right equipment with the right ratings are installed.

2. As there are housing colonies in the industrial park, you are also responsible for providing solutions for house wiring. Answer the following questions related to electrical house wiring: (i) What is an MCB? (ii) Why is earthing required in electrical wiring? (iii) What is the difference between neutral and earth wires? (iv) What is the difference between an MCB and a fuse? Which one is preferable? (v) Define a contactor and state the two main types of electrical contactors. [3 marks each] (15 marks)', '(i) An MCB (miniature circuit breaker) is an automatic switch for low-voltage circuits that opens when the current exceeds its rating: a bimetal strip trips it on sustained overload and a magnetic coil trips it instantly on short circuit. It can be reset after the fault is cleared.
(ii) Earthing connects the metal bodies of appliances and the installation to the general mass of earth. If a live wire touches the casing, the fault current flows to earth through a low-resistance path, so the MCB/fuse/RCD operates quickly and the casing does not stay at a dangerous voltage - preventing electric shock and fire. It also discharges lightning and surge currents and stabilises the system voltage.
(iii) The neutral wire is a normal current-carrying conductor: it is the return path of the supply current and is connected to earth only at the transformer/source. The earth wire is a protective conductor: it connects exposed metal parts to the earth electrode and carries current only when there is a fault (or leakage).
(iv) A fuse is a thin wire that melts on overcurrent and must be replaced; it is cheap but slow to restore, can be replaced with a wrong rating, and gives less precise operation. An MCB is a switch that trips on overload and short circuit and can simply be reset; it is more accurate, safer, more convenient and can also isolate a circuit. The MCB is preferable (a fuse is still used where very high breaking capacity at low cost is needed).
(v) A contactor is an electrically controlled switch: a coil operated by a control circuit closes or opens heavy-duty contacts, used for frequent switching of motors, heaters and lighting loads. The two main types are AC contactors and DC contactors (by the current they switch; by construction they may be electromagnetic or vacuum/solid-state).', null, '[{"point": "(i) MCB: miniature circuit breaker - automatic switch that trips on overload (thermal bimetal) and short circuit (magnetic), resettable", "marks": 3}, {"point": "(ii) Earthing: gives fault current a low-resistance path so protection operates; keeps exposed metal at earth potential - prevents shock and fire; protects equipment (lightning/surges)", "marks": 3}, {"point": "(iii) Neutral: current-carrying return conductor of the supply (normal operation); earth: protective conductor that carries current only under fault, connects metal parts to earth", "marks": 3}, {"point": "(iv) Fuse melts and must be replaced, cheaper, one-time; MCB resettable, more precise and reliable, can also be used as a switch → MCB preferable", "marks": 3}, {"point": "(v) Contactor: electrically controlled switch (coil-operated) for repeatedly switching power circuits/motors; types: AC and DC contactors (also accept magnetic/vacuum)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-elec2020-case1', 3, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
The Royal Government of Bhutan has initiated major activities for economic revival and has been making relentless efforts in industrial development and promotion of industrial activities. Therefore, 10 industries in Jigmeling Industrial Park and another 11 industries are gearing up for construction in Dhamdum Industrial Park. The industrial park will see industries along with housing colonies and other infrastructure developments. To cater to the industrial load, a proper electrical distribution system is required whereby the right equipment with the right ratings are installed.

3. On what principle does an electric motor work? What are the two types of electric motors? How is the efficiency of a motor calculated? (5 marks)', 'An electric motor works on the principle that a current-carrying conductor placed in a magnetic field experiences a mechanical force, F = BIL, whose direction is given by Fleming''s left-hand rule; the forces on the armature/rotor conductors produce a torque that turns the shaft (electrical energy → mechanical energy).
The two types are AC motors (e.g. induction motors - squirrel-cage and slip-ring - and synchronous motors) and DC motors (e.g. series, shunt and compound motors).
Efficiency η = mechanical output power/electrical input power × 100% = (input − losses)/input × 100%, where losses include copper, iron, friction and windage losses. Example: a motor taking 10 kW and delivering 8.8 kW has η = 88%.', null, '[{"point": "Principle: a current-carrying conductor in a magnetic field experiences a force F = BIL (Fleming''s left-hand rule) → torque", "marks": 2}, {"point": "Two types: AC motors (induction, synchronous) and DC motors (series, shunt, compound)", "marks": 1.5}, {"point": "Efficiency = output power/input power × 100% = (input − losses)/input", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-elec2020-case1', 4, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
One of the main sources of revenue for Bhutan is the hydropower sector. The Department of Hydropower and Power Systems works to ensure that the hydro potential is tapped in a sustainable manner to optimise benefits for the nation. On the other hand, the Department of Renewable Energy is focusing on bringing in more solar and wind projects, which are trending globally. Druk Green Power Corporation Ltd looks after generation and development of new power plants, while Bhutan Power Corporation is the only distribution company in Bhutan; both are under the umbrella of Druk Holding and Investments. The Bhutan Electricity Authority (BEA) acts as the regulatory body for the power sector of Bhutan. (Agency names as in the 2020 paper.)

1. As a young electrical engineer, propose your ideas and innovations on how to promote hydropower generation and other renewables in Bhutan with the help of fast-advancing technologies that you are acquainted with. Also highlight the challenges that you foresee for hydropower and power sector development. You may use facts and figures along with diagrams wherever necessary, trending technologies and organisational reforms that you feel may foster growth in Bhutan''s power sector. [Your answer need not be exact; it is assessed on your understanding of the hydropower sector in Bhutan, evolving technologies, growth of renewables and your analytical skills.] (20 marks)', 'A good answer covers ideas, technologies, challenges and reforms, for example:
Promoting hydropower: build reservoir and pumped-storage projects so that summer water can generate power in winter; digitalise plants (SCADA, condition monitoring, AI-based predictive maintenance and inflow forecasting) to raise availability; manage sediment (desilting, hard coatings on turbines - silt erosion is a major problem); upgrade older plants; plan cascades on each river basin.
Other renewables: solar PV (ground-mounted, rooftop and floating on reservoirs), wind at suitable passes, hybrid hydro-solar operation (solar is strongest in the dry winter, when river flows are low), battery storage, smart grids and smart meters, electric vehicles and green hydrogen to use surplus summer energy.
Challenges: low winter generation and growing winter imports; climate change (glacial retreat, GLOF and flash-flood risk, changing flows); difficult geology causing cost and time overruns; high capital cost and external debt; dependence on a single export market and price; rising domestic demand from industry; sedimentation; shortage of specialist skills; environmental and social impacts.
Reforms: attract private and foreign investment with clear policies and tariffs; strengthen the independent regulator; separate generation, transmission and system operation where useful; expand cross-border trade and power markets; invest in research, training and local manufacturing/maintenance capacity.
Diagrams (e.g. hydro-solar seasonal complementarity, pumped-storage scheme) and figures used with sound analysis earn credit.', null, '[{"point": "Ideas for hydropower: reservoir/pumped-storage schemes for winter, digital plants (SCADA, sensors, predictive maintenance), sediment and silt management, modern turbines/coatings", "marks": 5}, {"point": "Other renewables: solar PV (ground, rooftop, floating), wind, hybrid hydro-solar, battery storage, green hydrogen, smart grids/meters", "marks": 5}, {"point": "Challenges: winter shortfall and dependence on run-of-river, climate change/GLOFs, sedimentation, high cost/debt, geology and cost/time overruns, single export market, rising domestic demand, skills", "marks": 6}, {"point": "Reforms and structure: private/foreign investment, independent regulation, cross-border trade, R&D and skills; clear, analytical presentation", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-elec2020-case2', 1, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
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
One of the main sources of revenue for Bhutan is the hydropower sector. The Department of Hydropower and Power Systems works to ensure that the hydro potential is tapped in a sustainable manner to optimise benefits for the nation. On the other hand, the Department of Renewable Energy is focusing on bringing in more solar and wind projects, which are trending globally. Druk Green Power Corporation Ltd looks after generation and development of new power plants, while Bhutan Power Corporation is the only distribution company in Bhutan; both are under the umbrella of Druk Holding and Investments. The Bhutan Electricity Authority (BEA) acts as the regulatory body for the power sector of Bhutan. (Agency names as in the 2020 paper.)

2. Kurichhu Hydropower Plant is located at Gyelposhing in eastern Bhutan. It has an installed capacity of 60 MW with 4 units of 15 MW each. It is a low-head power plant and holds great significance as it supplies power in eastern Bhutan. The generators are vertical-shaft, salient-pole, semi-umbrella machines of 16.667 MVA, 11 kV, 50 Hz, 250 rpm and 0.9 pf. Each generator is connected to a 20 MVA, 11/138 kV generator transformer with OFWF cooling. A shunt reactor of 5 MVAR is connected at the switchyard. Based on this information, answer the following: (i) Why is the power plant rated in MW while the generator is rated in MVA? What do you understand by a salient pole? (ii) Explain real, reactive and apparent power. Draw the power triangle. (iii) Define head in the hydropower context. Why is Kurichhu Hydropower Plant a low-head plant? What kind of turbine is used in low-head hydropower plants? (iv) What is the full form of OFWF in transformer cooling? Name any three cooling methods for oil-immersed transformers. (v) What is a shunt reactor? Why is a shunt reactor connected at Kurichhu Hydropower Plant? [3 marks each] (15 marks)', '(i) A power plant is rated in MW because what it delivers and sells is real power, limited by the turbine (mechanical power). A generator is rated in MVA because its heating depends on its voltage (core) and current (winding copper) whatever the power factor, so its limit is apparent power; at the rated 0.9 pf, 16.667 MVA × 0.9 = 15 MW per unit (4 × 15 = 60 MW). A salient pole rotor has poles projecting out from the rotor body, each with its own field winding; it has a large diameter, short length and many poles, suited to low-speed machines such as hydro generators: at 250 rpm and 50 Hz, p = 120 × 50/250 = 24 poles.
(ii) Real (active) power P = V I cos φ, in watts, does useful work (heat, light, mechanical output). Reactive power Q = V I sin φ, in var, flows back and forth to set up magnetic and electric fields in inductors and capacitors and does no net work. Apparent power S = V I, in VA, is the total the source must supply; S² = P² + Q² and pf = P/S. Power triangle: P along the horizontal, Q vertical (upwards for lagging), S the hypotenuse, with angle φ between P and S.
(iii) Head is the vertical height through which water falls to the turbine - from the reservoir or forebay water level to the turbine/tailrace level (gross head; net head = gross head minus losses in the waterway). Kurichhu is a low-head plant because its layout (a dam with the powerhouse near its toe, rather than a long tunnel down a steep valley) gives only a small height difference, while the river provides a large flow; power comes from a large flow at low head. Low-head plants use reaction turbines such as Kaplan and propeller (including bulb) turbines; Francis turbines cover low-to-medium heads.
(iv) OFWF = Oil Forced, Water Forced (oil pumped through an oil-to-water heat exchanger). Cooling methods for oil-immersed transformers: ONAN (oil natural, air natural), ONAF (oil natural, air forced), OFAF (oil forced, air forced), ODAF (oil directed, air forced), OFWF/ODWF.
(v) A shunt reactor is an inductor connected between line and earth (or to a tertiary winding) that absorbs reactive power. High-voltage lines produce capacitive charging current; at light load this raises the receiving-end voltage (Ferranti effect). The 5 MVAR reactor at the switchyard absorbs this charging reactive power, keeping the 132 kV bus voltage within limits at light load, protecting equipment from overvoltage and helping the generators avoid operating under-excited.', null, '[{"point": "(i) Plant output = real power sold (MW, limited by the turbine); generator heating depends on V and I whatever the pf, so rated in MVA (16.667 × 0.9 = 15 MW); salient pole: projecting poles on the rotor, many poles, low speed (250 rpm → 24 poles), used with hydro turbines", "marks": 3}, {"point": "(ii) Real P (W) does useful work, V I cos φ; reactive Q (var) oscillates to build magnetic/electric fields, V I sin φ; apparent S = V I (VA), S² = P² + Q²; triangle with P horizontal, Q vertical, S hypotenuse, angle φ", "marks": 3}, {"point": "(iii) Head: vertical height through which water falls (reservoir/forebay level to turbine/tailrace), gross and net; low head because the dam-toe layout gives only a small height difference with a large flow; Kaplan/propeller (bulb) turbines (Francis for low-medium heads)", "marks": 3}, {"point": "(iv) OFWF: oil forced, water forced; three of ONAN, ONAF, OFAF, ODAF, ODWF/OFWF", "marks": 3}, {"point": "(v) Shunt reactor: inductor connected line-to-earth that absorbs reactive power; limits overvoltage from line charging capacitance (Ferranti effect) at light load on the 132 kV lines, controls voltage", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-elec2020-case2', 2, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
One of the main sources of revenue for Bhutan is the hydropower sector. The Department of Hydropower and Power Systems works to ensure that the hydro potential is tapped in a sustainable manner to optimise benefits for the nation. On the other hand, the Department of Renewable Energy is focusing on bringing in more solar and wind projects, which are trending globally. Druk Green Power Corporation Ltd looks after generation and development of new power plants, while Bhutan Power Corporation is the only distribution company in Bhutan; both are under the umbrella of Druk Holding and Investments. The Bhutan Electricity Authority (BEA) acts as the regulatory body for the power sector of Bhutan. (Agency names as in the 2020 paper.)

3. Kurichhu Hydropower Plant has an installed capacity of 60 MW. (i) How has 60 MW been derived? [3 marks] (ii) Suppose you are to calculate the power of a hydropower plant from P = ṁ g H_net η, where ṁ is the mass flow rate in kg/s (numerically the same as the flow in litres per second, as 1 litre of water has a mass of 1 kg) - the flow rate here is 3 m³/s; g = 9.81 m/s²; H_net = 0.9 × H_gross (net head after head losses), with a gross head of 35 m; and η is the overall efficiency, the product of the turbine (82%), drive system (92%) and generator (95%) efficiencies. Calculate the power P in watts. [8 marks] (iii) What is the difference between power and energy? What is the unit of energy? [4 marks] (15 marks)', '(i) The plant has 4 generating units of 15 MW each: 4 × 15 = 60 MW. Each unit''s 15 MW is its generator rating times the rated power factor: 16.667 MVA × 0.9 = 15 MW; the turbines are sized for this from the design flow and net head (P = ρ g Q H η).
(ii) Mass flow ṁ = 3 m³/s × 1000 kg/m³ = 3000 kg/s.
Net head H_net = 0.9 × 35 = 31.5 m.
Overall efficiency η = 0.82 × 0.92 × 0.95 = 0.7167.
P = ṁ g H_net η = 3000 × 9.81 × 31.5 × 0.7167 = 927,045 × 0.7167 ≈ 664,400 W (about 664 kW).
(iii) Power is the rate at which energy is produced or used (work done per unit time), measured in watts (1 W = 1 J/s). Energy is the total amount of work done or the capacity to do work, equal to power multiplied by time. The SI unit of energy is the joule (J); electrical energy is usually measured in kilowatt-hours (1 kWh = 3.6 MJ), e.g. the 664 kW plant running for 10 hours produces about 6644 kWh.', null, '[{"point": "(i) 4 units × 15 MW = 60 MW; each unit 16.667 MVA × 0.9 pf = 15 MW (also from P = ρ g Q H η of the design flow and head)", "marks": 3}, {"point": "(ii) ṁ = 3000 kg/s; H_net = 0.9 × 35 = 31.5 m; η = 0.82 × 0.92 × 0.95 = 0.717", "marks": 4}, {"point": "(ii) P = 3000 × 9.81 × 31.5 × 0.717 ≈ 664,400 W ≈ 664 kW", "marks": 4}, {"point": "(iii) Power = rate of doing work (W); energy = power × time, total work done; unit joule (J), in practice kWh (1 kWh = 3.6 MJ)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Electrical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-elec2020-case2', 3, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The transfer function of a linear time-invariant system is the ratio of the Laplace transform of the output to the Laplace transform of the input, assuming', null, 'The transfer function is defined with all initial conditions zero.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the output is zero', false, 1), ('B', 'all initial conditions are zero', true, 2), ('C', 'unity feedback', false, 3), ('D', 'a unit-step input', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'On a Bode magnitude plot, each simple (first-order) pole adds a slope of', null, 'A simple pole adds −20 dB/decade above its corner frequency.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0 dB/decade', false, 1), ('B', '−20 dB/decade', true, 2), ('C', '+20 dB/decade', false, 3), ('D', '−40 dB/decade', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Ferranti effect on a long transmission line means that', null, 'At light or no load the line''s charging (capacitive) current makes the receiving-end voltage exceed the sending-end voltage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the receiving-end voltage is higher than the sending-end voltage at light load or no load', true, 1), ('B', 'the line losses are highest at no load', false, 2), ('C', 'the sending-end voltage rises at full load', false, 3), ('D', 'the line current is highest at no load', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A two-wire DC distributor is fed at one end and has a uniformly distributed load. The maximum voltage drop occurs', null, 'The drop keeps increasing along the distributor, so it is largest at the far end (total drop = IR/2).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'at the middle', false, 1), ('B', 'at one-third of the length from the feeding end', false, 2), ('C', 'at the far end', true, 3), ('D', 'at the feeding end', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The critical disruptive voltage for corona on an overhead line increases when', null, 'Vd = m₀ g₀ δ r ln(d/r): a larger conductor radius raises Vd; low air density, rough surfaces and foul weather lower it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the conductor radius is increased', true, 1), ('B', 'the air density decreases', false, 2), ('C', 'the conductor surface becomes rough', false, 3), ('D', 'the weather becomes foggy', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
commit;

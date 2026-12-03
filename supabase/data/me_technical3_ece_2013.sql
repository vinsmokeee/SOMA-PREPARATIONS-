-- ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'electronics-and-communication-engineering', 'Electronics and Communication Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'electronics-communication-engineering') is null then raise exception 'unknown specialisation electronics-communication-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the total resistance of the circuit shown?', null, 'R4 + R3 = 150 Ω in parallel with R2 = 50 Ω gives 37.5 Ω; plus R1 = 50 Ω: 87.5 Ω.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), '/papers/me/tech3-ece-2013-resistors.png')
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '85.7 Ω', false, 1), ('B', '78.5 Ω', false, 2), ('C', '80.7 Ω', false, 3), ('D', '87.5 Ω', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the current through R3 in the circuit shown?', null, 'I = 1.5/87.5 = 17.1 mA; the R4-R3 branch takes 50/(50 + 150) of it = 4.3 mA ≈ 0.004 A.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), '/papers/me/tech3-ece-2013-r3.png')
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.004 A', true, 1), ('B', '0.04 A', false, 2), ('C', '0.0004 A', false, 3), ('D', '4 A', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What are the steps followed to achieve Pulse Code Modulation?', null, 'PCM = sampling, quantizing and coding (encoding into binary).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sampling, quantizing, coding', true, 1), ('B', 'Sampling, quantizing, modulation', false, 2), ('C', 'Coding, modulating, packetizing', false, 3), ('D', 'Detecting, sampling, quantizing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Quadrature Amplitude Modulation (QAM), the carrier is modulated by:', null, 'QAM varies both the amplitude and the phase of the carrier (two quadrature carriers).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'Phase', false, 2), ('C', 'Both amplitude and phase', true, 3), ('D', 'Amplitude', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The device in a vacuum tube that allows a smaller signal to control a larger one is a:', null, 'The control grid lets a small grid voltage control the larger plate current.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Triode', false, 1), ('B', 'Grid', true, 2), ('C', 'Filament', false, 3), ('D', 'Plate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The number of codes that an eight-element ternary code can represent is:', null, 'Each element has 3 states: 3⁸ = 6561 codes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6561', true, 1), ('B', '256', false, 2), ('C', '2187', false, 3), ('D', '128', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The varactor diode is usually:', null, 'A varactor is reverse biased; its junction capacitance varies with the reverse voltage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Forward biased', false, 1), ('B', 'Unbiased', false, 2), ('C', 'Reverse biased', true, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A transmission line of characteristic impedance 50 Ω is terminated by a 50 Ω load. When excited by a sinusoidal voltage source at 10 GHz, the phase difference between two points spaced 2 mm apart on the line is found to be π/4 radians. The phase velocity of the wave along the line is:', null, 'βd = π/4 over 2 mm → λ = 16 mm; v = fλ = 10 × 10⁹ × 0.016 = 1.6 × 10⁸ m/s.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.8 × 10⁸ m/s', false, 1), ('B', '3 × 10⁸ m/s', false, 2), ('C', '1.6 × 10⁸ m/s', true, 3), ('D', '1.2 × 10⁸ m/s', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An analog signal is band-limited to 4 kHz, sampled at the Nyquist rate and the samples are quantized into 4 levels. The quantized levels are assumed to be independent and equally probable. If we transmit two quantized samples per second, the information rate is ________ bits/second.', null, '4 equally likely levels carry log₂4 = 2 bits per sample; 2 samples/s → 4 bits/s.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3', false, 1), ('B', '2', false, 2), ('C', '1', false, 3), ('D', '4', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The output Y in the circuit shown is always ''1'' when', null, 'Y = PQ + QR + RP (majority function): Y = 1 when two or more inputs are 1.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), '/papers/me/tech3-ece-2013-gates.png')
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Any odd number of the inputs P, Q, R is ''0''', false, 1), ('B', 'Any odd number of the inputs P, Q, R is ''1''', false, 2), ('C', 'Two or more of the inputs P, Q, R are ''1''', true, 3), ('D', 'Two or more of the inputs P, Q, R are ''0''', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A transistor in common emitter mode has:', null, 'CE: medium (about 1 kΩ) input resistance and high (tens of kΩ) output resistance.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'High input resistance and low output resistance', false, 1), ('B', 'Medium input resistance and high output resistance', true, 2), ('C', 'Very low input resistance and a low output resistance', false, 3), ('D', 'High input resistance and a high output resistance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Drift current in semiconductors depends upon', null, 'Drift current density J = q(nμn + pμp)E depends on the electric field and the carrier concentration (diffusion depends on the gradient).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only the carrier concentration gradient', false, 1), ('B', 'Both the electric field and the carrier concentration gradient', false, 2), ('C', 'Both the electric field and the carrier concentration', true, 3), ('D', 'Only the electric field', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A Zener diode, when used in voltage stabilization circuits, is biased in the:', null, 'A Zener diode regulates in its reverse breakdown region.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Forward bias constant current mode', false, 1), ('B', 'Reverse breakdown region', true, 2), ('C', 'Forward bias region', false, 3), ('D', 'Reverse bias region below the breakdown voltage', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For the transfer function G(jω) = 5 + jω, the corresponding Nyquist plot for positive frequency has the form (plots a to d are shown in the figure):', null, 'Real part fixed at 5 and imaginary part ω from 0 to ∞: a vertical line starting at σ = 5 going upwards.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), '/papers/me/tech3-ece-2013-nyquist.png')
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Plot c in the figure', false, 1), ('B', 'Plot a in the figure', true, 2), ('C', 'Plot b in the figure', false, 3), ('D', 'Plot d in the figure', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An intrinsic semiconductor at absolute zero temperature', null, 'At 0 K there are no free carriers, so an intrinsic semiconductor behaves like an insulator.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Has a large number of holes', false, 1), ('B', 'Has a large number of electrons', false, 2), ('C', 'Behaves like a metallic conductor', false, 3), ('D', 'Behaves like an insulator', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If a/b = 0.25, what is the negative value of the reciprocal of the fraction a/b?', null, 'Reciprocal of 0.25 is 4; its negative is −4.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '−6', false, 1), ('B', '−5', false, 2), ('C', '−4', true, 3), ('D', '−11', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following characterizes an analog quantity?', null, 'An analog quantity has a continuous set of values over a range.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It has a continuous set of values over a given range', true, 1), ('B', 'Its values follow a logarithmic response curve', false, 2), ('C', 'Discrete levels represent changes in a quantity', false, 3), ('D', 'It can be described with a finite number of steps', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which type of signal is represented by discrete values?', null, 'Digital signals take discrete values.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Digital', true, 1), ('B', 'Analog', false, 2), ('C', 'Noisy signal', false, 3), ('D', 'Non-linear', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The output of a two-input NAND gate will be low if the two inputs are', null, 'A NAND output is low only when all inputs are 1.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0 0', false, 1), ('B', '1 0', false, 2), ('C', '0 1', false, 3), ('D', '1 1', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the binary equivalent of the decimal number 368?', null, '368 = 256 + 64 + 32 + 16 = 101110000₂.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '101110000', true, 1), ('B', '110110000', false, 2), ('C', '111010000', false, 3), ('D', '111100000', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The breakdown mechanism in a lightly doped p-n junction under reverse biased condition is called:', null, 'Light doping gives a wide depletion layer, so breakdown is by avalanche multiplication.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Zener breakdown', false, 1), ('B', 'Avalanche breakdown', true, 2), ('C', 'Breakdown by tunnelling', false, 3), ('D', 'High voltage breakdown', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Removing the bypass capacitor across the emitter-leg resistor in a CE amplifier causes:', null, 'Without the bypass capacitor RE gives ac negative feedback, so the voltage gain falls (to about RC/RE).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Increase in voltage gain', false, 1), ('B', 'Decrease in voltage gain', true, 2), ('C', 'Decrease in current gain', false, 3), ('D', 'Increase in current gain', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When a step input is given to an op-amp integrator, the output will be', null, 'The integral of a step is a ramp.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A rectangular wave', false, 1), ('B', 'A triangular wave with dc bias', false, 2), ('C', 'A sinusoidal wave', false, 3), ('D', 'A ramp', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer both parts about microwaves.

a) Define microwaves. (2 marks)', 'a) Microwaves are electromagnetic waves with frequencies from about 300 MHz to 300 GHz, i.e. wavelengths from about 1 m down to 1 mm, lying between radio waves and infrared in the spectrum. They travel essentially in straight lines (line of sight), can be focused by small high-gain antennas and offer large bandwidths.', null, '[{"point": "Electromagnetic waves of about 300 MHz to 300 GHz (wavelength about 1 m to 1 mm)", "marks": 1}, {"point": "Between radio waves and infrared; travel in straight lines (line of sight), short wavelength allows small high-gain antennas and wide bandwidth", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2013-s1', 1, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer both parts about microwaves.

b) List some applications of microwaves. (3 marks)', 'b) Applications: point-to-point microwave links and mobile network backhaul; satellite communication and broadcasting (C, Ku, Ka bands); mobile phones, Wi-Fi and Bluetooth; radar for air traffic control, weather and speed measurement; GPS navigation; microwave ovens and industrial heating and drying; medical uses such as diathermy and tumour ablation; radio astronomy and remote sensing.', null, '[{"point": "Any three or more, e.g. terrestrial microwave links/backhaul, satellite communication, mobile phones/Wi-Fi/Bluetooth, radar (weather, air traffic, speed), microwave ovens/industrial heating, GPS, medical diathermy, radio astronomy/remote sensing", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2013-s1', 2, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A series RLC circuit has R = 25 Ω, L = 0.04 H and C = 0.01 μF.

a) Calculate the resonance frequency. (2 marks)', 'a) f₀ = 1/(2π√(LC)) = 1/(2π√(0.04 × 0.01 × 10⁻⁶)) = 1/(2π × 2 × 10⁻⁵) ≈ 7957.7 Hz (about 7.96 kHz).', null, '[{"point": "f₀ = 1/(2π√(LC)) = 1/(2π√(4 × 10⁻¹⁰)) ≈ 7958 Hz", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2013-s2', 1, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A series RLC circuit has R = 25 Ω, L = 0.04 H and C = 0.01 μF.

b) If a 1 V source of the same frequency as the resonance frequency is applied to the circuit, calculate the frequencies at which the voltages across L and C are maximum. (3 marks)', 'b) Quality factor Q = (1/R)√(L/C) = (1/25)√(0.04/10⁻⁸) = 2000/25 = 80, so at resonance VL = VC = QV = 80 V for a 1 V source.
For a series RLC circuit fed with a constant-amplitude source, the capacitor voltage peaks slightly below f₀ and the inductor voltage slightly above it:
f_C = f₀√(1 − 1/(2Q²)) = 7957.7 × √(1 − 1/12,800) ≈ 7957.4 Hz;
f_L = f₀/√(1 − 1/(2Q²)) ≈ 7958.0 Hz.
Because Q is high (80), both are within about 0.3 Hz of the resonance frequency.', null, '[{"point": "Q = (1/R)√(L/C) = 80; at f₀, VL = VC = QV = 80 V", "marks": 1}, {"point": "VC maximum at f_C = f₀√(1 − 1/(2Q²)) ≈ 7957.4 Hz; VL maximum at f_L = f₀/√(1 − 1/(2Q²)) ≈ 7958.0 Hz (slightly below and above f₀)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2013-s2', 2, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
Television broadcasting has been a very effective medium for information dissemination and mode of communication. The Royal Government has recently announced its intention to introduce private television stations to offer a choice of service in visual media. You are hired to develop a comprehensive proposal to set up a television station. Your proposal should include the technical details of the studio, transmission and radio spectrum specifications.

1. Outline your proposal for the television station and give the technical details of the studio. (20 marks)', 'Proposal outline: purpose and target audience; coverage (Thimphu first, then nationwide); licence and frequency application to the regulator; site with power and fibre access; organisation (technical, news and programme staff); phased implementation, budget and revenue (advertising, subscriptions).
Studio: one main production studio (about 10 × 12 m) with acoustic treatment and air-conditioning, a lighting grid with LED soft lights and key/fill/back lights, interchangeable sets and a chroma-key wall; a smaller news/interview studio.
Video chain: three or more HD cameras (1080i/50, matching the 50 Hz power) with camera control units, teleprompters and tripods/pedestals; a production control room with a vision mixer (switcher), character generator/graphics, multiviewer monitors, a sync pulse generator (genlock) and routing matrix (SDI or IP, SMPTE ST 2110); video servers for recording and automated playout; non-linear editing suites, ingest and a media asset management/archive system.
Audio chain: lapel and boom microphones, an audio mixing console, monitoring speakers and headphones, and intercom/talkback between studio and control room.
Master control room: playout automation, logo insertion, loudness and quality monitoring, encoding for the transmission feeds. Support: reliable power (UPS plus diesel generator), earthing and lightning protection, test equipment, trained engineers and a maintenance plan.', null, '[{"point": "Proposal outline: aims/coverage, licensing with regulator, site, organisation, phased plan, budget", "marks": 4}, {"point": "Studio facilities: production studio with acoustic treatment, lighting grid, sets, chroma key", "marks": 4}, {"point": "Video chain: HD cameras with CCUs, vision mixer/switcher, graphics/CG, monitors, sync/genlock, recording/playout servers, newsroom/editing (NLE), MAM/archive", "marks": 6}, {"point": "Audio chain: microphones, audio mixer, monitoring, intercom/talkback", "marks": 3}, {"point": "Master control room, power supply (UPS, generator), earthing, standards (HD 1080i/50, SDI/IP), staffing and maintenance", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2013-case1', 1, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
Television broadcasting has been a very effective medium for information dissemination and mode of communication. The Royal Government has recently announced its intention to introduce private television stations to offer a choice of service in visual media. You are hired to develop a comprehensive proposal to set up a television station. Your proposal should include the technical details of the studio, transmission and radio spectrum specifications.

2. Describe the transmission system you would propose to deliver the programmes to viewers. (15 marks)', '1. Encoding: the programme from master control is compressed (H.264/HEVC) and multiplexed with other services.
2. Studio-to-transmitter link: an optical-fibre link (with microwave backup) carries the multiplex to the main transmitter site on a high hill overlooking the main towns.
3. Terrestrial transmission: a digital terrestrial (DVB-T2) modulator and solid-state UHF transmitter with a channel filter/combiner, low-loss coaxial feeder and a directional or omni panel antenna on a mast. Coverage is planned with terrain software for the required effective radiated power and field strength.
4. Mountain coverage: Bhutan''s valleys block line of sight, so transmitters/gap fillers in other valleys are fed by satellite, fibre or microwave, possibly as a single-frequency network.
5. Satellite: a C- or Ku-band uplink (or leased capacity) for nationwide direct-to-home and for feeding cable head-ends and remote transmitters.
6. Other platforms: feeds to cable TV operators and IPTV/OTT streaming over the internet and mobile networks.
7. Reliability: N+1 transmitters, standby power, remote monitoring and spare parts.', null, '[{"point": "Studio-to-transmitter link: fibre or microwave STL to main transmitter site on a high point", "marks": 3}, {"point": "Digital terrestrial transmission (DVB-T2): encoder/multiplexer, modulator, transmitter, combiner, feeder, antenna; ERP and coverage planning", "marks": 5}, {"point": "Coverage of mountainous terrain: repeaters/gap fillers, single-frequency network; satellite (DTH) uplink for nationwide coverage", "marks": 4}, {"point": "Other distribution: cable operators, IPTV/OTT streaming; redundancy and monitoring", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2013-case1', 2, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
Television broadcasting has been a very effective medium for information dissemination and mode of communication. The Royal Government has recently announced its intention to introduce private television stations to offer a choice of service in visual media. You are hired to develop a comprehensive proposal to set up a television station. Your proposal should include the technical details of the studio, transmission and radio spectrum specifications.

3. Give the radio spectrum specifications your station would need. (15 marks)', 'Terrestrial broadcast: UHF bands IV/V - about 470-694 MHz (698 MHz in some plans) after the digital dividend - with 7 or 8 MHz channels as set in the national frequency plan; one channel carries a DVB-T2 multiplex of several HD/SD programmes.
Transmission parameters: OFDM (e.g. 32k mode), modulation from QPSK to 256-QAM, a suitable FEC code rate and guard interval (trading capacity against robustness), giving about 25-40 Mbit/s per multiplex; transmitter power and ERP (e.g. 1-5 kW ERP for the main site), horizontal or vertical polarisation and the antenna pattern.
Links: a microwave STL band (for example 7 or 13 GHz) with its bandwidth; satellite uplink in C band (about 5.9-6.4 GHz up / 3.7-4.2 GHz down) or Ku band (about 14 GHz up / 11-12 GHz down).
Licensing: frequency assignments and a broadcasting licence from the national regulator, coordination with neighbouring countries through the ITU, protection from interference and compliance with the emission masks and power limits in the licence.', null, '[{"point": "Frequency band: UHF bands IV/V (about 470-694/698 MHz) for DTT; channel bandwidth 7 or 8 MHz per the national channel plan", "marks": 4}, {"point": "Modulation/standard parameters: DVB-T2, OFDM, QPSK-256QAM, FEC code rate, guard interval; bit rate per multiplex; transmitter power/ERP, polarisation", "marks": 5}, {"point": "Links: STL microwave band (e.g. 7/13 GHz), satellite uplink C band (≈ 5.9-6.4 GHz) or Ku band (≈ 14 GHz)", "marks": 3}, {"point": "Licensing and coordination: apply to national regulator, ITU/cross-border coordination, interference protection, emission masks", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2013-case1', 3, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
Sampling is the first step in converting an analog signal into a digital one, and the sampling theorem sets how fast a signal must be sampled so that it can be recovered.

1. What is sampling? Describe the sampling theorem. (15 marks)', 'Sampling is the process of converting a continuous-time signal x(t) into a sequence of values x(nTs) taken at discrete instants, normally equally spaced at the sampling interval Ts (sampling frequency fs = 1/Ts). It is the first step of analog-to-digital conversion and PCM, followed by quantization and coding.
Sampling theorem (Nyquist-Shannon): a signal band-limited to a highest frequency fm (no components above fm) is completely represented by, and can be exactly recovered from, its samples if they are taken at a rate fs ≥ 2fm. The minimum rate 2fm is the Nyquist rate and 1/(2fm) the Nyquist interval.
If fs < 2fm, high-frequency components fold back into lower frequencies (aliasing) and the signal cannot be recovered. In practice the signal is first passed through an anti-aliasing low-pass filter and sampled somewhat above the Nyquist rate, e.g. telephone speech limited to 3.4 kHz sampled at 8 kHz, and audio up to 20 kHz sampled at 44.1 kHz.', null, '[{"point": "Sampling: taking values of a continuous-time signal at discrete, usually regular, instants Ts (fs = 1/Ts) - first step of A/D conversion/PCM", "marks": 5}, {"point": "Theorem: a band-limited signal with highest frequency fm is completely described by and can be recovered from samples taken at fs ≥ 2fm (Nyquist rate 2fm, Nyquist interval 1/(2fm))", "marks": 6}, {"point": "Conditions/consequences: band-limiting (anti-aliasing filter), aliasing if fs < 2fm, practical fs > 2fm (e.g. speech 8 kHz, CD 44.1 kHz)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2013-case2', 1, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
Sampling is the first step in converting an analog signal into a digital one, and the sampling theorem sets how fast a signal must be sampled so that it can be recovered.

2. With an example, explain the spectrum (frequency-domain) view of sampling. (20 marks)', 'Ideal sampling multiplies x(t) by an impulse train with period Ts: xs(t) = x(t) Σ δ(t − nTs). Multiplication in time is convolution in frequency, and the spectrum of the impulse train is another impulse train at multiples of fs, so
Xs(f) = fs Σ X(f − kfs), k = ..., −1, 0, 1, ...
The spectrum of the sampled signal is therefore the original spectrum X(f) repeated (with scale fs) around 0, ±fs, ±2fs, ...
Example: a speech signal band-limited to fm = 4 kHz.
- fs = 10 kHz (> 2fm): copies occupy −4 to 4 kHz, 6-14 kHz, 16-24 kHz ...; they are separated by a 2 kHz guard band, so a low-pass filter can pick out the original.
- fs = 8 kHz (= 2fm, Nyquist rate): the copies just touch at 4 kHz; recovery needs an ideal filter.
- fs = 6 kHz (< 2fm): the copy centred at 6 kHz spans 2-10 kHz and overlaps the original (0-4 kHz): aliasing - e.g. a 5 kHz tone appears at 6 − 5 = 1 kHz and cannot be separated.
(Sketches: the triangular baseband spectrum and its repeated copies for each of the three cases.)', null, '[{"point": "Ideal sampling = multiplication by impulse train; spectrum Xs(f) = fs Σ X(f − kfs)", "marks": 6}, {"point": "Spectrum: replicas of X(f) centred at 0, ±fs, ±2fs, ...", "marks": 4}, {"point": "Example with numbers, e.g. fm = 4 kHz: fs = 10 kHz gives separated copies (guard band 2 kHz); fs = 8 kHz copies just touch; fs = 6 kHz copies overlap → aliasing (5 kHz appears as 1 kHz)", "marks": 6}, {"point": "Sketches of the three cases", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2013-case2', 2, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
Sampling is the first step in converting an analog signal into a digital one, and the sampling theorem sets how fast a signal must be sampled so that it can be recovered.

3. Explain, with an example, how the original signal is reconstructed from its samples. (15 marks)', 'Reconstruction passes the sampled signal through a low-pass (reconstruction) filter that keeps only the baseband copy of the spectrum and rejects the copies around ±fs, ±2fs, .... The ideal filter has gain Ts and a cut-off between fm and fs − fm.
In the time domain this is sinc interpolation: x(t) = Σ x(nTs) sinc[(t − nTs)/Ts]; each sample is replaced by a sinc pulse and their sum gives back exactly the original band-limited signal when fs ≥ 2fm.
In practice a DAC with a zero-order hold produces a staircase waveform (its spectrum has sinc-shaped droop and residual images), which is smoothed by an analog low-pass reconstruction filter, sometimes with equalisation for the droop.
Example: a 4 kHz-limited signal sampled at 10 kHz has its first image starting at 6 kHz, so a practical low-pass filter passing 0-4 kHz and attenuating above 6 kHz recovers it; sampling at a higher rate (oversampling) widens the guard band and makes the filter simpler. If the signal had been sampled below 8 kHz, no filter could remove the aliased components.', null, '[{"point": "Reconstruction by an ideal low-pass filter with cut-off between fm and fs − fm (gain Ts) - keeps only the baseband copy", "marks": 5}, {"point": "Time domain: sinc interpolation x(t) = Σ x(nTs) sinc[(t − nTs)/Ts]", "marks": 4}, {"point": "Practical: DAC with zero-order hold (staircase, sinc droop) followed by a smoothing/reconstruction filter; oversampling eases the filter; example numbers", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Electronics and Communication Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ece2013-case2', 3, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'npn transistors are generally preferred to pnp transistors in integrated and high-speed circuits mainly because', null, 'In an npn transistor the minority carriers crossing the base are electrons, whose mobility (and diffusion constant) is about 2-3 times that of holes, giving higher gain and speed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'pnp transistors cannot be made in silicon', false, 1), ('B', 'npn transistors do not need a base region', false, 2), ('C', 'holes have higher mobility than electrons', false, 3), ('D', 'electrons have higher mobility than holes', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A computer must produce a smoothly varying voltage to drive a loudspeaker. The data converter needed between the computer and the loudspeaker amplifier is a(n)', null, 'A DAC converts the computer''s digital codes into an analog voltage for an analog output device.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electronics-and-communication-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electronics and Communication Engineering): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electronics-communication-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'digital-to-analog converter (DAC)', true, 1), ('B', 'decoder', false, 2), ('C', 'analog-to-digital converter (ADC)', false, 3), ('D', 'multiplexer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
commit;

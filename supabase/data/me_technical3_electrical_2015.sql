-- ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'electrical-engineering', 'Electrical Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'electrical-engineering-2025') is null then raise exception 'unknown specialisation electrical-engineering-2025'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One coulomb of electrical charge is contributed by how many electrons?', null, '1 C/1.6 × 10⁻¹⁹ C = 6.25 × 10¹⁸ = 0.625 × 10¹⁹ electrons.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10¹⁹', false, 1), ('B', '1.6 × 10¹²', false, 2), ('C', '1.6 × 10¹⁹', false, 3), ('D', '0.625 × 10¹⁹', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a series RLC circuit, if C is increased while R and L remain constant, the resonant frequency will', null, 'f₀ = 1/(2π√(LC)); a larger C lowers f₀.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'double', false, 1), ('B', 'increase', false, 2), ('C', 'remain the same', false, 3), ('D', 'decrease', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the figure shown, what will be the current passing through the 2 Ω resistor?', null, 'The 1 A divides between the 1 Ω shunt and the 1 + 2 = 3 Ω branch: I(2 Ω) = 1 × 1/(1 + 3) = 0.25 A.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), '/papers/me/tech3-electrical-2015-circuit.png')
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.25 A', true, 1), ('B', '0.75 A', false, 2), ('C', '0.5 A', false, 3), ('D', '1 A', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a pnp transistor, the majority carriers in the emitter are', null, 'The emitter of a pnp transistor is p-type: its majority carriers are holes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'neither', false, 1), ('B', 'both', false, 2), ('C', 'holes', true, 3), ('D', 'free electrons', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a normally biased npn transistor, the electrons in the emitter have enough energy to overcome the barrier potential of the', null, 'Emitter electrons must cross the forward-biased base-emitter junction barrier.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'base-emitter junction', true, 1), ('B', 'collector-base junction', false, 2), ('C', 'recombination path', false, 3), ('D', 'base-collector junction', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The internal resistance of a battery cell increases with', null, 'A longer path through the electrolyte between the electrodes means more resistance.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'an increase in the concentration of the electrolyte', false, 1), ('B', 'an increase in the size of the electrodes', false, 2), ('C', 'an increase in the distance between the two electrodes', true, 3), ('D', 'an increase in the area of the plates inside the electrolyte', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The negative electrode (anode) of a simple voltaic cell is made of', null, 'Zinc dissolves (is oxidised) and is the negative electrode of a simple voltaic cell.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'carbon', false, 1), ('B', 'zinc', true, 2), ('C', 'lead', false, 3), ('D', 'copper', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the most expensive part of an electric vehicle?', null, 'The battery pack is the costliest single part of an electric vehicle.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Electric motor', false, 1), ('B', 'Controller', false, 2), ('C', 'Battery', true, 3), ('D', 'Body of the car', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The equation of a 25-cycle (25 Hz) sinusoidal current with an rms value of 30 A will be', null, 'Im = 30√2 = 42.4 A; ω = 2π × 25 = 50π rad/s.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '30 sin 50πt', false, 1), ('B', '42.4 sin 50πt', true, 2), ('C', '30 sin 25πt', false, 3), ('D', '42.4 sin 25πt', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The supply voltage for a 400 W, 4 Ω load is', null, 'V = √(PR) = √(400 × 4) = 40 V.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '400 V', false, 1), ('B', '200 V', false, 2), ('C', '20 V', false, 3), ('D', '40 V', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The time constant of an RL circuit is 1 second and its inductance is 8 H. The resistance of the coil is _______ Ω.', null, 'τ = L/R, so R = 8/1 = 8 Ω.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1', false, 1), ('B', '8', true, 2), ('C', '0.25', false, 3), ('D', '1/8', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '(i) In a star connection, the line current is equal to the phase current.
(ii) In a delta connection, the line voltage is equal to the phase voltage.
For a given phase connected to the particular line, which of the statements is true?', null, 'Both are true: I_L = I_ph in star and V_L = V_ph in delta.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Both (i) and (ii)', true, 1), ('B', 'Only (ii)', false, 2), ('C', 'None of these', false, 3), ('D', 'Only (i)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A delta connection contains three equal impedances of 60 Ω. The impedance of each arm of the equivalent star connection will be', null, 'Balanced delta to star: Z_Y = Z_Δ/3 = 20 Ω.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20 Ω', true, 1), ('B', '15 Ω', false, 2), ('C', '30 Ω', false, 3), ('D', '40 Ω', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Three elements having conductances G1, G2 and G3 are connected in parallel. Their combined conductance will be', null, 'Conductances in parallel add.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1/G1 + 1/G2 + 1/G3', false, 1), ('B', 'G1 + G2 + G3', true, 2), ('C', '(1/G1 + 1/G2 + 1/G3)⁻¹', false, 3), ('D', '1/(G1 + G2 + G3)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following materials has the highest electrical conductivity?', null, 'Silver has the highest conductivity of all metals.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Silver', true, 1), ('B', 'Copper', false, 2), ('C', 'Aluminium', false, 3), ('D', 'Steel', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a circuit containing two unequal resistors in parallel,', null, 'Parallel elements share the same voltage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the heat losses in both are the same', false, 1), ('B', 'the currents in both are the same', false, 2), ('C', 'the voltage drops across both are the same', true, 3), ('D', 'the voltage drops are according to their resistance values', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All the resistances in the figure shown are 1 Ω each. The current (in amperes) through the battery is', null, 'Stages of 1, 2, 4 and 8 parallel 1 Ω resistors in series: R = 1 + 1/2 + 1/4 + 1/8 = 15/8 Ω; I = 1/(15/8) = 8/15 A.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), '/papers/me/tech3-electrical-2015-ladder.png')
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2/15', false, 1), ('B', '8/15', true, 2), ('C', '4/15', false, 3), ('D', '1/15', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One (metric) horsepower is equal to', null, 'Metric horsepower ≈ 735.5 W (the imperial hp is 746 W).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '75 W', false, 1), ('B', '735 W', true, 2), ('C', '102 W', false, 3), ('D', '550 W', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Permanent magnets are made from which of the following materials?', null, 'Permanent magnets use hard ferromagnetic materials (e.g. alnico, ferrite, NdFeB).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ferromagnetic', true, 1), ('B', 'Diamagnetic', false, 2), ('C', 'Paramagnetic', false, 3), ('D', 'Soft iron', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Inside a hollow charged conducting sphere, the electric field', null, 'Charge resides on the outer surface; the field inside a conductor''s cavity is zero.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'changes with distance from the centre of the sphere', false, 1), ('B', 'is a non-zero constant', false, 2), ('C', 'changes with the magnitude of the charge given to the conductor', false, 3), ('D', 'is zero', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which transformer is the secondary nearly short-circuited under normal operating conditions?', null, 'A CT feeds low-impedance ammeters/relays, so its secondary is almost short-circuited.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'CT (current transformer)', true, 1), ('B', 'Distribution transformer', false, 2), ('C', 'PT (potential transformer)', false, 3), ('D', 'Power transformer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The current in a 1 H inductor changes at a rate of 1 A/s. Find the voltage across it.', null, 'v = L di/dt = 1 × 1 = 1 V.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of these', false, 1), ('B', '0.5 V', false, 2), ('C', '1 V', true, 3), ('D', '2 V', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The electric field at a point at a distance d from a long straight charged conductor is', null, 'For a long line charge E = λ/(2πε₀d), so E ∝ 1/d.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'proportional to d', false, 1), ('B', 'none of the above', false, 2), ('C', 'inversely proportional to d²', false, 3), ('D', 'inversely proportional to d', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two incandescent bulbs rated P1 and P2 for operation at a specified mains voltage are connected in series across the mains, as shown in the figure. The total power supplied by the mains to the two bulbs is', null, 'R1 = V²/P1, R2 = V²/P2; P = V²/(R1 + R2) = P1P2/(P1 + P2).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), '/papers/me/tech3-electrical-2015-bulbs.png')
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '√(P1P2 + P1P2)', false, 1), ('B', 'P1P2/(P1 + P2)', true, 2), ('C', 'P1 + P2', false, 3), ('D', '√(P1 × P2)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The speed of a 4-pole, 60 Hz synchronous machine will be', null, 'Ns = 120f/P = 120 × 60/4 = 1800 rpm.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2400 rpm', false, 1), ('B', '1800 rpm', true, 2), ('C', '3000 rpm', false, 3), ('D', '3600 rpm', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following has an installed capacity of 64 MW?', null, 'Basochhu: Upper stage 24 MW + Lower stage 40 MW = 64 MW (Kurichhu 60 MW, Chhukha 336 MW, Tala 1020 MW).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tala Hydropower Plant', false, 1), ('B', 'Chhukha Hydropower Plant', false, 2), ('C', 'Basochhu Hydropower Plants', true, 3), ('D', 'Kurichhu Hydropower Plant', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Short-circuit currents are due to', null, 'Any of these faults (LG, LL, LLG, LLL) causes short-circuit current.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'any of these', true, 1), ('B', 'two phase to ground faults', false, 2), ('C', 'phase to phase faults', false, 3), ('D', 'single phase to ground faults', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Name five ways to conserve energy at your home. (5 marks)', '1. Replace incandescent bulbs with LED lamps (they use about one-sixth of the energy for the same light) and switch off lights when leaving a room.
2. Switch off appliances at the wall instead of leaving them on standby (TV, chargers, set-top boxes).
3. Buy energy-efficient (star-rated) appliances such as refrigerators and heaters, and keep the refrigerator door closed and its coils clean.
4. Insulate the house and seal gaps around doors and windows so the room heater runs less; use daylight and sunlight for heating where possible.
5. Use a solar water heater, heat only the water needed, cook with lids on and use a pressure cooker or rice cooker efficiently.
(Other valid points: run washing machines with full loads, use timers or thermostats, iron clothes in one batch.)', null, '[{"point": "Any five practical measures, 1 mark each (e.g. LED lamps, switching off lights/appliances, efficient star-rated appliances, insulation/sealing, solar water heater, using pressure cooker/lids, unplugging standby loads, full loads in washing machines, daylight use)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Prove De Morgan''s theorems. Draw the logic gates and the truth table. (5 marks)', 'De Morgan''s theorems: (1) the complement of a sum equals the product of the complements, (A + B)'' = A''·B''; (2) the complement of a product equals the sum of the complements, (A·B)'' = A'' + B''.
Proof by truth table:
A B | A+B | (A+B)'' | A'' B'' | A''·B'' | A·B | (A·B)'' | A''+B''
0 0 |  0  |   1    | 1  1  |   1   |  0  |   1    |   1
0 1 |  1  |   0    | 1  0  |   0   |  0  |   1    |   1
1 0 |  1  |   0    | 0  1  |   0   |  0  |   1    |   1
1 1 |  1  |   0    | 0  0  |   0   |  1  |   0    |   0
The (A+B)'' and A''·B'' columns are identical, and so are (A·B)'' and A''+B'', so both theorems hold for every input.
Gates: theorem 1 - a NOR gate (OR followed by a bubble) is equivalent to an AND gate with inverters (bubbles) on both inputs; theorem 2 - a NAND gate is equivalent to an OR gate with bubbles on both inputs.', null, '[{"point": "Statement of both theorems: (A + B)'' = A''·B'' and (A·B)'' = A'' + B''", "marks": 1}, {"point": "Proof by truth table for all four input combinations (both theorems)", "marks": 2}, {"point": "Gate diagrams: NOR = bubbled AND (negative-AND); NAND = bubbled OR (negative-OR)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer both parts about hydropower and transmission.

a) What is the main difference between run-of-the-river hydropower and reservoir-type hydropower? Give one advantage and one disadvantage of each type. (3 marks)', 'a) A run-of-the-river (ROR) scheme diverts the natural river flow through the turbines with little or no storage (at most daily pondage), so output follows the river flow. A reservoir scheme stores water behind a high dam and releases it when needed, so output can be regulated over the day and the seasons.
ROR - advantage: lower cost, small submergence area and less environmental and social impact; disadvantage: output falls sharply in the lean (winter) season and cannot be stored for peaks.
Reservoir - advantage: firm power all year and ability to meet peak demand and regulate floods; disadvantage: high cost, large submergence, resettlement, sedimentation and longer construction time.', null, '[{"point": "Difference: ROR uses the natural flow with little/no storage; reservoir stores water behind a dam to regulate output", "marks": 1}, {"point": "ROR: + low cost/less submergence and environmental impact, − output falls in the dry (winter) season; reservoir: + firm/peaking power all year, − high cost, submergence, resettlement, sedimentation", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-s3', 1, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer both parts about hydropower and transmission.

b) Give one advantage and one disadvantage of an HVDC transmission system. (2 marks)', 'b) HVDC advantage: for long distances the line is cheaper (two conductors, smaller towers) with lower losses, no reactive power or stability limit, and it can link asynchronous grids with fast power control. Disadvantage: converter stations are very expensive, produce harmonics and need reactive power; DC circuit breakers are difficult, so HVDC is uneconomic for short distances.', null, '[{"point": "HVDC advantage: e.g. lower losses and cheaper line over long distances, no reactive power/stability limit, asynchronous links, fast power control", "marks": 1}, {"point": "HVDC disadvantage: e.g. expensive converter stations, harmonics, needs reactive support, DC circuit breaking difficult, uneconomic for short distances", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-s3', 2, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A residential consumer in Gelephu has the following connected load: 10 compact fluorescent lamps (CFL) of 15 W each; 5 incandescent lamps (bulbs) of 100 W each; 1 LCD TV of 40 W; 1 electric boiler of 1000 W; 1 rice cooker of 1000 W; 1 refrigerator of 200 W; and 1 electric room heater of 1500 W.
Her use of electricity during a day is: 11 pm to 6 am - 3 CFLs (outdoor) and refrigerator; 6 am to 7 am - electric boiler, TV and refrigerator; 7 am to 8 am - rice cooker and refrigerator; 8 am to 6 pm - refrigerator; 6 pm to 7 pm - electric boiler, refrigerator and TV; 7 pm to 8 pm - rice cooker, 5 CFLs, refrigerator and 3 bulbs; 8 pm to 11 pm - TV, refrigerator and heater.
Electricity tariff: Block I, 0-100 kWh/month, Nu 1.28/kWh; Block II, 101-300 kWh/month, Nu 2.45/kWh; Block III, above 300 kWh/month, Nu 3.23/kWh.
Find:

a) The connected load. (1 mark)', 'a) Connected load = 10 × 15 + 5 × 100 + 40 + 1000 + 1000 + 200 + 1500 = 150 + 500 + 40 + 1000 + 1000 + 200 + 1500 = 4390 W (4.39 kW).', null, '[{"point": "150 + 500 + 40 + 1000 + 1000 + 200 + 1500 = 4390 W", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-s4', 1, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A residential consumer in Gelephu has the following connected load: 10 compact fluorescent lamps (CFL) of 15 W each; 5 incandescent lamps (bulbs) of 100 W each; 1 LCD TV of 40 W; 1 electric boiler of 1000 W; 1 rice cooker of 1000 W; 1 refrigerator of 200 W; and 1 electric room heater of 1500 W.
Her use of electricity during a day is: 11 pm to 6 am - 3 CFLs (outdoor) and refrigerator; 6 am to 7 am - electric boiler, TV and refrigerator; 7 am to 8 am - rice cooker and refrigerator; 8 am to 6 pm - refrigerator; 6 pm to 7 pm - electric boiler, refrigerator and TV; 7 pm to 8 pm - rice cooker, 5 CFLs, refrigerator and 3 bulbs; 8 pm to 11 pm - TV, refrigerator and heater.
Electricity tariff: Block I, 0-100 kWh/month, Nu 1.28/kWh; Block II, 101-300 kWh/month, Nu 2.45/kWh; Block III, above 300 kWh/month, Nu 3.23/kWh.
Find:

b) The maximum demand. (1 mark)', 'b) Loads in each period: 11 pm-6 am 45 + 200 = 245 W; 6-7 am 1000 + 40 + 200 = 1240 W; 7-8 am 1000 + 200 = 1200 W; 8 am-6 pm 200 W; 6-7 pm 1240 W; 7-8 pm 1000 + 75 + 200 + 300 = 1575 W; 8-11 pm 40 + 200 + 1500 = 1740 W. Maximum demand = 1740 W (1.74 kW), from 8 pm to 11 pm.', null, '[{"point": "Highest hourly load 8-11 pm: 40 + 200 + 1500 = 1740 W", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-s4', 2, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A residential consumer in Gelephu has the following connected load: 10 compact fluorescent lamps (CFL) of 15 W each; 5 incandescent lamps (bulbs) of 100 W each; 1 LCD TV of 40 W; 1 electric boiler of 1000 W; 1 rice cooker of 1000 W; 1 refrigerator of 200 W; and 1 electric room heater of 1500 W.
Her use of electricity during a day is: 11 pm to 6 am - 3 CFLs (outdoor) and refrigerator; 6 am to 7 am - electric boiler, TV and refrigerator; 7 am to 8 am - rice cooker and refrigerator; 8 am to 6 pm - refrigerator; 6 pm to 7 pm - electric boiler, refrigerator and TV; 7 pm to 8 pm - rice cooker, 5 CFLs, refrigerator and 3 bulbs; 8 pm to 11 pm - TV, refrigerator and heater.
Electricity tariff: Block I, 0-100 kWh/month, Nu 1.28/kWh; Block II, 101-300 kWh/month, Nu 2.45/kWh; Block III, above 300 kWh/month, Nu 3.23/kWh.
Find:

c) The energy consumed in a day. (1 mark)', 'c) Energy = 245 × 7 + 1240 × 1 + 1200 × 1 + 200 × 10 + 1240 × 1 + 1575 × 1 + 1740 × 3 = 1715 + 1240 + 1200 + 2000 + 1240 + 1575 + 5220 = 14,190 Wh = 14.19 kWh per day.', null, '[{"point": "1715 + 1240 + 1200 + 2000 + 1240 + 1575 + 5220 Wh = 14.19 kWh/day", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-s4', 3, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A residential consumer in Gelephu has the following connected load: 10 compact fluorescent lamps (CFL) of 15 W each; 5 incandescent lamps (bulbs) of 100 W each; 1 LCD TV of 40 W; 1 electric boiler of 1000 W; 1 rice cooker of 1000 W; 1 refrigerator of 200 W; and 1 electric room heater of 1500 W.
Her use of electricity during a day is: 11 pm to 6 am - 3 CFLs (outdoor) and refrigerator; 6 am to 7 am - electric boiler, TV and refrigerator; 7 am to 8 am - rice cooker and refrigerator; 8 am to 6 pm - refrigerator; 6 pm to 7 pm - electric boiler, refrigerator and TV; 7 pm to 8 pm - rice cooker, 5 CFLs, refrigerator and 3 bulbs; 8 pm to 11 pm - TV, refrigerator and heater.
Electricity tariff: Block I, 0-100 kWh/month, Nu 1.28/kWh; Block II, 101-300 kWh/month, Nu 2.45/kWh; Block III, above 300 kWh/month, Nu 3.23/kWh.
Find:

d) The monthly energy bill if the consumption is the same every day. (1 mark)', 'd) For a 30-day month: 14.19 × 30 = 425.7 kWh. Bill = 100 × 1.28 + 200 × 2.45 + 125.7 × 3.23 = 128 + 490 + 406.0 = about Nu 1024 per month.', null, '[{"point": "30 days: 425.7 kWh; 100 × 1.28 + 200 × 2.45 + 125.7 × 3.23 ≈ Nu 1024", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-s4', 4, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S4d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A residential consumer in Gelephu has the following connected load: 10 compact fluorescent lamps (CFL) of 15 W each; 5 incandescent lamps (bulbs) of 100 W each; 1 LCD TV of 40 W; 1 electric boiler of 1000 W; 1 rice cooker of 1000 W; 1 refrigerator of 200 W; and 1 electric room heater of 1500 W.
Her use of electricity during a day is: 11 pm to 6 am - 3 CFLs (outdoor) and refrigerator; 6 am to 7 am - electric boiler, TV and refrigerator; 7 am to 8 am - rice cooker and refrigerator; 8 am to 6 pm - refrigerator; 6 pm to 7 pm - electric boiler, refrigerator and TV; 7 pm to 8 pm - rice cooker, 5 CFLs, refrigerator and 3 bulbs; 8 pm to 11 pm - TV, refrigerator and heater.
Electricity tariff: Block I, 0-100 kWh/month, Nu 1.28/kWh; Block II, 101-300 kWh/month, Nu 2.45/kWh; Block III, above 300 kWh/month, Nu 3.23/kWh.
Find:

e) Name the electricity regulating body that approves electricity tariffs in Bhutan. (1 mark)', 'e) The Bhutan Electricity Authority (BEA), the regulator under the Electricity Act of Bhutan 2001, approved tariffs in 2015; it is now called the Electricity Regulatory Authority (ERA).', null, '[{"point": "Bhutan Electricity Authority (BEA), now the Electricity Regulatory Authority (ERA)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-s4', 5, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S4e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
A ferro-alloy industry located in Pasakha produces ferro-silicon alloys by melting raw materials at a very high temperature in an electric furnace. The mixture of raw materials is brought to this temperature with the help of heating elements (three electrodes) in the furnace. To improve the performance of the industry, your assignment is to carry out a diagnosis of the transformers used in the industry. The electrical network of the industry has the following connections:
- A three-phase main transformer of 25 MVA, 66 kV/11 kV.
- Two cables come out of the main transformer.
- One cable from the main transformer (after the voltage is stepped down) goes to the three electrodes of the furnace through three single-phase transformers of 7 MVA each. Each electrode is a 3 MW load.
- The other cable from the main transformer goes to 10 different loads (motors, fans and pumps) through a three-phase auxiliary transformer of 2.5 MVA, 11 kV/433 V.

1. Draw the electrical single line diagram for the above network. (5 marks)', 'Single line diagram (described): 66 kV incoming line → isolator → circuit breaker (with CT, PT and lightning arrester) → 25 MVA, 66/11 kV three-phase main transformer → 11 kV incomer breaker → 11 kV bus. From the 11 kV bus two cable feeders leave, each through its own breaker and CTs:
Feeder 1 (furnace): 11 kV cable → three 7 MVA single-phase furnace transformers (one per phase) → electrodes 1, 2 and 3 (3 MW each) in the furnace.
Feeder 2 (auxiliary): 11 kV cable → 2.5 MVA, 11 kV/433 V three-phase auxiliary transformer → LV ACB → 433 V bus → 10 outgoing MCCB/starter feeders to motors, fans and pumps.
Symbols: circles for transformers, squares for breakers, single lines for three-phase circuits, ratings written beside each item.', null, '[{"point": "66 kV incomer → 25 MVA, 66/11 kV main transformer with breakers/isolators, CTs/PTs", "marks": 1.5}, {"point": "11 kV bus with two outgoing cables (breakers)", "marks": 1}, {"point": "Furnace feeder: three 7 MVA single-phase transformers → three 3 MW electrodes", "marks": 1.5}, {"point": "Auxiliary feeder: 2.5 MVA, 11 kV/433 V transformer → LV bus → 10 motor/fan/pump loads", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case1', 1, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
A ferro-alloy industry located in Pasakha produces ferro-silicon alloys by melting raw materials at a very high temperature in an electric furnace. The mixture of raw materials is brought to this temperature with the help of heating elements (three electrodes) in the furnace. To improve the performance of the industry, your assignment is to carry out a diagnosis of the transformers used in the industry. The electrical network of the industry has the following connections:
- A three-phase main transformer of 25 MVA, 66 kV/11 kV.
- Two cables come out of the main transformer.
- One cable from the main transformer (after the voltage is stepped down) goes to the three electrodes of the furnace through three single-phase transformers of 7 MVA each. Each electrode is a 3 MW load.
- The other cable from the main transformer goes to 10 different loads (motors, fans and pumps) through a three-phase auxiliary transformer of 2.5 MVA, 11 kV/433 V.

2. The main transformer (25 MVA, 66/11 kV) has a primary resistance of 2.78 Ω and a secondary resistance of 0.02 Ω (per phase). Its eddy current loss is 50 kW and its hysteresis loss is 50 kW. Calculate the copper loss and the core loss. (5 marks)', 'Full-load currents: I1 = 25 × 10⁶/(√3 × 66,000) = 218.7 A; I2 = 25 × 10⁶/(√3 × 11,000) = 1312.2 A.
Copper loss (taking the resistances per phase) = 3 × I1²R1 + 3 × I2²R2 = 3 × 218.7² × 2.78 + 3 × 1312.2² × 0.02 = 398.9 kW + 103.3 kW ≈ 502 kW at full load.
Core (iron) loss = eddy current loss + hysteresis loss = 50 + 50 = 100 kW (constant at all loads).', null, '[{"point": "I1 = 25 × 10⁶/(√3 × 66 × 10³) = 218.7 A; I2 = 25 × 10⁶/(√3 × 11 × 10³) = 1312.2 A", "marks": 2}, {"point": "Cu loss = 3(I1²R1 + I2²R2) = 398.9 + 103.3 ≈ 502 kW (full load)", "marks": 2}, {"point": "Core loss = eddy + hysteresis = 50 + 50 = 100 kW", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case1', 2, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
A ferro-alloy industry located in Pasakha produces ferro-silicon alloys by melting raw materials at a very high temperature in an electric furnace. The mixture of raw materials is brought to this temperature with the help of heating elements (three electrodes) in the furnace. To improve the performance of the industry, your assignment is to carry out a diagnosis of the transformers used in the industry. The electrical network of the industry has the following connections:
- A three-phase main transformer of 25 MVA, 66 kV/11 kV.
- Two cables come out of the main transformer.
- One cable from the main transformer (after the voltage is stepped down) goes to the three electrodes of the furnace through three single-phase transformers of 7 MVA each. Each electrode is a 3 MW load.
- The other cable from the main transformer goes to 10 different loads (motors, fans and pumps) through a three-phase auxiliary transformer of 2.5 MVA, 11 kV/433 V.

3. The total load on the secondary side of the auxiliary transformer is 1 MW and the furnace load is 9 MW (3 MW for each electrode). Calculate the total load on the main transformer and its percentage loading at 0.8 power factor. (3 marks)', 'Total load = 1 MW + 9 MW = 10 MW (ignoring the losses of the furnace and auxiliary transformers). Apparent power = 10/0.8 = 12.5 MVA. Percentage loading = 12.5/25 × 100 = 50%.', null, '[{"point": "Total load = 1 + 9 = 10 MW", "marks": 1}, {"point": "At 0.8 pf: 10/0.8 = 12.5 MVA", "marks": 1}, {"point": "Loading = 12.5/25 = 50%", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case1', 3, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
A ferro-alloy industry located in Pasakha produces ferro-silicon alloys by melting raw materials at a very high temperature in an electric furnace. The mixture of raw materials is brought to this temperature with the help of heating elements (three electrodes) in the furnace. To improve the performance of the industry, your assignment is to carry out a diagnosis of the transformers used in the industry. The electrical network of the industry has the following connections:
- A three-phase main transformer of 25 MVA, 66 kV/11 kV.
- Two cables come out of the main transformer.
- One cable from the main transformer (after the voltage is stepped down) goes to the three electrodes of the furnace through three single-phase transformers of 7 MVA each. Each electrode is a 3 MW load.
- The other cable from the main transformer goes to 10 different loads (motors, fans and pumps) through a three-phase auxiliary transformer of 2.5 MVA, 11 kV/433 V.

4. Calculate the efficiency of the main transformer, using a full-load copper loss of 502 kW, a core loss of 100 kW and a rating of 25 MVA at 0.8 pf, for the following loadings: (i) 50% loading [2 marks]; (ii) 60% loading [2 marks]; (iii) 80% loading [2 marks]. (iv) At what ratio of copper loss to core loss does a transformer reach maximum efficiency? Calculate the maximum efficiency and the % loading at which it occurs. [3 marks] (9 marks)', 'Efficiency η = output/(output + core loss + x² × full-load copper loss), with output = x × 25 MVA × 0.8 = 20x MW.
(i) x = 0.5: output = 10 MW; losses = 100 + 0.25 × 502 = 225.5 kW; η = 10,000/10,225.5 = 97.79%.
(ii) x = 0.6: output = 12 MW; losses = 100 + 0.36 × 502 = 280.7 kW; η = 12,000/12,280.7 = 97.71%.
(iii) x = 0.8: output = 16 MW; losses = 100 + 0.64 × 502 = 421.3 kW; η = 16,000/16,421.3 = 97.43%.
(iv) Maximum efficiency occurs when the variable copper loss equals the constant core loss (ratio 1:1). x = √(100/502) = 0.446, i.e. at about 44.6% of full load (11.2 MVA). Output = 0.446 × 20 = 8.93 MW; losses = 100 + 100 = 200 kW; η_max = 8926/9126 = 97.81%.', null, '[{"point": "(i) Output 10 MW; losses 100 + 0.25 × 502 = 225.5 kW; η = 97.8%", "marks": 2}, {"point": "(ii) Output 12 MW; losses 100 + 0.36 × 502 = 280.7 kW; η = 97.7%", "marks": 2}, {"point": "(iii) Output 16 MW; losses 100 + 0.64 × 502 = 421.3 kW; η = 97.4%", "marks": 2}, {"point": "(iv) Maximum when copper loss = core loss (ratio 1:1); x = √(100/502) = 0.446 → 44.6% load; output 8.93 MW, losses 200 kW, η_max ≈ 97.8%", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case1', 4, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
A ferro-alloy industry located in Pasakha produces ferro-silicon alloys by melting raw materials at a very high temperature in an electric furnace. The mixture of raw materials is brought to this temperature with the help of heating elements (three electrodes) in the furnace. To improve the performance of the industry, your assignment is to carry out a diagnosis of the transformers used in the industry. The electrical network of the industry has the following connections:
- A three-phase main transformer of 25 MVA, 66 kV/11 kV.
- Two cables come out of the main transformer.
- One cable from the main transformer (after the voltage is stepped down) goes to the three electrodes of the furnace through three single-phase transformers of 7 MVA each. Each electrode is a 3 MW load.
- The other cable from the main transformer goes to 10 different loads (motors, fans and pumps) through a three-phase auxiliary transformer of 2.5 MVA, 11 kV/433 V.

5. Explain why transformers are rated in kVA or MVA and not in kW or MW. (2 marks)', 'A transformer''s losses, which decide its temperature rise and therefore its rating, are copper loss (depending on current, I²R) and core loss (depending on voltage and frequency). Neither depends on the power factor of the load, which the manufacturer does not know. So the rating is the product V × I, i.e. kVA or MVA, not kW.', null, '[{"point": "Copper loss depends on current and core loss on voltage - neither depends on power factor", "marks": 1}, {"point": "Load pf is not known to the manufacturer; heating/rating set by V × I, so rating is in VA", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case1', 5, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
A ferro-alloy industry located in Pasakha produces ferro-silicon alloys by melting raw materials at a very high temperature in an electric furnace. The mixture of raw materials is brought to this temperature with the help of heating elements (three electrodes) in the furnace. To improve the performance of the industry, your assignment is to carry out a diagnosis of the transformers used in the industry. The electrical network of the industry has the following connections:
- A three-phase main transformer of 25 MVA, 66 kV/11 kV.
- Two cables come out of the main transformer.
- One cable from the main transformer (after the voltage is stepped down) goes to the three electrodes of the furnace through three single-phase transformers of 7 MVA each. Each electrode is a 3 MW load.
- The other cable from the main transformer goes to 10 different loads (motors, fans and pumps) through a three-phase auxiliary transformer of 2.5 MVA, 11 kV/433 V.

6. Explain, with the help of a diagram, how the core loss can be measured by an open-circuit test. (4 marks)', 'Diagram (described): a variable AC supply (through an autotransformer) at rated frequency is connected to the low-voltage winding with an ammeter in series, a wattmeter (current coil in series, pressure coil across the supply) and a voltmeter across the winding; the high-voltage winding is left open.
Procedure: raise the voltage to rated value. The no-load current (2-5% of rated) is so small that the copper loss in the LV winding is negligible, and the HV winding carries no current. Therefore the wattmeter reading W0 equals the core (iron) loss = hysteresis + eddy current loss at rated voltage.
From the readings: cos φ0 = W0/(V0I0); Iw = I0 cos φ0, Im = I0 sin φ0; Rc = V0/Iw, Xm = V0/Im (shunt branch of the equivalent circuit). The test is done on the LV side for safety and convenient instrument ranges.', null, '[{"point": "Circuit: LV side supplied at rated voltage and frequency with voltmeter, ammeter and wattmeter; HV side open", "marks": 2}, {"point": "No-load current is small, so copper loss is negligible; wattmeter reads core loss", "marks": 1}, {"point": "Also gives no-load pf, Rc and Xm", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case1', 6, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
A ferro-alloy industry located in Pasakha produces ferro-silicon alloys by melting raw materials at a very high temperature in an electric furnace. The mixture of raw materials is brought to this temperature with the help of heating elements (three electrodes) in the furnace. To improve the performance of the industry, your assignment is to carry out a diagnosis of the transformers used in the industry. The electrical network of the industry has the following connections:
- A three-phase main transformer of 25 MVA, 66 kV/11 kV.
- Two cables come out of the main transformer.
- One cable from the main transformer (after the voltage is stepped down) goes to the three electrodes of the furnace through three single-phase transformers of 7 MVA each. Each electrode is a 3 MW load.
- The other cable from the main transformer goes to 10 different loads (motors, fans and pumps) through a three-phase auxiliary transformer of 2.5 MVA, 11 kV/433 V.

7. What is silica gel used for in transformers? (2 marks)', 'Silica gel is placed in the breather connected to the conservator tank. When the oil cools and contracts, air is drawn in through the breather; the silica gel absorbs moisture from this air so that the transformer oil and paper insulation stay dry (moisture lowers dielectric strength). It changes colour (e.g. blue to pink, or orange to green) when saturated and is then replaced or reactivated by heating.', null, '[{"point": "Used in the breather of the conservator", "marks": 1}, {"point": "Absorbs moisture from air drawn in as the oil contracts, keeping the oil and insulation dry; blue/orange colour turns pink/green when saturated", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case1', 7, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
A ferro-alloy industry located in Pasakha produces ferro-silicon alloys by melting raw materials at a very high temperature in an electric furnace. The mixture of raw materials is brought to this temperature with the help of heating elements (three electrodes) in the furnace. To improve the performance of the industry, your assignment is to carry out a diagnosis of the transformers used in the industry. The electrical network of the industry has the following connections:
- A three-phase main transformer of 25 MVA, 66 kV/11 kV.
- Two cables come out of the main transformer.
- One cable from the main transformer (after the voltage is stepped down) goes to the three electrodes of the furnace through three single-phase transformers of 7 MVA each. Each electrode is a 3 MW load.
- The other cable from the main transformer goes to 10 different loads (motors, fans and pumps) through a three-phase auxiliary transformer of 2.5 MVA, 11 kV/433 V.

8. If the owner chooses to install the transformers in another plant in Thimphu (higher altitude), what would be the effect on transformer performance? (2 marks)', 'Thimphu is at about 2300-2400 m, well above the 1000 m normally assumed in transformer standards. The air is thinner, so cooling by natural or forced air is less effective and the temperature rise at the same load is higher: the transformer must be derated (or given extra cooling). The thinner air also has lower dielectric strength, so the flashover voltage of bushings and external clearances falls and insulation co-ordination must be corrected.', null, '[{"point": "Thinner air above ~1000 m: poorer cooling (lower air density) → higher temperature rise → derating needed", "marks": 1}, {"point": "Lower dielectric strength of air: external insulation/bushings clearances reduced flashover voltage; correction needed", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case1', 8, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
A ferro-alloy industry located in Pasakha produces ferro-silicon alloys by melting raw materials at a very high temperature in an electric furnace. The mixture of raw materials is brought to this temperature with the help of heating elements (three electrodes) in the furnace. To improve the performance of the industry, your assignment is to carry out a diagnosis of the transformers used in the industry. The electrical network of the industry has the following connections:
- A three-phase main transformer of 25 MVA, 66 kV/11 kV.
- Two cables come out of the main transformer.
- One cable from the main transformer (after the voltage is stepped down) goes to the three electrodes of the furnace through three single-phase transformers of 7 MVA each. Each electrode is a 3 MW load.
- The other cable from the main transformer goes to 10 different loads (motors, fans and pumps) through a three-phase auxiliary transformer of 2.5 MVA, 11 kV/433 V.

9. Quite often, because of the supply voltage, the voltage of the transformer is lower than its rated voltage. How can the voltage be regulated in a transformer? Explain. (2 marks)', 'Voltage is regulated by tap changing: taps on (usually) the high-voltage winding change the number of turns in use and therefore the turns ratio. Reducing the primary turns raises the secondary voltage when the supply is low. An off-circuit tap changer is moved only when the transformer is de-energised (seasonal adjustment); an on-load tap changer (OLTC) changes taps under load, through a diverter switch with transition resistors, controlled automatically by an automatic voltage regulating relay.', null, '[{"point": "Tap changing: changing turns ratio by taps (usually on the HV winding)", "marks": 1}, {"point": "Off-load tap changer (de-energised) vs on-load tap changer (OLTC) under load with automatic voltage relay", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case1', 9, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
A ferro-alloy industry located in Pasakha produces ferro-silicon alloys by melting raw materials at a very high temperature in an electric furnace. The mixture of raw materials is brought to this temperature with the help of heating elements (three electrodes) in the furnace. To improve the performance of the industry, your assignment is to carry out a diagnosis of the transformers used in the industry. The electrical network of the industry has the following connections:
- A three-phase main transformer of 25 MVA, 66 kV/11 kV.
- Two cables come out of the main transformer.
- One cable from the main transformer (after the voltage is stepped down) goes to the three electrodes of the furnace through three single-phase transformers of 7 MVA each. Each electrode is a 3 MW load.
- The other cable from the main transformer goes to 10 different loads (motors, fans and pumps) through a three-phase auxiliary transformer of 2.5 MVA, 11 kV/433 V.

10. When the plant is shut down at night, the power factor of the transformer is observed to be very low. Explain. (3 marks)', 'When the plant shuts down, the transformer stays energised but carries almost no load, so the primary draws only the no-load current. This current is mainly the magnetising current needed to set up the core flux, which lags the voltage by nearly 90°; only a small in-phase component supplies the core loss. The power factor is therefore very low (typically 0.1-0.2 lagging). Switching off unloaded transformers or adding capacitors improves it.', null, '[{"point": "At night the transformer is energised but almost unloaded - only no-load current flows", "marks": 1}, {"point": "No-load current is mostly magnetising (reactive) current lagging by nearly 90°; active part only supplies core loss", "marks": 1.5}, {"point": "So pf ≈ 0.1-0.2 lagging", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case1', 10, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
A ferro-alloy industry located in Pasakha produces ferro-silicon alloys by melting raw materials at a very high temperature in an electric furnace. The mixture of raw materials is brought to this temperature with the help of heating elements (three electrodes) in the furnace. To improve the performance of the industry, your assignment is to carry out a diagnosis of the transformers used in the industry. The electrical network of the industry has the following connections:
- A three-phase main transformer of 25 MVA, 66 kV/11 kV.
- Two cables come out of the main transformer.
- One cable from the main transformer (after the voltage is stepped down) goes to the three electrodes of the furnace through three single-phase transformers of 7 MVA each. Each electrode is a 3 MW load.
- The other cable from the main transformer goes to 10 different loads (motors, fans and pumps) through a three-phase auxiliary transformer of 2.5 MVA, 11 kV/433 V.

11. The three-phase auxiliary transformer is supplied by the 11 kV line from the main transformer. Calculate its secondary phase and line voltages for the following connections if the turns ratio per phase is 25.4: (i) Y-Y [2 marks]; (ii) Y-Δ [2 marks]; (iii) Δ-Y [2 marks]; (iv) Δ-Δ [2 marks]. (8 marks)', 'Turns ratio per phase = 25.4.
(i) Y-Y: primary phase voltage = 11,000/√3 = 6351 V; secondary phase = 6351/25.4 = 250 V; secondary line = √3 × 250 = 433 V.
(ii) Y-Δ: primary phase = 6351 V; secondary phase = 250 V = secondary line voltage (delta).
(iii) Δ-Y: primary phase = 11,000 V; secondary phase = 11,000/25.4 = 433 V; secondary line = √3 × 433 = 750 V.
(iv) Δ-Δ: primary phase = 11,000 V; secondary phase = secondary line = 433 V.', null, '[{"point": "(i) Y-Y: primary phase 6351 V; secondary phase 250 V, line 433 V", "marks": 2}, {"point": "(ii) Y-Δ: secondary phase = line = 250 V", "marks": 2}, {"point": "(iii) Δ-Y: primary phase 11 kV; secondary phase 433 V, line 750 V", "marks": 2}, {"point": "(iv) Δ-Δ: secondary phase = line = 433 V", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case1', 11, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q11' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
A ferro-alloy industry located in Pasakha produces ferro-silicon alloys by melting raw materials at a very high temperature in an electric furnace. The mixture of raw materials is brought to this temperature with the help of heating elements (three electrodes) in the furnace. To improve the performance of the industry, your assignment is to carry out a diagnosis of the transformers used in the industry. The electrical network of the industry has the following connections:
- A three-phase main transformer of 25 MVA, 66 kV/11 kV.
- Two cables come out of the main transformer.
- One cable from the main transformer (after the voltage is stepped down) goes to the three electrodes of the furnace through three single-phase transformers of 7 MVA each. Each electrode is a 3 MW load.
- The other cable from the main transformer goes to 10 different loads (motors, fans and pumps) through a three-phase auxiliary transformer of 2.5 MVA, 11 kV/433 V.

12. What will happen to the transformer if it is supplied with a DC supply of the same voltage? (2 marks)', 'With DC there is no alternating flux, so no back emf is induced to oppose the supply and no voltage appears on the secondary. The primary current is limited only by the small winding resistance (I = V/R), so a very large current flows, the core saturates and the winding overheats; the fuse or breaker operates or the winding and insulation burn out.', null, '[{"point": "DC gives no changing flux: no back emf/self-induced emf, no secondary voltage", "marks": 1}, {"point": "Current limited only by small winding resistance → very large current, overheating, insulation and winding burn-out (core saturation)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case1', 12, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q12' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
A ferro-alloy industry located in Pasakha produces ferro-silicon alloys by melting raw materials at a very high temperature in an electric furnace. The mixture of raw materials is brought to this temperature with the help of heating elements (three electrodes) in the furnace. To improve the performance of the industry, your assignment is to carry out a diagnosis of the transformers used in the industry. The electrical network of the industry has the following connections:
- A three-phase main transformer of 25 MVA, 66 kV/11 kV.
- Two cables come out of the main transformer.
- One cable from the main transformer (after the voltage is stepped down) goes to the three electrodes of the furnace through three single-phase transformers of 7 MVA each. Each electrode is a 3 MW load.
- The other cable from the main transformer goes to 10 different loads (motors, fans and pumps) through a three-phase auxiliary transformer of 2.5 MVA, 11 kV/433 V.

13. What are the advantages of using one three-phase transformer instead of three single-phase transformers? (3 marks)', 'A single three-phase unit uses a common core and tank, so it needs less iron, copper, oil and insulation: it is smaller, lighter and about 15-20% cheaper than three single-phase units of the same total rating. It has lower losses (higher efficiency), takes less floor space, has fewer bushings and external connections and is simpler to install and transport. The drawback is that a fault takes out the whole unit and a complete spare is costly, whereas with a single-phase bank one spare unit can replace a faulty phase.', null, '[{"point": "Less core/copper material, smaller, lighter and cheaper (≈ 15-20% less)", "marks": 1}, {"point": "Higher efficiency, less floor space, one tank/fewer bushings, simpler connections and installation", "marks": 1.5}, {"point": "(Note: the drawback is a larger spare and full outage on a fault)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case1', 13, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q13' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
The ministry you work for has a newly constructed meeting hall of 16 m × 10 m. It is to be illuminated with 30 W Light Emitting Diode (LED) lamps. A coefficient of utilisation (CU) of 0.68 and a maintenance factor (MF) of 0.75 are to be used. A minimum illumination of 260 lux is required at the working plane. Use a mounting height of 2 m. The manufacturer gives the lumen output of the LED as 100 lumens per watt. Assume a space to height ratio of 1.25.
You are also required to illuminate the 300 m long road outside the hall with 50 W street lamps of 900 candela. The road is 4 m wide.

1. Calculate the number of luminaires required for the meeting hall and draw the arrangement of the lamps. (5 marks)', 'Area = 16 × 10 = 160 m². Total lumens required = E × A/(CU × MF) = 260 × 160/(0.68 × 0.75) = 41,600/0.51 = 81,569 lm.
Lumens per lamp = 30 W × 100 lm/W = 3000 lm. Number of lamps = 81,569/3000 = 27.2, so 28 lamps.
Maximum spacing = space-height ratio × mounting height = 1.25 × 2 = 2.5 m. Arrangement: 7 rows along the 16 m length (16/7 = 2.29 m apart) × 4 lamps across the 10 m width (10/4 = 2.5 m apart), with the outer lamps about half a spacing (1.1-1.25 m) from the walls: 7 × 4 = 28 lamps in a regular grid.', null, '[{"point": "Lumens required = E × A/(CU × MF) = 260 × 160/(0.68 × 0.75) = 81,569 lm", "marks": 2}, {"point": "Each lamp 30 × 100 = 3000 lm → N = 27.2 → 28 lamps", "marks": 1.5}, {"point": "Maximum spacing = 1.25 × 2 = 2.5 m; arrangement 7 × 4 (spacing about 2.3 m × 2.5 m, half spacing at walls)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case2', 1, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
The ministry you work for has a newly constructed meeting hall of 16 m × 10 m. It is to be illuminated with 30 W Light Emitting Diode (LED) lamps. A coefficient of utilisation (CU) of 0.68 and a maintenance factor (MF) of 0.75 are to be used. A minimum illumination of 260 lux is required at the working plane. Use a mounting height of 2 m. The manufacturer gives the lumen output of the LED as 100 lumens per watt. Assume a space to height ratio of 1.25.
You are also required to illuminate the 300 m long road outside the hall with 50 W street lamps of 900 candela. The road is 4 m wide.

2. Estimate the size of the cable for the lighting circuit. (2 marks)', 'Lighting load = 28 × 30 = 840 W. Current at 230 V (taking pf ≈ 0.9 for LED drivers) = 840/(230 × 0.9) ≈ 4.1 A. A 1.5 mm² copper PVC-insulated cable (current rating about 14-16 A depending on installation) is adequate and keeps the voltage drop small; protect the circuit with a 6 A or 10 A MCB. (The load may be split into two circuits of 14 lamps for flexibility.)', null, '[{"point": "Load = 28 × 30 = 840 W; current ≈ 840/(230 × 0.9) ≈ 4 A", "marks": 1}, {"point": "1.5 mm² copper (PVC) cable is adequate for lighting circuits (rated about 14-16 A), protected by a 6-10 A MCB", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case2', 2, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
The ministry you work for has a newly constructed meeting hall of 16 m × 10 m. It is to be illuminated with 30 W Light Emitting Diode (LED) lamps. A coefficient of utilisation (CU) of 0.68 and a maintenance factor (MF) of 0.75 are to be used. A minimum illumination of 260 lux is required at the working plane. Use a mounting height of 2 m. The manufacturer gives the lumen output of the LED as 100 lumens per watt. Assume a space to height ratio of 1.25.
You are also required to illuminate the 300 m long road outside the hall with 50 W street lamps of 900 candela. The road is 4 m wide.

3. Estimate the length and size of the cable required. (5 marks)', 'Method: draw the cable route on the lamp grid, add the run from the distribution board and the drops to switches, then multiply by the number of conductors and add a wastage allowance.
Example estimate: 4 rows of 7 lamps, each row about 14 m between the first and last lamp (6 × 2.29 m) → 4 × 14 = 56 m; cross connections between rows ≈ 3 × 2.5 = 7.5 m; run from the distribution board to the hall ≈ 10 m; switch drops ≈ 10 m. Route length ≈ 85 m. With phase and neutral conductors: 2 × 85 = 170 m, plus about 10% for terminations and wastage ≈ 190 m of 1.5 mm² copper cable (plus about 95 m of earth conductor, or use 3-core 1.5 mm² cable ≈ 95 m).
Size: 1.5 mm² copper (about 0.0121 Ω/m). If the whole 4.1 A flowed to the far end of a 95 m route the drop would be 2 × 95 × 4.1 × 0.0121 ≈ 9.4 V; because the lamps are spread along the route, the real drop is about half (≈ 4.7 V, 2%), within the usual 3% limit. If the run to the board is long, use two circuits or 2.5 mm².', null, '[{"point": "Method: route along rows/columns of the grid plus drops and run to the distribution board", "marks": 2}, {"point": "Example: 4 rows × ~14 m + cross run ~10 m + run to DB ~10 m + switch drops ≈ 85 m route; phase + neutral (+ earth) → ≈ 170-255 m of conductor with ~10% allowance", "marks": 2}, {"point": "Size 1.5 mm² copper (voltage drop check: well under 3%)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case2', 3, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
The ministry you work for has a newly constructed meeting hall of 16 m × 10 m. It is to be illuminated with 30 W Light Emitting Diode (LED) lamps. A coefficient of utilisation (CU) of 0.68 and a maintenance factor (MF) of 0.75 are to be used. A minimum illumination of 260 lux is required at the working plane. Use a mounting height of 2 m. The manufacturer gives the lumen output of the LED as 100 lumens per watt. Assume a space to height ratio of 1.25.
You are also required to illuminate the 300 m long road outside the hall with 50 W street lamps of 900 candela. The road is 4 m wide.

4. What size of earth wire would you use? Why do we use an earth wire? (2 marks)', 'For a 1.5 mm² copper circuit, use a 1.5 mm² copper protective (earth) conductor - for phase conductors up to 16 mm² the earth conductor is normally the same size as the phase conductor. The earth wire connects exposed metal parts (fittings, boxes) to earth, giving a low-resistance path for fault current so that the MCB or RCD trips quickly; it keeps metal parts near earth potential and so prevents electric shock and fire.', null, '[{"point": "Size: same as phase conductor for small circuits, i.e. 1.5 mm² copper (PE = phase size up to 16 mm²)", "marks": 1}, {"point": "Purpose: low-resistance path for fault current so the MCB/RCD operates quickly; keeps metal parts at earth potential, prevents electric shock and fire", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case2', 4, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
The ministry you work for has a newly constructed meeting hall of 16 m × 10 m. It is to be illuminated with 30 W Light Emitting Diode (LED) lamps. A coefficient of utilisation (CU) of 0.68 and a maintenance factor (MF) of 0.75 are to be used. A minimum illumination of 260 lux is required at the working plane. Use a mounting height of 2 m. The manufacturer gives the lumen output of the LED as 100 lumens per watt. Assume a space to height ratio of 1.25.
You are also required to illuminate the 300 m long road outside the hall with 50 W street lamps of 900 candela. The road is 4 m wide.

5. There are two entrances at the two ends of the hall. Your boss wants switches at both ends of the hall. How would you design the circuit? Draw the circuit with one lamp and two switches to demonstrate the design. (3 marks)', 'Use two-way (staircase) switching with a two-way (SPDT) switch at each entrance. Circuit: phase → common terminal of switch 1; the two outgoing terminals (L1, L2) of switch 1 are joined to L1 and L2 of switch 2 by two strapper wires; common terminal of switch 2 → lamp → neutral; the lamp body is earthed. The lamp is on when both switches connect to the same strapper and off otherwise, so operating either switch changes the state of the lamp. (For more than two points, intermediate switches are added between the strappers.)', null, '[{"point": "Two-way (staircase) switching with two SPDT (two-way) switches", "marks": 1}, {"point": "Phase to common of switch 1; two strapping wires L1-L1, L2-L2 between switches; common of switch 2 to lamp; lamp to neutral", "marks": 1.5}, {"point": "Operation: either switch changes the state of the lamp", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case2', 5, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
The ministry you work for has a newly constructed meeting hall of 16 m × 10 m. It is to be illuminated with 30 W Light Emitting Diode (LED) lamps. A coefficient of utilisation (CU) of 0.68 and a maintenance factor (MF) of 0.75 are to be used. A minimum illumination of 260 lux is required at the working plane. Use a mounting height of 2 m. The manufacturer gives the lumen output of the LED as 100 lumens per watt. Assume a space to height ratio of 1.25.
You are also required to illuminate the 300 m long road outside the hall with 50 W street lamps of 900 candela. The road is 4 m wide.

6. Show the difference between a radial circuit and a ring circuit by drawing diagrams. Use 5 switches for the demonstration. (5 marks)', 'Radial circuit (described): from a protective device (MCB) in the distribution board, phase and neutral run to switch/outlet 1, then on to 2, 3, 4 and end at 5. Each point is fed by one path only; the last point is the end of the circuit.
Ring circuit: from the MCB the cable runs through points 1, 2, 3, 4 and 5 and returns to the same MCB/neutral terminals, forming a closed loop; each point is fed from two directions.
Differences: a ring shares current between two paths, so a smaller cable can carry the same load and supply continues if one leg is broken; a radial circuit is simpler and cheaper, easier to test and fault-find, but a break interrupts all points beyond it.', null, '[{"point": "Radial: from the DB the cable runs from point 1 to point 5 and ends; one path", "marks": 2}, {"point": "Ring: cable runs from the DB through points 1-5 and returns to the same DB terminal, forming a loop; two paths to each point", "marks": 2}, {"point": "Comparison: ring allows smaller cable for the same load and supply continuity if one leg breaks; radial simpler, cheaper, easier fault finding", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case2', 6, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
The ministry you work for has a newly constructed meeting hall of 16 m × 10 m. It is to be illuminated with 30 W Light Emitting Diode (LED) lamps. A coefficient of utilisation (CU) of 0.68 and a maintenance factor (MF) of 0.75 are to be used. A minimum illumination of 260 lux is required at the working plane. Use a mounting height of 2 m. The manufacturer gives the lumen output of the LED as 100 lumens per watt. Assume a space to height ratio of 1.25.
You are also required to illuminate the 300 m long road outside the hall with 50 W street lamps of 900 candela. The road is 4 m wide.

7. Name 5 tools you require to install lights and carry out wiring. (5 marks)', '1. Screwdrivers (flat and Phillips, insulated). 2. Combination pliers and side cutters. 3. Wire stripper. 4. Line tester and digital multimeter (and an insulation resistance tester/megger to test the installation). 5. Electric drill with bits, plus hammer, measuring tape, spirit level, ladder, conduit bender and fish tape.', null, '[{"point": "Any five correct tools, 1 mark each (e.g. screwdrivers, combination pliers, wire stripper/cutter, line tester/multimeter, insulation tester (megger), drilling machine, hammer, measuring tape, ladder, conduit bender, fish tape)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case2', 7, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
The ministry you work for has a newly constructed meeting hall of 16 m × 10 m. It is to be illuminated with 30 W Light Emitting Diode (LED) lamps. A coefficient of utilisation (CU) of 0.68 and a maintenance factor (MF) of 0.75 are to be used. A minimum illumination of 260 lux is required at the working plane. Use a mounting height of 2 m. The manufacturer gives the lumen output of the LED as 100 lumens per watt. Assume a space to height ratio of 1.25.
You are also required to illuminate the 300 m long road outside the hall with 50 W street lamps of 900 candela. The road is 4 m wide.

8. Recommend an earthing system for the meeting hall. Draw and explain. (5 marks)', 'Recommendation: pipe earthing (or plate earthing) connected to the main earthing terminal of the hall''s distribution board.
Pipe earth (described drawing): a galvanised iron pipe about 40 mm in diameter and 2.5-3 m long, with holes along its lower part, driven vertically into a pit; the space around it filled with alternate layers of charcoal and salt to keep the soil moist and conductive; a funnel at the top for watering; a brick/concrete inspection chamber with a cover; a GI or copper earth lead (e.g. 8 SWG GI or 4-6 mm² copper) clamped to the pipe and run in a protective pipe to the main earthing terminal. Plate earthing uses a 600 × 600 mm copper or GI plate buried about 1.5-3 m deep in the same charcoal and salt bed.
Two separate electrodes are often provided. The earth resistance is measured with an earth tester and kept low (typically within a few ohms, as local rules require); all metal fittings and the earth conductors of every circuit are bonded to the main earthing terminal, with an RCD for extra protection.', null, '[{"point": "Choice: pipe or plate earth electrode (e.g. GI pipe 40 mm × 2.5-3 m, or copper/GI plate 600 × 600 mm) in a pit with charcoal and salt, or chemical earth", "marks": 2}, {"point": "Drawing/description: electrode, earth lead to main earthing terminal at DB, inspection chamber, watering funnel", "marks": 2}, {"point": "Target earth resistance low (typically ≤ 1-5 Ω) and tested; all metal parts bonded", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case2', 8, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
The ministry you work for has a newly constructed meeting hall of 16 m × 10 m. It is to be illuminated with 30 W Light Emitting Diode (LED) lamps. A coefficient of utilisation (CU) of 0.68 and a maintenance factor (MF) of 0.75 are to be used. A minimum illumination of 260 lux is required at the working plane. Use a mounting height of 2 m. The manufacturer gives the lumen output of the LED as 100 lumens per watt. Assume a space to height ratio of 1.25.
You are also required to illuminate the 300 m long road outside the hall with 50 W street lamps of 900 candela. The road is 4 m wide.

9. Compare the following lamps: incandescent lamp, light emitting diode (LED) and compact fluorescent lamp (CFL). (4 marks)', 'Incandescent: light from a heated tungsten filament; efficacy about 10-15 lm/W (most energy becomes heat); life about 1000 h; cheapest to buy, instant light, good colour rendering; highest running cost.
CFL: a folded fluorescent tube with electronic ballast; about 50-70 lm/W; life about 8000-10,000 h; contains a little mercury (careful disposal), needs a short warm-up, life shortened by frequent switching.
LED: semiconductor light source; about 80-150 lm/W; life about 25,000-50,000 h; instant on, robust, no mercury, low heat, dimmable versions; highest purchase price but lowest running cost.
For the same light, an LED uses about one-sixth of the power of an incandescent lamp and about half that of a CFL.', null, '[{"point": "Efficacy: incandescent ~10-15 lm/W; CFL ~50-70 lm/W; LED ~80-150 lm/W", "marks": 1.5}, {"point": "Life: incandescent ~1000 h; CFL ~8000-10,000 h; LED ~25,000-50,000 h", "marks": 1.5}, {"point": "Other: cost, heat, CFL contains mercury and warm-up; LED instant, robust, dimmable, no mercury", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case2', 9, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
The ministry you work for has a newly constructed meeting hall of 16 m × 10 m. It is to be illuminated with 30 W Light Emitting Diode (LED) lamps. A coefficient of utilisation (CU) of 0.68 and a maintenance factor (MF) of 0.75 are to be used. A minimum illumination of 260 lux is required at the working plane. Use a mounting height of 2 m. The manufacturer gives the lumen output of the LED as 100 lumens per watt. Assume a space to height ratio of 1.25.
You are also required to illuminate the 300 m long road outside the hall with 50 W street lamps of 900 candela. The road is 4 m wide.

10. Calculate the illumination directly under a street lamp (take the mounting height as 6 m - not given in the paper). (2 marks)', 'Directly below the lamp, E = I/h² = 900/6² = 900/36 = 25 lux (the light from the neighbouring lamps adds only about 0.2 lux).', null, '[{"point": "E = I/h² = 900/6²", "marks": 1}, {"point": "= 25 lux (contribution of the next lamp negligible)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case2', 10, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
The ministry you work for has a newly constructed meeting hall of 16 m × 10 m. It is to be illuminated with 30 W Light Emitting Diode (LED) lamps. A coefficient of utilisation (CU) of 0.68 and a maintenance factor (MF) of 0.75 are to be used. A minimum illumination of 260 lux is required at the working plane. Use a mounting height of 2 m. The manufacturer gives the lumen output of the LED as 100 lumens per watt. Assume a space to height ratio of 1.25.
You are also required to illuminate the 300 m long road outside the hall with 50 W street lamps of 900 candela. The road is 4 m wide.

11. Estimate the span between two poles and calculate the number of poles required if the minimum illumination must be 0.6 lux. The span should be between 20 m and 30 m. (5 marks)', 'The lowest illumination on the road is midway between two poles, lit by two lamps. With mounting height h = 6 m and span s, distance to each lamp d = √(h² + (s/2)²), and E = 2 × I cos θ/d² = 2 × I × h/d³.
Try the largest allowed span, s = 30 m: d = √(36 + 225) = 16.16 m; E = 2 × 900 × 6/16.16³ = 10,800/4216 = 2.56 lux, which is more than the 0.6 lux required. So the span can be the maximum, 30 m.
Number of poles = 300/30 + 1 = 11 poles (10 spans).', null, '[{"point": "Minimum illumination is midway between poles: E = 2 × I cos θ/d², with d² = h² + (s/2)²", "marks": 2}, {"point": "With s = 30 m: d = √(36 + 225) = 16.2 m; E = 2 × 900 × 6/16.2³ ≈ 2.6 lux ≥ 0.6 lux - OK", "marks": 2}, {"point": "Choose 30 m (largest allowed span, fewest poles): 300/30 + 1 = 11 poles", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case2', 11, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q11' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
The ministry you work for has a newly constructed meeting hall of 16 m × 10 m. It is to be illuminated with 30 W Light Emitting Diode (LED) lamps. A coefficient of utilisation (CU) of 0.68 and a maintenance factor (MF) of 0.75 are to be used. A minimum illumination of 260 lux is required at the working plane. Use a mounting height of 2 m. The manufacturer gives the lumen output of the LED as 100 lumens per watt. Assume a space to height ratio of 1.25.
You are also required to illuminate the 300 m long road outside the hall with 50 W street lamps of 900 candela. The road is 4 m wide.

12. Draw the street light scheme. (2 marks)', 'Scheme (described): a plan of the 300 m road (4 m wide) with 11 poles on one side at 30 m spacing, each with a 50 W LED lantern on a short bracket overhanging the road at 6 m height. A single-phase supply from a feeder pillar/street-light distribution board (MCB, contactor with timer or photocell) runs along the poles by underground cable or aerial bunched cable; each lamp is tapped off through a fuse/MCB and every pole is earthed.', null, '[{"point": "Plan of 300 m road with 11 poles at 30 m spacing on one side, lamps overhanging the road", "marks": 1}, {"point": "Supply from a feeder pillar/DB with timer or photocell, cable/overhead conductor along poles, each lamp fused and earthed", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case2', 12, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q12' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
The ministry you work for has a newly constructed meeting hall of 16 m × 10 m. It is to be illuminated with 30 W Light Emitting Diode (LED) lamps. A coefficient of utilisation (CU) of 0.68 and a maintenance factor (MF) of 0.75 are to be used. A minimum illumination of 260 lux is required at the working plane. Use a mounting height of 2 m. The manufacturer gives the lumen output of the LED as 100 lumens per watt. Assume a space to height ratio of 1.25.
You are also required to illuminate the 300 m long road outside the hall with 50 W street lamps of 900 candela. The road is 4 m wide.

13. Estimate the total energy consumption in a month if the street lamps are switched on for 10 hours every day. (2 marks)', 'Load = 11 × 50 W = 550 W. Energy = 0.55 kW × 10 h × 30 days = 165 kWh per month.', null, '[{"point": "Load = 11 × 50 W = 550 W", "marks": 1}, {"point": "Energy = 0.55 kW × 10 h × 30 days = 165 kWh per month", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case2', 13, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q13' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
The ministry you work for has a newly constructed meeting hall of 16 m × 10 m. It is to be illuminated with 30 W Light Emitting Diode (LED) lamps. A coefficient of utilisation (CU) of 0.68 and a maintenance factor (MF) of 0.75 are to be used. A minimum illumination of 260 lux is required at the working plane. Use a mounting height of 2 m. The manufacturer gives the lumen output of the LED as 100 lumens per watt. Assume a space to height ratio of 1.25.
You are also required to illuminate the 300 m long road outside the hall with 50 W street lamps of 900 candela. The road is 4 m wide.

14. If equivalent 150 W high-pressure sodium vapour lamps were used instead of the LEDs, how much additional energy would be consumed? What would be the cost of this energy if the tariff is Nu 3 per kWh? (3 marks)', 'With 150 W HPSV lamps: 11 × 0.15 kW × 10 h × 30 days = 495 kWh per month. Additional energy = 495 − 165 = 330 kWh per month. Cost of this extra energy = 330 × 3 = Nu 990 per month (total HPSV energy cost Nu 1485 compared with Nu 495 for LED).', null, '[{"point": "HPSV: 11 × 150 W × 10 h × 30 = 495 kWh/month", "marks": 1}, {"point": "Additional energy = 495 − 165 = 330 kWh/month", "marks": 1}, {"point": "Extra cost = 330 × 3 = Nu 990/month (HPSV total Nu 1485 vs LED Nu 495)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Electrical Engineering", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2015-case2', 14, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q14' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q14';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q14';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The overload relay most commonly used with small and medium motor starters works on the', null, 'Motor starters normally use bimetallic thermal overload relays that copy the heating of the motor winding.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'differential principle', false, 1), ('B', 'distance (impedance) principle', false, 2), ('C', 'Buchholz (gas) principle', false, 3), ('D', 'bimetallic (thermal) principle', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A DC series motor that can run satisfactorily on both DC and single-phase AC supplies is called', null, 'A laminated series motor (universal motor) runs on DC and AC because field and armature currents reverse together.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a stepper motor', false, 1), ('B', 'an induction motor', false, 2), ('C', 'a universal motor', true, 3), ('D', 'a synchronous motor', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A consumer uses 120 kWh in a month. The tariff is Nu 1.28/kWh for the first 100 kWh and Nu 2.45/kWh above that. The energy bill is', null, '100 × 1.28 + 20 × 2.45 = 128 + 49 = Nu 177.00.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nu 128.00', false, 1), ('B', 'Nu 294.00', false, 2), ('C', 'Nu 153.60', false, 3), ('D', 'Nu 177.00', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
commit;

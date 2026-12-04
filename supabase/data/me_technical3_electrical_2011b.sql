-- ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B): ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'electrical-engineering', 'Electrical Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'electrical-engineering-2025') is null then raise exception 'unknown specialisation electrical-engineering-2025'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A balanced three-phase, 400 V (line), 50 Hz supply feeds a balanced star-connected load with an impedance of (8 + j6) Ω in each phase. Determine:

a) the phase voltage (1 mark)', 'a) In a star connection the phase voltage is VL/√3 = 400/1.732 = 230.9 V.', null, '[{"point": "Vph = VL/√3 = 400/√3 ≈ 231 V", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-s1', 1, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A balanced three-phase, 400 V (line), 50 Hz supply feeds a balanced star-connected load with an impedance of (8 + j6) Ω in each phase. Determine:

b) the line current (1 mark)', 'b) Impedance per phase |Z| = √(8² + 6²) = 10 Ω (angle 36.87°). In star, line current = phase current = 230.9/10 = 23.09 A.', null, '[{"point": "|Z| = √(8² + 6²) = 10 Ω; IL = Iph = 231/10 ≈ 23.1 A", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-s1', 2, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A balanced three-phase, 400 V (line), 50 Hz supply feeds a balanced star-connected load with an impedance of (8 + j6) Ω in each phase. Determine:

c) the power factor of the load (1 mark)', 'c) Power factor = cos φ = R/|Z| = 8/10 = 0.8 lagging (the reactance is inductive, +j6).', null, '[{"point": "pf = R/|Z| = 8/10 = 0.8 lagging (inductive load)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-s1', 3, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A balanced three-phase, 400 V (line), 50 Hz supply feeds a balanced star-connected load with an impedance of (8 + j6) Ω in each phase. Determine:

d) the total active power taken by the load (1 mark)', 'd) Active power P = 3 Iph² R = 3 × 23.09² × 8 = 12,800 W = 12.8 kW. Check: √3 × 400 × 23.09 × 0.8 = 12.8 kW.', null, '[{"point": "P = 3 Iph² R = 3 × 23.1² × 8 ≈ 12.8 kW (or √3 VL IL cos φ)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-s1', 4, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S1d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A balanced three-phase, 400 V (line), 50 Hz supply feeds a balanced star-connected load with an impedance of (8 + j6) Ω in each phase. Determine:

e) the total reactive power and apparent power (1 mark)', 'e) Reactive power Q = 3 Iph² X = 3 × 23.09² × 6 = 9.6 kvar (lagging). Apparent power S = √3 × 400 × 23.09 = 16.0 kVA (= √(12.8² + 9.6²)).', null, '[{"point": "Q = 3 Iph² X ≈ 9.6 kvar; S = √3 VL IL = 16 kVA", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-s1', 5, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S1e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 6-pole, 50 Hz, three-phase induction motor runs at 960 rpm on full load. The power transferred from the stator to the rotor (air-gap power) is 20 kW. Calculate:

a) the synchronous speed (1 mark)', 'a) Synchronous speed Ns = 120f/P = 120 × 50/6 = 1000 rpm.', null, '[{"point": "Ns = 120f/P = 120 × 50/6 = 1000 rpm", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-s2', 1, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 6-pole, 50 Hz, three-phase induction motor runs at 960 rpm on full load. The power transferred from the stator to the rotor (air-gap power) is 20 kW. Calculate:

b) the slip (1 mark)', 'b) Slip s = (Ns − N)/Ns = (1000 − 960)/1000 = 0.04, i.e. 4%.', null, '[{"point": "s = (Ns − N)/Ns = (1000 − 960)/1000 = 0.04 (4%)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-s2', 2, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 6-pole, 50 Hz, three-phase induction motor runs at 960 rpm on full load. The power transferred from the stator to the rotor (air-gap power) is 20 kW. Calculate:

c) the frequency of the rotor currents (1 mark)', 'c) Rotor current frequency f2 = s × f = 0.04 × 50 = 2 Hz.', null, '[{"point": "f2 = s f = 0.04 × 50 = 2 Hz", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-s2', 3, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 6-pole, 50 Hz, three-phase induction motor runs at 960 rpm on full load. The power transferred from the stator to the rotor (air-gap power) is 20 kW. Calculate:

d) the rotor copper loss (1 mark)', 'd) The air-gap power divides in the ratio Pg : rotor copper loss : Pm = 1 : s : (1 − s). Rotor copper loss = s Pg = 0.04 × 20 kW = 0.8 kW (800 W).', null, '[{"point": "Rotor copper loss = s × Pg = 0.04 × 20 = 0.8 kW", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-s2', 4, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S2d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 6-pole, 50 Hz, three-phase induction motor runs at 960 rpm on full load. The power transferred from the stator to the rotor (air-gap power) is 20 kW. Calculate:

e) the gross mechanical power developed (1 mark)', 'e) Gross mechanical power developed Pm = Pg − rotor copper loss = (1 − s)Pg = 20 − 0.8 = 19.2 kW. (The shaft output is less than this by the friction and windage losses.)', null, '[{"point": "Pm = (1 − s) Pg = 0.96 × 20 = 19.2 kW", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-s2', 5, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S2e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A series circuit has a resistance of 10 Ω, an inductance of 0.1 H and a capacitance of 10 μF, and is connected to a 100 V variable-frequency supply. Calculate:

a) the resonant frequency (1 mark)', 'a) Resonance occurs when XL = XC: f0 = 1/(2π√(LC)) = 1/(2π√(0.1 × 10 × 10⁻⁶)) = 1/(2π × 10⁻³) ≈ 159.2 Hz.', null, '[{"point": "f0 = 1/(2π√(LC)) = 1/(2π√(0.1 × 10 × 10⁻⁶)) ≈ 159 Hz", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-s3', 1, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A series circuit has a resistance of 10 Ω, an inductance of 0.1 H and a capacitance of 10 μF, and is connected to a 100 V variable-frequency supply. Calculate:

b) the current at resonance (1 mark)', 'b) At resonance the reactances cancel, so the impedance is R alone: I0 = V/R = 100/10 = 10 A (maximum current, unity power factor).', null, '[{"point": "At resonance Z = R: I0 = 100/10 = 10 A", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-s3', 2, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A series circuit has a resistance of 10 Ω, an inductance of 0.1 H and a capacitance of 10 μF, and is connected to a 100 V variable-frequency supply. Calculate:

c) the quality factor Q of the circuit (1 mark)', 'c) Quality factor Q = ω0L/R = (1/R)√(L/C) = (1/10) × √(0.1/(10 × 10⁻⁶)) = (1/10) × 100 = 10. (Check: ω0L = 1000 × 0.1 = 100 Ω; 100/10 = 10.)', null, '[{"point": "Q = (1/R)√(L/C) = (1/10) × √(0.1/10⁻⁵) = 10", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-s3', 3, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A series circuit has a resistance of 10 Ω, an inductance of 0.1 H and a capacitance of 10 μF, and is connected to a 100 V variable-frequency supply. Calculate:

d) the bandwidth (1 mark)', 'd) Bandwidth = f0/Q = 159.2/10 ≈ 15.9 Hz (equally R/(2πL) = 10/(2π × 0.1) = 15.9 Hz); the half-power frequencies are about 151 Hz and 167 Hz.', null, '[{"point": "Bandwidth = f0/Q ≈ 15.9 Hz (or R/(2πL))", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-s3', 4, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S3d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A series circuit has a resistance of 10 Ω, an inductance of 0.1 H and a capacitance of 10 μF, and is connected to a 100 V variable-frequency supply. Calculate:

e) the voltage across the capacitor at resonance (1 mark)', 'e) VC = I0 XC = 10 × 100 = 1000 V = Q × V: the capacitor (and the inductor) voltage at resonance is ten times the supply voltage, so the components must be rated for it.', null, '[{"point": "VC = Q × V = 10 × 100 = 1000 V (voltage magnification)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-s3', 5, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S3e', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A logic function of four variables is given by F(A, B, C, D) = Σm(0, 2, 5, 7, 8, 10, 13, 15).

a) Simplify F using a Karnaugh map, showing the groups. (3 marks)', 'a) Minterms 0 (0000), 2 (0010), 8 (1000) and 10 (1010) all have B = 0 and D = 0; on the Karnaugh map they are the four corner cells, which are adjacent (the map wraps round), so they form a quad: B''D''.
Minterms 5 (0101), 7 (0111), 13 (1101) and 15 (1111) all have B = 1 and D = 1; they form the 2 × 2 block in the centre of the map: BD.
In both quads A and C take every value, so they drop out. F = B''D'' + BD, which is the XNOR (equivalence) of B and D.', null, '[{"point": "Correct 4-variable K-map with 1s in cells 0, 2, 8, 10 (the four corners) and 5, 7, 13, 15 (the centre block)", "marks": 1}, {"point": "Groups: the four corners give B''D''; the centre quad gives BD", "marks": 1}, {"point": "F = B''D'' + BD (= B XNOR D; A and C drop out)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-s4', 1, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A logic function of four variables is given by F(A, B, C, D) = Σm(0, 2, 5, 7, 8, 10, 13, 15).

b) Implement the simplified function using 2-input NAND gates only. (2 marks)', 'b) Using De Morgan''s theorem, a sum of products is a NAND of NANDs: F = B''D'' + BD = [(B''D'')'' · (BD)'']''.
Circuit: gate 1 - NAND with both inputs B gives B''; gate 2 - NAND with both inputs D gives D''; gate 3 - NAND(B'', D'') gives (B''D'')''; gate 4 - NAND(B, D) gives (BD)''; gate 5 - NAND of the outputs of gates 3 and 4 gives F. Five 2-input NAND gates in all.', null, '[{"point": "NAND-NAND form: F = ((B''D'')'' · (BD)'')''; B'' and D'' from NAND gates with joined inputs", "marks": 1}, {"point": "Correct circuit: 2 inverting NANDs, 2 NANDs for the product terms, 1 output NAND (5 gates), labelled", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-s4', 2, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
You are working as an electrical engineer in the distribution division of a power utility. A growing town is supplied by an 11 kV overhead feeder, 8 km long, from a 66/11 kV substation. Each conductor of the feeder has a resistance of 0.5 Ω/km and a reactance of 0.35 Ω/km. At the far end of the feeder the town''s load is 2 MW at 0.85 power factor lagging, supplied through 11/0.415 kV distribution transformers. Customers have complained about low voltage in the evenings and about frequent short power interruptions. Answer the following questions.

1. One of the town''s distribution transformers is rated 250 kVA, 11/0.415 kV, with an iron loss of 0.6 kW and a full-load copper loss of 3.2 kW. In a day it supplies 200 kW at 0.8 power factor for 6 hours, 100 kW at 0.8 power factor for 10 hours and no load for the remaining 8 hours. Calculate: (i) the energy output in a day [2 marks]; (ii) the iron loss energy in a day [2 marks]; (iii) the copper loss energy in a day [3 marks]; (iv) the all-day efficiency [2 marks]. (v) Why are distribution transformers designed to have maximum efficiency at less than full load? [1 mark] (10 marks)', '(i) Energy output in a day = 200 kW × 6 h + 100 kW × 10 h + 0 × 8 h = 1200 + 1000 = 2200 kWh.
(ii) The iron (core) loss is constant whenever the transformer is energised, i.e. for all 24 hours: 0.6 × 24 = 14.4 kWh.
(iii) Copper loss varies as the square of the load (kVA). 200 kW at 0.8 pf = 250 kVA = full load, so the copper loss is 3.2 kW for 6 h = 19.2 kWh. 100 kW at 0.8 pf = 125 kVA = half load, so the copper loss is 3.2 × (0.5)² = 0.8 kW for 10 h = 8.0 kWh. No load: zero. Total copper loss energy = 27.2 kWh.
(iv) All-day (energy) efficiency = output kWh/(output kWh + loss kWh) = 2200/(2200 + 14.4 + 27.2) = 2200/2241.6 = 0.981, i.e. about 98.1%.
(v) A distribution transformer is energised 24 hours a day, but its load is light for much of the day. The iron loss is present all the time while the copper loss is large only at peak load, so it is designed with a low iron loss, giving maximum efficiency at a fraction of full load (here at √(0.6/3.2) × 250 ≈ 108 kVA, close to the average load) and the lowest energy loss over the day.', null, '[{"point": "(i) Output = 200 × 6 + 100 × 10 = 2200 kWh", "marks": 2}, {"point": "(ii) Iron loss acts all 24 h: 0.6 × 24 = 14.4 kWh", "marks": 2}, {"point": "(iii) 200 kW at 0.8 pf = 250 kVA (full load): 3.2 × 6 = 19.2 kWh; 125 kVA (half load): 3.2 × 0.5² × 10 = 8.0 kWh; total 27.2 kWh", "marks": 3}, {"point": "(iv) All-day efficiency = 2200/(2200 + 14.4 + 27.2) = 2200/2241.6 ≈ 98.1%", "marks": 2}, {"point": "(v) They are energised all day but lightly loaded most of the time, so low iron loss (maximum efficiency near the average load) gives the lowest daily energy loss", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-case1', 1, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
You are working as an electrical engineer in the distribution division of a power utility. A growing town is supplied by an 11 kV overhead feeder, 8 km long, from a 66/11 kV substation. Each conductor of the feeder has a resistance of 0.5 Ω/km and a reactance of 0.35 Ω/km. At the far end of the feeder the town''s load is 2 MW at 0.85 power factor lagging, supplied through 11/0.415 kV distribution transformers. Customers have complained about low voltage in the evenings and about frequent short power interruptions. Answer the following questions.

2. Taking the receiving-end voltage as 11 kV and treating the feeder as a short line, calculate: (i) the line current [2 marks]; (ii) the approximate voltage drop and the percentage voltage drop [4 marks]; (iii) the power loss in the feeder [2 marks]. (iv) If the permitted voltage drop on the feeder is 5%, comment on the result and suggest two remedies [2 marks]. (10 marks)', '(i) Line current I = P/(√3 × VL × cos φ) = 2,000,000/(1.732 × 11,000 × 0.85) = 123.5 A.
(ii) Per-phase feeder impedance: R = 0.5 × 8 = 4 Ω, X = 0.35 × 8 = 2.8 Ω. cos φ = 0.85, sin φ = 0.527.
Approximate voltage drop per phase = I(R cos φ + X sin φ) = 123.5 × (4 × 0.85 + 2.8 × 0.527) = 123.5 × (3.40 + 1.48) = 123.5 × 4.88 ≈ 602 V.
Receiving-end phase voltage = 11,000/√3 = 6351 V, so the percentage drop = 602/6351 × 100 ≈ 9.5% (about 1.04 kV in line terms); the sending end must be at about 12.0 kV line.
(iii) Power loss = 3I²R = 3 × 123.5² × 4 = 183,000 W ≈ 183 kW, about 9% of the 2 MW delivered.
(iv) A 9.5% drop is almost twice the permitted 5%, which explains the customers'' low-voltage complaints at the evening peak, and the losses are also high. Remedies (any two): replace the conductor with a larger one (lower R); raise the feeder voltage to 33 kV with a 33/11 kV or 33/0.415 kV arrangement (current and drop fall about three times); install shunt capacitors near the load to cut the reactive current; use an automatic voltage regulator/booster or on-load tap changer; split the load onto a second feeder or build a substation nearer the town.', null, '[{"point": "(i) I = P/(√3 VL cos φ) = 2,000,000/(√3 × 11,000 × 0.85) ≈ 123.5 A", "marks": 2}, {"point": "(ii) R = 0.5 × 8 = 4 Ω, X = 0.35 × 8 = 2.8 Ω per phase; drop ≈ I(R cos φ + X sin φ) = 123.5(4 × 0.85 + 2.8 × 0.527) ≈ 602 V per phase", "marks": 2}, {"point": "(ii) Phase voltage 11,000/√3 = 6351 V; drop ≈ 602/6351 ≈ 9.5% (≈ 1043 V line)", "marks": 2}, {"point": "(iii) Loss = 3I²R = 3 × 123.5² × 4 ≈ 183 kW (about 9% of the load)", "marks": 2}, {"point": "(iv) 9.5% is far above 5%: the low evening voltage is explained; remedies such as a larger conductor, raising the feeder to 33 kV, shunt capacitors, an automatic voltage regulator/booster, splitting the feeder or a new substation nearer the town", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-case1', 2, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
You are working as an electrical engineer in the distribution division of a power utility. A growing town is supplied by an 11 kV overhead feeder, 8 km long, from a 66/11 kV substation. Each conductor of the feeder has a resistance of 0.5 Ω/km and a reactance of 0.35 Ω/km. At the far end of the feeder the town''s load is 2 MW at 0.85 power factor lagging, supplied through 11/0.415 kV distribution transformers. Customers have complained about low voltage in the evenings and about frequent short power interruptions. Answer the following questions.

3. A shunt capacitor bank is to be installed at the far end of the feeder to raise the power factor of the 2 MW load from 0.85 to 0.95 lagging. (i) Calculate the kvar rating of the capacitor bank [3 marks]. (ii) Calculate the new line current, the new percentage voltage drop and the new feeder loss [3 marks]. (6 marks)', '(i) tan φ1 = tan(cos⁻¹ 0.85) = 0.620; tan φ2 = tan(cos⁻¹ 0.95) = 0.329.
Capacitor rating Qc = P(tan φ1 − tan φ2) = 2000 × (0.620 − 0.329) ≈ 582 kvar. A standard three-phase bank of about 600 kvar (for example in steps, so that it can be reduced at light load and avoid overvoltage) would be chosen.
(ii) New line current I = 2,000,000/(√3 × 11,000 × 0.95) = 110.5 A (down from 123.5 A).
New drop per phase = 110.5 × (4 × 0.95 + 2.8 × 0.312) = 110.5 × (3.80 + 0.87) ≈ 516 V, i.e. 516/6351 ≈ 8.1% (down from 9.5%).
New loss = 3 × 110.5² × 4 ≈ 147 kW (down from 183 kW, a saving of about 36 kW).
The capacitor improves the voltage and cuts the losses, but the drop is still above 5% because most of it is caused by the conductor resistance; a larger conductor or higher voltage is also needed.', null, '[{"point": "(i) Qc = P(tan φ1 − tan φ2) = 2000(0.620 − 0.329) ≈ 582 kvar; choose a standard bank of about 600 kvar", "marks": 3}, {"point": "(ii) New I = 2,000,000/(√3 × 11,000 × 0.95) ≈ 110.5 A; drop ≈ 110.5(4 × 0.95 + 2.8 × 0.312) ≈ 516 V ≈ 8.1%; loss = 3 × 110.5² × 4 ≈ 147 kW (saving ≈ 36 kW) - better, but still above 5%, so the capacitor alone is not enough", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-case1', 3, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
You are working as an electrical engineer in the distribution division of a power utility. A growing town is supplied by an 11 kV overhead feeder, 8 km long, from a 66/11 kV substation. Each conductor of the feeder has a resistance of 0.5 Ω/km and a reactance of 0.35 Ω/km. At the far end of the feeder the town''s load is 2 MW at 0.85 power factor lagging, supplied through 11/0.415 kV distribution transformers. Customers have complained about low voltage in the evenings and about frequent short power interruptions. Answer the following questions.

4. The feeder serves 2,000 customers. Last year the sustained interruptions were: (1) 2,000 customers for 2 hours; (2) 500 customers for 4 hours; (3) 800 customers for 1.5 hours; (4) 2,000 customers for 0.5 hour; (5) 300 customers for 6 hours. (i) Define SAIFI and SAIDI [2 marks]. Calculate: (ii) SAIFI [2 marks]; (iii) SAIDI [2 marks]; (iv) CAIDI [1 mark]. (v) Suggest one way to improve these indices [1 mark]. (8 marks)', '(i) SAIFI (System Average Interruption Frequency Index) = total number of customer interruptions in the year/total number of customers served - how often the average customer loses supply. SAIDI (System Average Interruption Duration Index) = sum of customer interruption durations/total number of customers served - how long the average customer is without supply in the year (IEEE 1366 definitions, counting sustained interruptions only).
(ii) Customer interruptions ΣNi = 2000 + 500 + 800 + 2000 + 300 = 5600. SAIFI = 5600/2000 = 2.8 interruptions per customer per year.
(iii) Customer-hours ΣNi ri = 2000 × 2 + 500 × 4 + 800 × 1.5 + 2000 × 0.5 + 300 × 6 = 4000 + 2000 + 1200 + 1000 + 1800 = 10,000 customer-hours. SAIDI = 10,000/2000 = 5.0 hours per customer per year.
(iv) CAIDI (Customer Average Interruption Duration Index) = SAIDI/SAIFI = 5.0/2.8 ≈ 1.79 hours, about 107 minutes - the average time to restore supply. (Service availability = 1 − 5/8760 ≈ 99.94%.)
(v) Ways to improve: install auto-reclosers and sectionalisers so that transient faults do not cause sustained outages and only the faulty section is cut off; regular line patrols and right-of-way clearing (tree trimming); fault passage indicators to find faults faster; a ring or back-feed connection from another feeder; covered conductors and lightning arresters in exposed areas.', null, '[{"point": "(i) SAIFI = total customer interruptions/total customers served; SAIDI = total customer interruption duration/total customers served", "marks": 2}, {"point": "(ii) ΣNi = 2000 + 500 + 800 + 2000 + 300 = 5600; SAIFI = 5600/2000 = 2.8 interruptions per customer per year", "marks": 2}, {"point": "(iii) ΣNi ri = 4000 + 2000 + 1200 + 1000 + 1800 = 10,000 customer-hours; SAIDI = 10,000/2000 = 5 hours per customer per year", "marks": 2}, {"point": "(iv) CAIDI = SAIDI/SAIFI = 5/2.8 ≈ 1.79 h (about 107 minutes) per interruption", "marks": 1}, {"point": "(v) e.g. auto-reclosers/sectionalisers, line patrolling and tree trimming, fault passage indicators, ring/alternative supply, insulated or covered conductors, surge arresters", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-case1', 4, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
You are working as an electrical engineer in the distribution division of a power utility. A growing town is supplied by an 11 kV overhead feeder, 8 km long, from a 66/11 kV substation. Each conductor of the feeder has a resistance of 0.5 Ω/km and a reactance of 0.35 Ω/km. At the far end of the feeder the town''s load is 2 MW at 0.85 power factor lagging, supplied through 11/0.415 kV distribution transformers. Customers have complained about low voltage in the evenings and about frequent short power interruptions. Answer the following questions.

5. Most of the short interruptions on the feeder occur during storms. (i) Explain why most faults on overhead distribution lines are temporary (transient) [2 marks]. (ii) Explain how an auto-recloser works and why it improves supply continuity [3 marks]. (iii) Explain how an auto-recloser, sectionalisers and drop-out fuses on spur lines are co-ordinated [3 marks]. (8 marks)', '(i) On overhead lines many faults are caused by lightning flashover across insulators, branches blown onto the lines, birds or animals bridging conductors, or conductors clashing in strong wind. Once the circuit is de-energised the arc is extinguished, the insulation recovers and the cause often falls clear, so the line can be re-energised safely. About 70-80% of overhead-line faults are of this temporary kind.
(ii) An auto-recloser is a circuit breaker with its own fault sensing and control. When it detects a fault current it trips, waits a short dead time (fractions of a second to a few seconds) and recloses automatically. If the fault has gone, supply is restored after only a brief interruption. If the fault is still present it trips again, following a set sequence (for example two fast and two time-delayed operations); after the last unsuccessful attempt it locks out and the crew must find the permanent fault. Customers therefore see a momentary blink instead of a sustained outage for transient faults, which greatly improves SAIFI and SAIDI.
(iii) Co-ordination: the recloser is at the start of the feeder, sectionalisers on branches and drop-out (expulsion) fuses on single spur lines. The recloser''s fast operations are set to clear a fault before any spur fuse melts, so transient faults on spurs are cleared without blowing fuses (fuse saving). For a permanent fault on a spur, the delayed operations give the fuse time to blow, isolating only that spur while the rest of the feeder stays on. A sectionaliser has no fault-breaking duty: it counts the recloser''s interruptions of fault current and, after a set number (one less than the recloser''s lock-out count), opens during a dead time, isolating its faulty section; the recloser''s next reclosure then restores supply to the healthy part.', null, '[{"point": "(i) Faults from lightning flashover, wind-blown branches, birds/animals or conductors clashing disappear once the arc is extinguished - roughly 70-80% of overhead-line faults are transient", "marks": 2}, {"point": "(ii) Recloser senses fault current, trips, waits a set dead time, recloses automatically; repeats a set number of times (e.g. 2 fast + 2 delayed); locks out if the fault is permanent", "marks": 2}, {"point": "(ii) Transient faults are cleared with only a brief interruption instead of a long outage needing a crew", "marks": 1}, {"point": "(iii) Fast recloser shots clear transient faults before spur fuses melt (fuse saving); for a permanent fault the delayed shots let the downstream fuse blow and isolate only that spur", "marks": 1.5}, {"point": "(iii) Sectionalisers count the recloser''s interrupting operations and open during a dead time after a set count, isolating the faulty section; the recloser then recloses the healthy part", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-case1', 5, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
You are working as an electrical engineer in the distribution division of a power utility. A growing town is supplied by an 11 kV overhead feeder, 8 km long, from a 66/11 kV substation. Each conductor of the feeder has a resistance of 0.5 Ω/km and a reactance of 0.35 Ω/km. At the far end of the feeder the town''s load is 2 MW at 0.85 power factor lagging, supplied through 11/0.415 kV distribution transformers. Customers have complained about low voltage in the evenings and about frequent short power interruptions. Answer the following questions.

6. The utility''s records show high losses on this feeder. (i) Differentiate between technical and non-technical losses, with two examples of each [4 marks]. (ii) Suggest four measures to reduce the losses [4 marks]. (8 marks)', '(i) Technical losses are the energy lost inside the network itself while carrying power, mainly as heat: I²R losses in the lines and cables (which rise with the square of the current), core (iron) and copper losses in transformers, and losses at loose joints, leakage over dirty insulators and corona. They can be reduced but never eliminated.
Non-technical (commercial) losses are energy that reaches customers but is not billed or paid for: theft by illegal tapping or bypassing the meter, meter tampering, slow or faulty meters, errors in meter reading and billing, and unmetered or estimated supplies.
(ii) Measures: (1) install capacitors to improve the power factor, reducing the current and the I²R loss; (2) reconductor overloaded sections with larger conductors, or raise the distribution voltage (e.g. 11 to 33 kV); (3) place distribution transformers close to the load centres to shorten the LV lines, and use low-loss (for example amorphous-core) transformers sized for the load; (4) balance the load between the three phases to cut the neutral current and losses; (5) maintain joints, connectors and insulators; (6) replace old meters with accurate electronic, smart or prepaid meters, carry out energy audits by comparing feeder-meter and billed energy, and inspect against theft.', null, '[{"point": "(i) Technical losses: lost in the network as heat in carrying power - I²R in conductors and cables, transformer core and copper losses, poor joints/leakage", "marks": 2}, {"point": "(i) Non-technical (commercial) losses: energy delivered but not billed - theft/illegal tapping, meter tampering or faulty meters, billing and reading errors, unmetered supply", "marks": 2}, {"point": "(ii) Any four measures, each explained: power-factor correction, larger conductors/higher voltage, transformers nearer the loads (shorter LV lines), low-loss transformers, load balancing between phases, good joints and maintenance, accurate/smart or prepaid meters, energy audits, inspections against theft", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-case1', 6, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You are the electrical engineer of a small factory that runs on three-phase, 415 V, 50 Hz supply. The main drives are squirrel-cage induction motors, including a 75 kW, 4-pole crusher motor (full-load efficiency 0.93, power factor 0.87) and a large ventilation fan. The management wants to reduce the electricity bill, avoid production losses when the grid supply fails and reduce motor breakdowns. Answer the following questions.

1. For the 75 kW crusher motor: (i) calculate the full-load line current [3 marks]; (ii) if the direct-on-line starting current is 6.5 times the full-load current, calculate the starting line current with direct-on-line starting and with a star-delta starter [3 marks]; (iii) state one drawback of star-delta starting for this motor and one alternative starting method [2 marks]. (8 marks)', '(i) Input power = output/efficiency = 75/0.93 = 80.65 kW. Full-load line current I = P/(√3 × VL × cos φ) = 80,645/(1.732 × 415 × 0.87) ≈ 129 A.
(ii) Direct-on-line starting current = 6.5 × 129 ≈ 838 A. With a star-delta starter each winding receives 1/√3 of the line voltage during starting, so the line current is one-third of the DOL value: 838/3 ≈ 279 A. Such a large DOL current would cause a large voltage dip in the factory''s supply.
(iii) Drawbacks of star-delta starting: the starting torque is also reduced to one-third of the DOL torque, so a crusher that must start loaded may fail to accelerate; there is a current and torque surge at the change-over from star to delta (open transition), and the motor must have all six winding terminals brought out and be designed to run in delta. Alternatives: a soft starter (thyristor voltage control with adjustable ramp), an autotransformer starter (choice of tapping, e.g. 65-80%), or a variable frequency drive which gives full torque at low current.', null, '[{"point": "(i) Input = 75/0.93 = 80.6 kW; I = 80,645/(√3 × 415 × 0.87) ≈ 129 A", "marks": 3}, {"point": "(ii) DOL ≈ 6.5 × 129 ≈ 838 A; star-delta: line current reduced to one-third ≈ 279 A", "marks": 3}, {"point": "(iii) Starting torque also falls to one-third - may not start a loaded crusher; current/torque transient at changeover. Alternative: soft starter, autotransformer starter or VFD", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-case2', 1, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You are the electrical engineer of a small factory that runs on three-phase, 415 V, 50 Hz supply. The main drives are squirrel-cage induction motors, including a 75 kW, 4-pole crusher motor (full-load efficiency 0.93, power factor 0.87) and a large ventilation fan. The management wants to reduce the electricity bill, avoid production losses when the grid supply fails and reduce motor breakdowns. Answer the following questions.

2. The ventilation fan is driven at constant speed and its air flow is controlled by a damper; the motor takes about 40 kW. The management plans to fit a variable frequency drive (VFD) and run the fan at 80% speed, which gives the air flow needed. (i) Explain how a VFD controls the speed of an induction motor [3 marks]. (ii) State the affinity laws for fans and pumps [2 marks]. (iii) Estimate the input power at 80% speed, taking the fan power at full speed as 40 kW and the VFD efficiency as 97% [2 marks]. (iv) If the fan runs 6,000 hours a year and electricity costs Nu 2.00 per kWh, estimate the annual energy and cost savings [3 marks]. (10 marks)', '(i) A VFD first rectifies the 50 Hz AC supply to DC (diode rectifier), smooths it in a DC link with capacitors (and sometimes a choke), and then an inverter of IGBT switches, using pulse-width modulation, builds a three-phase AC output whose frequency and voltage can both be varied. Since the motor speed follows the synchronous speed Ns = 120f/P, changing the frequency changes the speed smoothly. The voltage is changed in proportion to the frequency (constant V/f) so that the air-gap flux and the torque capability stay constant; the drive also gives soft starting and protection.
(ii) Affinity laws (same fan or pump, changed speed): flow is proportional to speed; pressure (head) is proportional to the square of the speed; power is proportional to the cube of the speed.
(iii) At 80% speed the fan power = 40 × (0.8)³ = 40 × 0.512 = 20.5 kW. Input power with the VFD = 20.5/0.97 ≈ 21.1 kW. (With damper control the motor runs at full speed and the power falls only a little, so about 40 kW is taken.)
(iv) Power saved ≈ 40 − 21.1 = 18.9 kW. Annual energy saving = 18.9 × 6000 ≈ 113,000 kWh. Cost saving = 113,000 × Nu 2.00 ≈ Nu 227,000 a year. (The VFD''s purchase cost is then compared with this saving to find the payback period.)', null, '[{"point": "(i) Rectifier converts AC to DC, DC link with capacitor, inverter (IGBT, PWM) produces variable-frequency, variable-voltage AC; speed ∝ frequency (Ns = 120f/P); V/f kept constant to keep the flux constant", "marks": 3}, {"point": "(ii) Flow ∝ speed; pressure (head) ∝ speed²; power ∝ speed³", "marks": 2}, {"point": "(iii) Fan power = 40 × 0.8³ = 20.5 kW; input = 20.5/0.97 ≈ 21.1 kW", "marks": 2}, {"point": "(iv) Saving ≈ 40 − 21.1 = 18.9 kW; 18.9 × 6000 ≈ 113,000 kWh a year; × Nu 2.00 ≈ Nu 227,000 a year", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-case2', 2, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You are the electrical engineer of a small factory that runs on three-phase, 415 V, 50 Hz supply. The main drives are squirrel-cage induction motors, including a 75 kW, 4-pole crusher motor (full-load efficiency 0.93, power factor 0.87) and a large ventilation fan. The management wants to reduce the electricity bill, avoid production losses when the grid supply fails and reduce motor breakdowns. Answer the following questions.

3. A standby diesel generator (DG) set is to supply the essential loads when the grid fails: fire pump 30 kW, lighting 10 kW, control and IT systems 8 kW, air compressor 22 kW and water pump 15 kW. (i) Calculate the total load in kW and in kVA at 0.8 power factor [3 marks]. (ii) Allowing a 25% margin for motor starting and future loads, select a suitable standard DG rating from 100, 125, 160 and 200 kVA [2 marks]. (iii) Explain how the DG set should be connected to the factory supply, and why [3 marks]. (8 marks)', '(i) Total essential load = 30 + 10 + 8 + 22 + 15 = 85 kW. At 0.8 power factor the DG must supply 85/0.8 = 106.25 kVA.
(ii) With a 25% margin: 106.25 × 1.25 ≈ 133 kVA. The next standard rating above this is 160 kVA, so a 160 kVA set is chosen (125 kVA would be too small for motor starting, especially the fire pump and compressor; 200 kVA would run lightly loaded, which is bad for a diesel engine).
(iii) The essential loads are grouped on a separate essential-services bus, fed through a four-pole changeover switch or, better, an automatic transfer switch (ATS) with an auto-start/auto-mains-failure panel. The switch is mechanically and electrically interlocked so that the load can be connected either to the grid or to the DG, never to both. This prevents the DG back-feeding into the utility''s network, which could electrocute line staff working on a ''dead'' line through the transformer, and prevents the unsynchronised DG and grid from being connected together, which would cause very large currents and damage. When the grid returns, the ATS transfers the load back after a time delay and the DG runs on to cool down. The DG neutral and body must be properly earthed.', null, '[{"point": "(i) Total = 30 + 10 + 8 + 22 + 15 = 85 kW; kVA = 85/0.8 ≈ 106 kVA", "marks": 3}, {"point": "(ii) 106.25 × 1.25 ≈ 133 kVA → choose 160 kVA (125 kVA is too small)", "marks": 2}, {"point": "(iii) Through a changeover switch or automatic transfer switch (ATS) with mechanical and electrical interlocking, so the DG and the grid can never be connected together: prevents back-feeding into the utility line (danger to line staff) and paralleling out of synchronism; essential loads on a separate bus; DG neutral earthed", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-case2', 3, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You are the electrical engineer of a small factory that runs on three-phase, 415 V, 50 Hz supply. The main drives are squirrel-cage induction motors, including a 75 kW, 4-pole crusher motor (full-load efficiency 0.93, power factor 0.87) and a large ventilation fan. The management wants to reduce the electricity bill, avoid production losses when the grid supply fails and reduce motor breakdowns. Answer the following questions.

4. Motor breakdowns are frequent in the factory. (i) List five protections that should be provided for a large three-phase induction motor and state the purpose of each [5 marks]. (ii) What is single phasing? Why is it harmful to a running motor and how is it detected [3 marks]? (8 marks)', '(i) Protections (any five):
1. Overload protection (thermal or electronic overload relay) - trips the motor when it draws more than its rated current for too long, preventing overheating of the windings.
2. Short-circuit protection (HRC fuses, MCCB or instantaneous relay element) - disconnects quickly on a phase-to-phase or heavy fault.
3. Earth-fault protection (core-balance CT relay or RCD) - detects insulation failure to the frame, protecting people and the motor.
4. Single-phasing and phase-unbalance protection - trips when a phase is lost or voltages are badly unbalanced.
5. Under-voltage (no-volt) protection - opens the contactor when the voltage fails or falls badly, so the motor does not restart unexpectedly and does not stall at low voltage.
Others: phase-reversal protection (wrong direction), winding temperature sensors (PTC thermistors or RTDs), locked-rotor or stall protection.
(ii) Single phasing is the loss of one of the three phases supplying a three-phase motor, for example from a blown fuse, a loose terminal or a broken conductor. A running motor does not stop: it keeps driving the load on the two remaining phases, but these phases draw much more current (roughly 1.7 times or more), and the unbalanced (negative-sequence) currents induce high-frequency currents in the rotor, so the stator and rotor overheat and the winding can burn out within minutes. A stopped motor cannot start on single phase and simply hums. It is detected by a single-phasing preventer or phase-failure relay, by a motor protection relay with phase-loss/negative-sequence protection, or by a differential type bimetallic overload relay.', null, '[{"point": "(i) Five protections with purpose, e.g. overload (thermal/electronic relay), short circuit (fuses/MCCB/instantaneous), earth fault (residual CT/RCD), single phasing/phase unbalance, under-voltage/no-volt release, phase reversal, winding temperature (PTC thermistors/RTDs), locked rotor/stall", "marks": 5}, {"point": "(ii) Loss of one phase (blown fuse, loose connection, broken conductor); the motor keeps running on two phases", "marks": 1}, {"point": "(ii) The remaining phases draw much higher current, negative-sequence currents heat the rotor, so the windings overheat and burn; it cannot restart", "marks": 1}, {"point": "(ii) Detected by a single-phasing preventer/phase-failure relay, or a motor protection relay with phase-unbalance (negative-sequence) protection or a differential bimetal overload relay", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-case2', 4, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You are the electrical engineer of a small factory that runs on three-phase, 415 V, 50 Hz supply. The main drives are squirrel-cage induction motors, including a 75 kW, 4-pole crusher motor (full-load efficiency 0.93, power factor 0.87) and a large ventilation fan. The management wants to reduce the electricity bill, avoid production losses when the grid supply fails and reduce motor breakdowns. Answer the following questions.

5. A cable is to be selected for the 75 kW crusher motor (full-load current as found in Question 1), run on a cable tray in air over 120 m. Derating factors: ambient temperature 0.91, grouping with other cables 0.80. The cable data (3.5-core copper, PVC-insulated, armoured, in air) are: 50 mm² - 145 A, 0.78 mV/A/m; 70 mm² - 180 A, 0.55 mV/A/m; 95 mm² - 220 A, 0.40 mV/A/m; 120 mm² - 255 A, 0.32 mV/A/m. (i) Calculate the minimum tabulated current rating required [3 marks]. (ii) Select the cable size [2 marks]. (iii) Check the voltage drop at full load, if the permitted drop is 3% [3 marks]. (8 marks)', '(i) The derating factors reduce what the cable can carry, so the tabulated rating must be at least the load current divided by the combined factor: 129/(0.91 × 0.80) = 129/0.728 ≈ 177 A.
(ii) From the table the smallest cable with a rating of at least 177 A is 70 mm² (180 A); the 50 mm² cable (145 A) is too small. Select a 70 mm² 3.5-core copper armoured cable.
(iii) Voltage drop = (mV/A/m) × I × length = 0.55 × 129 × 120/1000 ≈ 8.5 V. As a percentage of 415 V: 8.5/415 × 100 ≈ 2.05%, which is below the permitted 3%, so the 70 mm² cable is acceptable on both current rating and voltage drop. (If the drop had exceeded 3%, the next larger size would have been chosen.)', null, '[{"point": "(i) Required rating = 129/(0.91 × 0.80) = 129/0.728 ≈ 177 A", "marks": 3}, {"point": "(ii) 70 mm² (180 A ≥ 177 A); 50 mm² (145 A) is too small", "marks": 2}, {"point": "(iii) Drop = 0.55 × 129 × 120/1000 ≈ 8.5 V = 2.05% of 415 V < 3%, so 70 mm² is acceptable", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-case2', 5, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You are the electrical engineer of a small factory that runs on three-phase, 415 V, 50 Hz supply. The main drives are squirrel-cage induction motors, including a 75 kW, 4-pole crusher motor (full-load efficiency 0.93, power factor 0.87) and a large ventilation fan. The management wants to reduce the electricity bill, avoid production losses when the grid supply fails and reduce motor breakdowns. Answer the following questions.

6. As part of preventive maintenance, the insulation of the crusher motor''s stator winding is tested with an insulation resistance tester (megger). The readings are 150 MΩ after 1 minute and 420 MΩ after 10 minutes. (i) Why is insulation resistance testing done, and what test voltage is suitable for a 415 V motor [2 marks]? (ii) Calculate the polarisation index and comment on the condition of the insulation [3 marks]. (iii) State three other preventive maintenance activities for induction motors [3 marks]. (8 marks)', '(i) Insulation resistance testing measures the resistance of the winding insulation to earth with a DC test voltage. A low or falling value shows moisture, dirt, oil contamination or ageing of the insulation, so the motor can be dried out, cleaned or rewound before it fails in service, and it confirms that the motor is safe to energise after a long shutdown. For a 415 V motor a 500 V or 1000 V DC insulation tester is used (IEEE 43 suggests 500-1000 V DC for windings rated up to 1000 V).
(ii) Polarisation index PI = IR at 10 minutes/IR at 1 minute = 420/150 = 2.8. In good, dry insulation the resistance keeps rising during the test as the absorption current dies away, giving a high PI; wet or dirty insulation gives a PI near 1. IEEE 43 recommends a minimum PI of 2.0 for class B, F and H insulation, and a minimum 1-minute insulation resistance of 5 MΩ for windings below 1 kV. Here PI = 2.8 and IR = 150 MΩ, so the insulation is clean, dry and in good condition. Readings should be corrected to 40 °C and trended over time.
(iii) Other preventive maintenance (any three): greasing or oil-changing of bearings at the set intervals and vibration and bearing-temperature monitoring; cleaning the motor and its cooling fins and fan so ventilation is not blocked; checking and tightening terminal connections and cable glands; checking shaft alignment, couplings and belt tension; measuring the running current and voltage of each phase for balance and overload; thermographic (infrared) survey of terminals and the frame; checking the frame earthing and testing the protection relays.', null, '[{"point": "(i) To find moisture, dirt, contamination or deterioration of winding insulation before failure; 500 V or 1000 V DC tester for a 415 V motor", "marks": 2}, {"point": "(ii) PI = IR(10 min)/IR(1 min) = 420/150 = 2.8", "marks": 1.5}, {"point": "(ii) PI above 2.0 (IEEE 43 minimum for class B/F/H insulation) and IR well above the 5 MΩ minimum: insulation is clean and dry, in good condition", "marks": 1.5}, {"point": "(iii) Three activities, e.g. bearing lubrication and vibration monitoring, cleaning and checking cooling/ventilation, checking terminals and tightness of connections, checking alignment/couplings and belts, measuring current and voltage balance, thermographic survey, checking earthing", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2011, batch 1 (new Part II and Section B)", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-electrical2011b-case2', 6, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
commit;

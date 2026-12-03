-- ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'electrical-engineering', 'Electrical Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'electrical-engineering-2025') is null then raise exception 'unknown specialisation electrical-engineering-2025'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The preferable choice of turbine for a high head (say beyond 350 metres) in a hydroelectric power plant is', null, 'Pelton (impulse) turbines suit high heads (roughly above 250-300 m) with small flows; Francis turbines suit medium heads.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Francis turbine', false, 1), ('B', 'Turgo impulse turbine', false, 2), ('C', 'Cross-flow turbine', false, 3), ('D', 'Pelton turbine', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'While carrying out load flow analysis, the slack or infinite bus is usually assigned to the', null, 'The slack bus takes up the unknown losses and mismatch, so it is assigned to the largest generating station, which can absorb the changes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'lowest load bus', false, 1), ('B', 'highest load bus', false, 2), ('C', 'biggest generation bus', true, 3), ('D', 'smallest generation bus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If the windings of a transformer are such that the HV side is connected in delta, the LV side is connected in star with the neutral brought out, and the LV leads the HV by 30 degrees, the winding configuration is', null, 'D = delta HV, y = star LV, n = neutral out; LV leading HV by 30° is the 11 o''clock position (−30° × 11 = +30°): Dyn11.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dyn11', true, 1), ('B', 'Dyn10', false, 2), ('C', 'YNd11', false, 3), ('D', 'Dyn5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is NOT a condition for the parallel operation of transformers?', null, 'Equal voltage ratio, polarity, phase sequence/vector group and per-unit impedance are needed; equal MVA ratings are not (unequal transformers share load in proportion to rating).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The voltage ratio of the transformers must be the same', false, 1), ('B', 'The polarity of the transformers must be the same', false, 2), ('C', 'The percentage impedance of the transformers must be the same', false, 3), ('D', 'The MVA rating of the transformers must be the same', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A delta-connected network has 5 Ω between terminals a and b, 30 Ω between a and c, and 15 Ω between b and c. In its star (Y) equivalent, R1 is connected to a, R2 to b and R3 to c. The resistances R1, R2 and R3 (in ohms) are respectively', null, 'R1 = (5 × 30)/50 = 3 Ω; R2 = (5 × 15)/50 = 1.5 Ω; R3 = (30 × 15)/50 = 9 Ω (sum of the delta = 50 Ω).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3, 9 and 1.5', false, 1), ('B', '3, 1.5 and 9', true, 2), ('C', '1.5, 3 and 9', false, 3), ('D', '9, 3 and 1.5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A generating station has a maximum demand of 25 MW, a load factor of 60%, a plant capacity factor of 50% and a plant use factor of 72%. The reserve capacity of the plant is', null, 'Average load = 0.6 × 25 = 15 MW; plant capacity = 15/0.5 = 30 MW; reserve = 30 − 25 = 5 MW.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15 MW', false, 1), ('B', '10 MW', false, 2), ('C', '5 MW', true, 3), ('D', '30 MW', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 100 kVA transformer has a copper loss of 1000 watts at full load and an iron loss of 1000 watts. At half of full load and 0.8 power factor (lagging), the efficiency of the transformer will be nearly', null, 'Output = 0.5 × 100 × 0.8 = 40 kW; copper loss = 0.5² × 1000 = 250 W; η = 40/(40 + 0.25 + 1) = 96.97%.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '95%', false, 1), ('B', '98.91%', false, 2), ('C', '96.97%', true, 3), ('D', '91.91%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The time taken for a surge to travel along a 600 km long overhead transmission line is', null, 'A surge on an overhead line travels at about the speed of light: 600 × 10³/(3 × 10⁸) = 0.002 s.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.02 s', false, 1), ('B', '0.002 s', true, 2), ('C', '1 s', false, 3), ('D', '6 s', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following transmission systems provides the highest data rate to an individual device?', null, 'A computer''s internal (parallel) bus gives a single device a far higher data rate than a LAN, PBX or voice-band modem.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Computer bus', true, 1), ('B', 'Digital PBX', false, 2), ('C', 'LAN', false, 3), ('D', 'Voice band modem', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The simplified form of the Boolean function F(x, y, z) = (x + ȳ + z̄)(x + ȳ + z)(x + y + z) is', null, '(x + ȳ + z̄)(x + ȳ + z) = x + ȳ; (x + ȳ)(x + y + z) = x + ȳ(y + z) = x + ȳz.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'x', false, 1), ('B', 'x + ȳz', true, 2), ('C', 'xy + z̄', false, 3), ('D', 'xyz', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The turn-off time of a thyristor is 30 μs at 50 °C. Its turn-off time at 100 °C is', null, 'The turn-off time of a thyristor rises with junction temperature (minority-carrier lifetime increases); it roughly doubles here, to about 60 μs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '60 μs', true, 1), ('B', 'the same', false, 2), ('C', '15 μs', false, 3), ('D', '100 μs', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a 3-phase half-wave diode rectifier, the ratio of the average output voltage to the per-phase maximum ac voltage is', null, 'Vdc = (3√3/2π) Vm = 0.827 Vm for a three-phase half-wave rectifier.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1.169', false, 1), ('B', '1.654', false, 2), ('C', '0.955', false, 3), ('D', '0.827', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Determine the value of the load resistance RL in Figure (a) for maximum power transfer. What is the maximum power delivered to RL? (5 marks)', 'Maximum power is delivered when RL equals the Thevenin resistance seen from its terminals.
Thevenin resistance: remove RL and replace both sources by short circuits; the 20 Ω and 30 Ω are then in parallel: Rth = (20 × 30)/(20 + 30) = 12 Ω. So RL = 12 Ω.
Thevenin voltage: with RL removed, the junction voltage V (taking the bottom line as reference) satisfies (V − 100)/20 + (V − 25)/30 = 0 → 3(V − 100) + 2(V − 25) = 0 → 5V = 350 → Vth = 70 V. (Check: the loop current is (100 − 25)/50 = 1.5 A, and 100 − 1.5 × 20 = 70 V.)
Maximum power: Pmax = Vth²/(4Rth) = 70²/(4 × 12) = 4900/48 ≈ 102.1 W (current in RL = 70/24 ≈ 2.92 A).', null, '[{"point": "Remove RL and short the sources: Rth = 20 ∥ 30 = 12 Ω, so RL = 12 Ω for maximum power", "marks": 2}, {"point": "Vth (open-circuit voltage at RL''s terminals) by Millman/nodal: (100/20 + 25/30)/(1/20 + 1/30) = 70 V", "marks": 2}, {"point": "Pmax = Vth²/(4Rth) = 70²/48 ≈ 102 W", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), '/papers/me/tech3-electrical-2012-maxpower.png')
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'An ideal transformer has a 150-turn primary and a 750-turn secondary. The primary is connected to a 240 V, 50 Hz source. The secondary winding supplies a load of 4 A at a lagging power factor of 0.8. Determine:

a) the transformation ratio ''a'' (1 mark)', 'a) Transformation ratio a = N1/N2 = 150/750 = 0.2 (equivalently N2/N1 = 5: a 1 : 5 step-up transformer).', null, '[{"point": "a = N1/N2 = 150/750 = 0.2 (a step-up transformer, 1 : 5)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2012-s2', 1, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'An ideal transformer has a 150-turn primary and a 750-turn secondary. The primary is connected to a 240 V, 50 Hz source. The secondary winding supplies a load of 4 A at a lagging power factor of 0.8. Determine:

b) the primary current (1 mark)', 'b) For an ideal transformer N1I1 = N2I2, so I1 = I2 × N2/N1 = 4 × 5 = 20 A.', null, '[{"point": "I1 = I2/a = 4 × 5 = 20 A", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2012-s2', 2, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'An ideal transformer has a 150-turn primary and a 750-turn secondary. The primary is connected to a 240 V, 50 Hz source. The secondary winding supplies a load of 4 A at a lagging power factor of 0.8. Determine:

c) the voltage on the secondary side (1 mark)', 'c) V2 = V1 × N2/N1 = 240 × 5 = 1200 V.', null, '[{"point": "V2 = V1/a = 240 × 5 = 1200 V", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2012-s2', 3, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'An ideal transformer has a 150-turn primary and a 750-turn secondary. The primary is connected to a 240 V, 50 Hz source. The secondary winding supplies a load of 4 A at a lagging power factor of 0.8. Determine:

d) the power supplied to the load (1 mark)', 'd) Power supplied to the load P = V2I2 cos φ = 1200 × 4 × 0.8 = 3840 W (3.84 kW); the apparent power is 4.8 kVA.', null, '[{"point": "P = V2I2 cos φ = 1200 × 4 × 0.8 = 3840 W", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2012-s2', 4, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S2d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'An ideal transformer has a 150-turn primary and a 750-turn secondary. The primary is connected to a 240 V, 50 Hz source. The secondary winding supplies a load of 4 A at a lagging power factor of 0.8. Determine:

e) the maximum flux in the core (1 mark)', 'e) From V1 = 4.44 f N1 Φm: Φm = 240/(4.44 × 50 × 150) = 240/33,300 ≈ 7.21 × 10⁻³ Wb = 7.21 mWb.', null, '[{"point": "Φm = V1/(4.44 f N1) = 240/(4.44 × 50 × 150) ≈ 7.2 mWb", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2012-s2', 5, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S2e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Two units of generation maintain 66 kV and 60 kV (line) at the ends of an interconnector of inductive reactance per phase of 40 Ω and with negligible resistance and shunt capacitance. A load of 10 MW is to be transferred from the 66 kV unit to the other end. Calculate the necessary conditions between the two ends, including the power factor of the current transmitted. (5 marks)', 'For a lossless interconnector the power transferred is P = (Vs Vr/X) sin δ (three-phase, line voltages in kV give MW).
10 = (66 × 60/40) sin δ = 99 sin δ → sin δ = 0.1010 → δ ≈ 5.80°. The 66 kV end must lead the 60 kV end by about 5.8°.
Per-phase voltages: Vs = 66/√3 = 38.11 kV ∠5.80°, Vr = 60/√3 = 34.64 kV ∠0°.
Vs − Vr = (37.91 + j3.85) − 34.64 = 3.27 + j3.85 kV. I = (Vs − Vr)/j40 = (0.0962 − j0.0817) kA, so |I| ≈ 126 A at −40.3° to Vr.
Power factor of the current: cos 40.3° ≈ 0.76 lagging with respect to the receiving (60 kV) end voltage; with respect to the sending (66 kV) end the angle is 40.3° + 5.8° = 46.1°, i.e. pf ≈ 0.69 lagging.
Check: P = √3 × 60 × 0.126 × 0.762 ≈ 10 MW. Reactive power: about 10.4 Mvar leaves the 66 kV end and about 8.5 Mvar reaches the 60 kV end; the difference, 3I²X ≈ 1.9 Mvar, is absorbed by the line reactance. So the conditions are: load angle about 5.8°, current about 126 A, power factor about 0.76 lagging (received), with the 66 kV unit supplying about 10.4 Mvar.', null, '[{"point": "P = (VsVr/X) sin δ with three-phase line voltages: 10 = (66 × 60/40) sin δ = 99 sin δ", "marks": 1}, {"point": "sin δ = 0.101 → load angle δ ≈ 5.8° (66 kV end leading)", "marks": 1}, {"point": "Current I = (Vs − Vr)/jX per phase ≈ 126 A", "marks": 1.5}, {"point": "Power factor of the current ≈ 0.76 lagging at the 60 kV end (≈ 0.69 lagging at the 66 kV end); reactive power ≈ 10.4 Mvar sent, ≈ 8.5 Mvar received", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The full costs of a two-unit plant are given by
C1 = 100 + 2P1 + 0.005P1²
C2 = 200 + 2P2 + 0.01P2²
where P1 and P2 are in MW. The plant supplies a load of 400 MW. Calculate the economic load scheduling of the two units. (5 marks)', 'For minimum total cost (losses neglected) both units must run at the same incremental cost λ, with P1 + P2 = 400 MW.
Incremental costs: dC1/dP1 = 2 + 0.01P1; dC2/dP2 = 2 + 0.02P2.
2 + 0.01P1 = 2 + 0.02P2 → P1 = 2P2. With P1 + P2 = 400: 3P2 = 400 → P2 = 133.3 MW and P1 = 266.7 MW.
Incremental cost λ = 2 + 0.01 × 266.7 = 4.67 per MWh (the same for unit 2: 2 + 0.02 × 133.3 = 4.67).
Total cost at this schedule: C1 = 100 + 533.3 + 355.6 = 988.9; C2 = 200 + 266.7 + 177.8 = 644.4; total ≈ 1633.3 per hour - any other split of the 400 MW costs more (e.g. 200/200 gives 1700).', null, '[{"point": "Incremental costs: dC1/dP1 = 2 + 0.01P1; dC2/dP2 = 2 + 0.02P2", "marks": 1.5}, {"point": "Economic condition: equal incremental costs, and P1 + P2 = 400", "marks": 1}, {"point": "0.01P1 = 0.02P2 → P1 = 2P2 → P2 ≈ 133.3 MW, P1 ≈ 266.7 MW", "marks": 2}, {"point": "λ = 2 + 0.01 × 266.7 ≈ 4.67 (cost units per MWh)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
You are working as an electrical engineer on a hydropower project. Answer the following questions on the generating station and on a fault study.

2. List at least 10 (ten) electrical and mechanical equipment found in hydropower generating stations. Discuss the advantages and disadvantages of using Gas Insulated Switchgear over Air Insulated Switchgear. (12 marks)', 'Equipment (any ten): Mechanical - turbine (Francis/Pelton), main inlet valve (butterfly or spherical), penstock and gates, governor with oil pressure unit, cooling water system, drainage and dewatering pumps, compressed air system, EOT crane, fire-fighting system. Electrical - generator, excitation system and AVR, generator circuit breaker, step-up transformers, unit and station auxiliary transformers, switchyard/GIS (circuit breakers, isolators, earth switches, busbars), CTs and PTs, lightning arresters, protection relays and control panels, SCADA, battery bank and chargers, diesel generator set, cables.
Gas insulated switchgear (GIS) compared with air insulated switchgear (AIS):
Advantages - SF6 insulation lets all live parts sit inside earthed metal enclosures, so GIS needs only about a tenth to a quarter of the space of AIS; this suits underground powerhouses and narrow, steep river valleys such as Bhutan''s. It is unaffected by dust, pollution, rain, snow, ice and altitude; reliability is high and maintenance low; it is safer for staff (no exposed live parts); and it produces less noise and radio interference and is visually unobtrusive.
Disadvantages - higher initial cost; SF6 is a very strong greenhouse gas, so leaks must be monitored and gas handled and recovered carefully; faults inside the enclosure are harder to locate and repairs take longer and need specialist staff, equipment and spare parts from the manufacturer; extension needs compatible modules from the same supplier.', null, '[{"point": "Ten items, e.g. turbine, main inlet valve, governor, generator, exciter/AVR, step-up transformer, circuit breakers, isolators, busbars, CTs/PTs, protection relays, batteries, EOT crane, cooling water system, drainage/dewatering pumps, compressors, DG set, SCADA", "marks": 5}, {"point": "GIS advantages: very compact (about 10-25% of AIS space - suits underground caverns and steep sites), unaffected by pollution, moisture, snow and altitude, high reliability, low maintenance, safer (enclosed, earthed), less noise and radio interference", "marks": 4}, {"point": "GIS disadvantages: high initial cost, SF6 is a strong greenhouse gas (leak monitoring, handling), long repair time and need for specialist staff and spares, internal faults harder to locate", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2012-case1', 2, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
You are working as an electrical engineer on a hydropower project. Answer the following questions on the generating station and on a fault study.

3. It is very important to maintain synchronism in the power system. As an engineer of the project, recommend an appropriate mechanism to control the speed of the turbine and explain briefly with the help of simple block diagrams. (8 marks)', 'Recommended mechanism: an electro-hydraulic (digital PID) speed governor controlling the turbine''s water flow - the wicket gates of a Francis turbine, or the needles (with jet deflectors) of a Pelton turbine.
Block diagram (described): speed setting (reference) → summing point ← measured speed (speed sensor/PMG on the shaft) → speed error → governor controller (PID with permanent droop, e.g. 4-5%) → electro-hydraulic actuator and servomotor (oil pressure unit) → gate/needle opening → turbine (water flow → mechanical power) → generator rotor; the rotor speed is fed back to the summing point. A second loop with the load-frequency controller (AGC) may adjust the speed setting.
Operation: when the load increases the rotor slows; the speed error makes the governor open the gates, more water gives more mechanical power and the speed (frequency) returns to 50 Hz; when load falls the gates close. Droop lets parallel units share load in proportion to their ratings, keeping all machines in synchronism at a common frequency. Gate closing is rate-limited to avoid water hammer (with a surge tank upstream), and overspeed devices trip the unit if the governor fails.', null, '[{"point": "Recommend an electro-hydraulic (digital PID) turbine governor acting on the wicket gates/needles (with deflector for Pelton)", "marks": 2}, {"point": "Block diagram: speed reference and measured speed → error → governor controller (with droop) → servomotor/actuator → gates → turbine → generator/rotor speed feedback", "marks": 3}, {"point": "Operation: load increase → speed falls → error opens gates → more water and power → speed restored; droop lets units share load; frequency held at 50 Hz", "marks": 2}, {"point": "Mention of protection/limits: water hammer limits on gate closure, surge tank, overspeed protection", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2012-case1', 3, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
You are working as an electrical engineer on a hydropower project. Answer the following questions on the generating station and on a fault study.

4. Generators A and B are identical and rated 13.8 kV, 21,000 kVA and have a transient reactance of 30% on their own kVA base. The transformers are also identical and are rated 13.8/66 kV, 7,000 kVA and have a reactance of 8.4% on their own kVA base. The tie line is 50 miles long; each conductor has a reactance of 0.848 ohm per mile. The three-phase fault is assumed at F, 20 miles from station A. (i) Draw the single line impedance diagram of the circuit [5 marks]; (ii) Find the short-circuit kVA and the current in the short circuit [10 marks]. (15 marks)', '(i) The system is: generator A - step-up transformer bank A - 66 kV tie line (50 miles) - transformer bank B - generator B, with the fault F on the line 20 miles from A. Single line impedance diagram (per unit, base 21,000 kVA, 13.8 kV/66 kV): emf EA - j0.30 (generator A) - j0.084 (transformer A) - j0.082 (20 miles of line) - point F - j0.123 (30 miles of line) - j0.084 (transformer B) - j0.30 (generator B) - emf EB; both emfs to the reference bus, and a short circuit from F to the reference bus. Pre-fault emfs are taken as 1.0 pu, so for the fault the two emfs are in parallel and the network reduces to two branches from the reference to F.
(ii) Base: 21,000 kVA, 66 kV on the line. Zbase = 66²/21 = 207.4 Ω. Line reactance = 50 × 0.848 = 42.4 Ω = 0.204 pu; 20 miles: 16.96 Ω = 0.082 pu; 30 miles: 25.44 Ω = 0.123 pu.
Generators: 0.30 pu each (already on 21,000 kVA). Transformers: each 7,000 kVA unit is taken as one phase of a three-phase bank, so each bank is 21,000 kVA with 8.4% = 0.084 pu.
Path from A: 0.30 + 0.084 + 0.082 = 0.466 pu. Path from B: 0.30 + 0.084 + 0.123 = 0.507 pu.
Equivalent reactance at F: (0.466 × 0.507)/(0.466 + 0.507) = 0.243 pu.
Short-circuit kVA = base kVA/X = 21,000/0.243 ≈ 86,500 kVA (about 86.5 MVA).
Fault current: base current at 66 kV = 21,000/(√3 × 66) = 183.7 A; If = 183.7/0.243 ≈ 757 A (about 4.1 pu). Contributions: from A ≈ 394 A, from B ≈ 363 A.
(If each 7,000 kVA transformer were instead a three-phase unit, its reactance on 21,000 kVA would be 0.084 × 3 = 0.252 pu, giving paths 0.634 and 0.675 pu, X = 0.327 pu, about 64,300 kVA and 562 A.)', null, '[{"point": "(i) Impedance diagram: source emf - Xg A (0.30) - XT A (0.084) - line 20 miles (0.082) - F - line 30 miles (0.123) - XT B (0.084) - Xg B (0.30) - source emf; F to reference through the fault; values in per unit on a 21,000 kVA, 66 kV base", "marks": 5}, {"point": "(ii) Base 21,000 kVA, 66 kV: Zbase = 66²/21 = 207.4 Ω; line 50 × 0.848 = 42.4 Ω = 0.204 pu; 20 miles = 0.082 pu, 30 miles = 0.123 pu; transformer banks (three single-phase 7,000 kVA units = 21,000 kVA) 0.084 pu", "marks": 4}, {"point": "(ii) Path A = 0.30 + 0.084 + 0.082 = 0.466 pu; path B = 0.30 + 0.084 + 0.123 = 0.507 pu; in parallel ≈ 0.243 pu", "marks": 3}, {"point": "(ii) Short-circuit kVA = 21,000/0.243 ≈ 86,500 kVA; fault current = 86,500/(√3 × 66) ≈ 757 A at 66 kV (≈ 4.1 pu); a stated alternative assumption (three-phase 7,000 kVA transformers: XT = 0.252 pu → ≈ 64,300 kVA, ≈ 562 A) earns the marks if worked correctly", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2012-case1', 4, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
You are given the work to design, prepare the electrical drawings and make the cost estimate of a building by your office. In relation to the electrical design, answer the following.

1. Describe how the power is distributed in the building in the context of a tree distribution or ring distribution system, with the help of a diagram. (6 marks)', 'In a building the supply enters through the service cable, the utility''s energy meter and the main switch (MCCB or isolator) to the main distribution board (MDB). From the MDB, sub-main cables run to sub-distribution boards (SDBs) on each floor or wing, and from each SDB the final circuits (lighting, socket outlets, power points for heaters, pumps or lifts) are taken through their own MCBs, with RCCBs for earth-leakage protection.
Tree (radial) distribution: like the branches of a tree, the main board feeds sub-boards, which feed the final circuits, each in one path. It is simple, cheap and easy to design and to trace faults in, and it is the usual system for lighting circuits and fixed loads; but a fault or open circuit on a branch disconnects everything beyond it, and the far end has the most voltage drop.
Ring distribution: the final (socket) circuit starts from the board, loops through all the socket outlets and returns to the same MCB, so each outlet is fed from two directions. Current divides between the two paths, so a smaller cable can carry the load, voltage drop is lower and supply continues if one section of the ring is broken.
(Diagram: MDB → SDB1, SDB2, SDB3 in tree form; and one ring circuit from an SDB through six socket outlets back to the SDB.)', null, '[{"point": "Supply path: service cable → energy meter → main switch/MCCB → main distribution board → sub-distribution boards (per floor) → final circuits", "marks": 2}, {"point": "Tree (radial) system: branches from the main board to sub-boards to circuits like a tree; simple, cheap, easy fault tracing; a fault on a branch cuts everything beyond it", "marks": 2}, {"point": "Ring system: final circuit runs from the board round the socket outlets and back, so each point is fed from two directions; less voltage drop, smaller cable, more reliable; neat diagram of either system", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2012-case2', 1, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
You are given the work to design, prepare the electrical drawings and make the cost estimate of a building by your office. In relation to the electrical design, answer the following.

2. If the building load is 1000 kW, calculate the current rating of the four-pole main protection device. (4 marks)', 'A load of 1000 kW is supplied at 415 V, three-phase four-wire. Taking a power factor of 0.9:
I = P/(√3 × VL × pf) = 1,000,000/(1.732 × 415 × 0.9) ≈ 1546 A.
The main protection device must carry this continuously, so the next standard rating is chosen: a 1600 A, four-pole air circuit breaker (ACB) - four poles because it switches the three phases and the neutral together. (At pf 0.8 the current is about 1739 A and a 2000 A four-pole ACB would be chosen; at unity pf it is about 1391 A.) In practice the demand load after diversity, and the transformer rating, are also checked.', null, '[{"point": "Three-phase four-wire supply at 415 V: I = P/(√3 × V × pf)", "marks": 1.5}, {"point": "With pf 0.9: I = 1,000,000/(√3 × 415 × 0.9) ≈ 1546 A (pf 0.8: ≈ 1739 A)", "marks": 1.5}, {"point": "Choose the next standard rating above: a 1600 A four-pole ACB/MCCB (2000 A at pf 0.8), four poles to switch the three phases and neutral", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2012-case2', 2, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
You are given the work to design, prepare the electrical drawings and make the cost estimate of a building by your office. In relation to the electrical design, answer the following.

3. Describe with a diagram how to provide a lightning arrester in a building. (4 marks)', 'Lightning protection is provided by giving the lightning current a short, low-resistance path to earth outside the building.
1. Air terminal: a pointed copper or GI rod (finial) fixed at the highest point of the roof - more rods, or a roof conductor mesh, for a large or long building - so that it intercepts the strike.
2. Down conductors: copper or galvanised iron strips/tapes run from the air terminal straight down the outside walls (at least two on opposite sides for larger buildings), fixed with clamps and kept away from windows and gas or water pipes, with a test joint about 1 m above the ground.
3. Earthing: each down conductor ends at an earth electrode - a copper or GI rod or plate buried in an earth pit with charcoal and salt (or chemical compound) - with a low earth resistance, and is bonded to the building''s main earthing system.
4. Surge protection devices (arresters) are fitted at the main incoming supply to protect the installation from surges coming in on the lines.
(Diagram: building outline, rod on the roof ridge, tape down the wall, test joint, earth pit.)', null, '[{"point": "Air terminal (pointed rod) fixed at the highest point(s) of the roof, with roof conductors/mesh on large roofs", "marks": 1}, {"point": "Down conductors (copper or GI strip) run down the outside walls, fixed with clamps, the shortest straight route, test joint near the ground", "marks": 1}, {"point": "Earth electrode (rod or plate in a pit with charcoal/salt or chemical earthing), low earth resistance (e.g. ≤ 10 Ω), bonded to the building earth", "marks": 1}, {"point": "Surge arresters at the main incoming supply; neat labelled diagram", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2012-case2', 3, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
You are given the work to design, prepare the electrical drawings and make the cost estimate of a building by your office. In relation to the electrical design, answer the following.

4. Explain and prepare a simple cost estimate using five electrical items only. (6 marks)', 'A cost estimate is prepared from the electrical drawings: list each item, measure or count its quantity, multiply by the unit rate from the current schedule of rates or market prices (including labour, or with labour added separately), add the amounts, then add a contingency (e.g. 3-5%), overheads and taxes.
Example (illustrative rates only):
1. 2.5 mm² PVC copper wire - 300 m × Nu 30 = Nu 9,000
2. 6 A switch and 6/16 A socket outlets - 40 nos × Nu 150 = Nu 6,000
3. LED light fittings 18 W - 30 nos × Nu 600 = Nu 18,000
4. Distribution board with MCBs and RCCB - 1 set × Nu 15,000 = Nu 15,000
5. Earthing (electrode, pit, earth wire) - 2 sets × Nu 6,000 = Nu 12,000
Sub-total = Nu 60,000; contingency 5% = Nu 3,000; total ≈ Nu 63,000 (labour and taxes as per the schedule of rates).', null, '[{"point": "Explanation: estimate = quantity of each item (from the drawings) × unit rate (schedule of rates/market) + labour, plus contingency and taxes", "marks": 2}, {"point": "Table with five items: description, unit, quantity, rate, amount (e.g. cable, MCB/DB, switches/sockets, lights, earthing)", "marks": 3}, {"point": "Correct totals with contingency/overheads stated", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Electrical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ee2012-case2', 4, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The synchronous speed of a 6-pole alternator connected to a 50 Hz supply is', null, 'Ns = 120f/P = 120 × 50/6 = 1000 rpm.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '750 rpm', false, 1), ('B', '3000 rpm', false, 2), ('C', '1500 rpm', false, 3), ('D', '1000 rpm', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When a squirrel-cage induction motor is started with a star-delta starter, its starting line current is reduced to about what fraction of the direct-on-line starting current?', null, 'In star each phase gets V/√3, so phase current falls by √3; and the line current in star equals the phase current while in delta it is √3 times the phase current - overall 1/3 (starting torque also falls to 1/3).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Two-thirds', false, 1), ('B', 'One-third', true, 2), ('C', 'One-half', false, 3), ('D', '1/√3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A dc series motor should never be started without a mechanical load because', null, 'In a series motor the flux depends on the load current; at no load the flux is very small and the speed (N ∝ Eb/Φ) races to a dangerous value.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'its speed rises to a dangerously high value', true, 1), ('B', 'its field winding is open-circuited', false, 2), ('C', 'it cannot produce any starting torque', false, 3), ('D', 'it draws no current', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main purpose of the damper (amortisseur) winding on the rotor poles of a synchronous machine is to', null, 'Currents induced in the damper bars whenever the rotor departs from synchronous speed produce a torque that opposes the oscillation, damping hunting; they also help a synchronous motor start.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'reduce the eddy-current loss in the stator', false, 1), ('B', 'improve the power factor of the load', false, 2), ('C', 'supply the field excitation', false, 3), ('D', 'damp out hunting (rotor oscillations)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The voltage regulation of a transformer can be zero or negative when the load is', null, 'Regulation ≈ (IR cos φ ∓ IX sin φ)/V; with a leading load the IX sin φ term is subtracted, so the secondary voltage can rise on load (zero or negative regulation).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'at a lagging power factor', false, 1), ('B', 'at unity power factor', false, 2), ('C', 'zero (no load)', false, 3), ('D', 'at a leading power factor', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In an alternator supplying a purely inductive (zero power factor lagging) load, the effect of armature reaction on the main field is', null, 'At zero pf lagging the armature mmf is directly opposite the field mmf, weakening the field, so the terminal voltage falls.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'purely cross-magnetising', false, 1), ('B', 'magnetising', false, 2), ('C', 'demagnetising', true, 3), ('D', 'zero', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common type of fault on overhead transmission lines is the', null, 'Single line-to-ground faults (lightning flashover, tree contact, insulator failure) make up the large majority (about 70-80%) of line faults.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'double line-to-ground fault', false, 1), ('B', 'single line-to-ground fault', true, 2), ('C', 'line-to-line fault', false, 3), ('D', 'three-phase symmetrical fault', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In an ACSR conductor used on overhead lines, the steel core is provided mainly to', null, 'ACSR = aluminium conductor steel reinforced: the aluminium strands carry the current and the galvanised steel core gives the tensile strength for long spans with less sag.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'reduce corona loss', false, 1), ('B', 'carry most of the load current', false, 2), ('C', 'improve the power factor of the line', false, 3), ('D', 'give mechanical (tensile) strength so that longer spans are possible', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The range of a moving-coil ammeter is extended by connecting a', null, 'The low-resistance shunt carries most of the current, so only a small known fraction passes through the meter coil; a series multiplier is used to extend a voltmeter.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'high resistance in parallel with the meter', false, 1), ('B', 'capacitor in series with the meter', false, 2), ('C', 'low resistance (shunt) in parallel with the meter', true, 3), ('D', 'high resistance in series with the meter', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the two-wattmeter method of measuring power in a balanced three-phase load, one wattmeter reads zero. The power factor of the load is', null, 'W1 = VI cos(30° + φ) = 0 when φ = 60°, so the power factor is cos 60° = 0.5.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'zero', false, 1), ('B', '0.5', true, 2), ('C', '0.866', false, 3), ('D', 'unity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Series (current-limiting) reactors are installed in power systems mainly to', null, 'A series reactor adds reactance in the fault path, so fault currents and the breaking duty of circuit breakers are kept within their ratings.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'limit the short-circuit current', true, 1), ('B', 'reduce the Ferranti effect', false, 2), ('C', 'improve the power factor', false, 3), ('D', 'increase the transmission voltage', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A sinusoidal voltage has a peak value of 325 V. Its rms value is about', null, 'Vrms = Vm/√2 = 325/1.414 ≈ 230 V.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '325 V', false, 1), ('B', '460 V', false, 2), ('C', '230 V', true, 3), ('D', '207 V', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A series RLC circuit has L = 10 mH and C = 10 μF. Its resonant frequency is about', null, 'f0 = 1/(2π√(LC)) = 1/(2π√(10⁻² × 10⁻⁵)) = 1/(2π × 3.16 × 10⁻⁴) ≈ 503 Hz.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3162 Hz', false, 1), ('B', '503 Hz', true, 2), ('C', '159 Hz', false, 3), ('D', '1592 Hz', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 100 μF capacitor is charged through a 10 kΩ resistor. The time constant of the circuit is', null, 'τ = RC = 10 × 10³ × 100 × 10⁻⁶ = 1 s.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10 s', false, 1), ('B', '1 s', true, 2), ('C', '0.1 s', false, 3), ('D', '1 ms', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For a single-phase full-wave bridge rectifier with a resistive load, the average output voltage is (Vm = peak ac voltage)', null, 'Full-wave rectification gives Vdc = 2Vm/π ≈ 0.637 Vm.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N15', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2Vm/π', true, 1), ('B', 'Vm/π', false, 2), ('C', 'Vm/√2', false, 3), ('D', 'Vm', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An ideal buck (step-down) dc-dc converter operating in continuous conduction has an input of 50 V and a duty ratio of 0.4. Its output voltage is', null, 'Vo = D × Vin = 0.4 × 50 = 20 V.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N16', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '30 V', false, 1), ('B', '125 V', false, 2), ('C', '20 V', true, 3), ('D', '83.3 V', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The base impedance of a system with a base of 100 MVA and 220 kV (line) is', null, 'Zbase = kV²/MVA = 220²/100 = 484 Ω.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N17', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '484 Ω', true, 1), ('B', '220 Ω', false, 2), ('C', '48.4 Ω', false, 3), ('D', '2.2 Ω', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'SF6 gas is widely used in high-voltage circuit breakers because it', null, 'SF6 is electronegative: it captures free electrons, giving high dielectric strength and rapid recovery after current zero. (It is, however, a very strong greenhouse gas.)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N18', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'has high dielectric strength and excellent arc-quenching properties', true, 1), ('B', 'has a low boiling point and burns easily', false, 2), ('C', 'is cheap and harmless to the climate', false, 3), ('D', 'is a good conductor of electricity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
You are working as an electrical engineer on a hydropower project. Answer the following questions on the generating station and on a fault study.

1. Draw a single line diagram of the electrical system of a hydropower generating station, from the generator to the outgoing transmission line, including the station auxiliary (service) supply. Name each item and state its function. (15 marks)', 'Single line diagram (described): each generator unit (e.g. 11 kV) → generator CTs and PTs → generator circuit breaker → step-up (generator) transformer (e.g. 11/220 kV) with a surge arrester on the HV side → switchyard isolator → busbar (single or double, possibly with a bus coupler) → line bay (isolator, circuit breaker, CT, CVT, line isolator with earth switch, lightning arrester, wave trap) → outgoing transmission line. A unit auxiliary transformer is tapped from the generator bus (11 kV/415 V) and a station service transformer from the switchyard or local supply; both feed the LV auxiliary switchboard; a DC battery bank and a diesel generator give supply for control and black start.
Functions: generator - converts mechanical to electrical energy; excitation/AVR - supplies field current and holds voltage; neutral earthing resistor/transformer - limits earth-fault current; CTs/PTs - step down current and voltage for metering and protection relays; generator circuit breaker - connects/disconnects the unit and clears faults; step-up transformer - raises voltage for economical transmission; circuit breakers - make and break load and fault currents automatically on relay signals; isolators - provide visible isolation for maintenance (operated off load); earth switches - earth isolated equipment for safety; busbars - collect and distribute power between bays; lightning/surge arresters - divert overvoltages to earth; CVT and wave trap - voltage measurement and power-line carrier communication; auxiliary/station transformers, battery and diesel generator - supply the plant''s own pumps, cooling, lighting, controls and black start.', null, '[{"point": "Generator with excitation system/AVR, neutral earthing (resistor or transformer) and generator protection CTs/PTs", "marks": 3}, {"point": "Generator circuit breaker (or isolator) and the generator step-up transformer (e.g. 11/132 or 11/220 kV), with surge arresters", "marks": 3}, {"point": "Switchyard: busbars (single/double bus), line circuit breakers, isolators and earth switches, CTs and CVTs/PTs, lightning arresters, wave trap", "marks": 4}, {"point": "Outgoing transmission line(s); unit auxiliary/station service transformer to LV switchboard, DC battery system and diesel generator for black start", "marks": 3}, {"point": "Neat, correctly drawn single line diagram with standard symbols and a one-line function for each item", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-ee2012-case1', 1, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
You are given the work to design, prepare the electrical drawings and make the cost estimate of a building by your office. In relation to the electrical design, answer the following.

5. Your office also asks you to design a small single-phase, shell-type transformer for the building: 1 kVA, 230/115 V, 50 Hz. Take: emf per turn Et = 1.0 V; maximum flux density 1.0 Wb/m²; stacking factor of the core 0.9; current density 2.5 A/mm² in both windings; window space factor 0.3; central limb of square cross-section; window of the core 3 cm wide and 9 cm high. Calculate: (i) the maximum flux in the core [2 marks]; (ii) the net iron area and the gross core area [3 marks]; (iii) the width of the central limb [2 marks]; (iv) the primary and secondary currents [3 marks]. (10 marks)', '(i) From Et = 4.44 f Φm: Φm = 1.0/(4.44 × 50) = 1/222 = 4.50 × 10⁻³ Wb (4.5 mWb).
(ii) Net iron area Ai = Φm/Bm = 4.50 × 10⁻³/1.0 = 4.50 × 10⁻³ m² = 45.0 cm². Gross core area = Ai/stacking factor = 45.0/0.9 = 50.0 cm² (the insulation between laminations takes the rest).
(iii) The central limb has a square cross-section, so its width = √50.0 ≈ 7.07 cm (the stack depth is also about 7.07 cm).
(iv) Primary current I1 = 1000/230 = 4.35 A; secondary current I2 = 1000/115 = 8.70 A.', null, '[{"point": "(i) Φm = Et/(4.44f) = 1.0/(4.44 × 50) ≈ 4.5 mWb", "marks": 2}, {"point": "(ii) Net iron area Ai = Φm/Bm = 4.5 × 10⁻³ m² = 45 cm²; gross area = 45/0.9 = 50 cm²", "marks": 3}, {"point": "(iii) Square limb: width = √50 ≈ 7.07 cm", "marks": 2}, {"point": "(iv) I1 = 1000/230 ≈ 4.35 A; I2 = 1000/115 ≈ 8.70 A", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-ee2012-case2', 5, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
You are given the work to design, prepare the electrical drawings and make the cost estimate of a building by your office. In relation to the electrical design, answer the following.

6. Your office also asks you to design a small single-phase, shell-type transformer for the building: 1 kVA, 230/115 V, 50 Hz. Take: emf per turn Et = 1.0 V; maximum flux density 1.0 Wb/m²; stacking factor of the core 0.9; current density 2.5 A/mm² in both windings; window space factor 0.3; central limb of square cross-section; window of the core 3 cm wide and 9 cm high. Calculate: (i) the cross-sectional areas of the primary and secondary conductors [3 marks]; (ii) the numbers of primary and secondary turns [3 marks]; (iii) the copper area of each winding in the window [4 marks]. (10 marks)', '(i) Conductor area = current/current density. Primary: a1 = 4.35/2.5 = 1.74 mm². Secondary: a2 = 8.70/2.5 = 3.48 mm². (Standard wire sizes just above these would be chosen.)
(ii) Turns = voltage/emf per turn. Primary T1 = 230/1.0 = 230 turns; secondary T2 = 115/1.0 = 115 turns (ratio 2 : 1).
(iii) In a shell-type transformer the coils are on the central limb and each window holds one side of every turn of both windings. Copper area of the primary in the window = T1 × a1 = 230 × 1.74 = 400 mm²; of the secondary = T2 × a2 = 115 × 3.48 = 400 mm² (the ampere-turns are equal, so with equal current density the copper areas are equal). Total copper area = 800 mm² = 8.0 cm².', null, '[{"point": "(i) a1 = 4.35/2.5 ≈ 1.74 mm²; a2 = 8.70/2.5 ≈ 3.48 mm²", "marks": 3}, {"point": "(ii) T1 = 230/1.0 = 230 turns; T2 = 115/1.0 = 115 turns", "marks": 3}, {"point": "(iii) Primary copper = 230 × 1.74 ≈ 400 mm²; secondary copper = 115 × 3.48 ≈ 400 mm² (equal, as expected); total ≈ 800 mm²", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-ee2012-case2', 6, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
You are given the work to design, prepare the electrical drawings and make the cost estimate of a building by your office. In relation to the electrical design, answer the following.

7. Your office also asks you to design a small single-phase, shell-type transformer for the building: 1 kVA, 230/115 V, 50 Hz. Take: emf per turn Et = 1.0 V; maximum flux density 1.0 Wb/m²; stacking factor of the core 0.9; current density 2.5 A/mm² in both windings; window space factor 0.3; central limb of square cross-section; window of the core 3 cm wide and 9 cm high. (i) Calculate the total window area required [4 marks]; (ii) State whether the window provided is enough, and why [3 marks]; (iii) Why is the core built from thin laminations of silicon steel? [3 marks] (10 marks)', '(i) Total copper area in the window = 400 + 400 = 800 mm² = 8.0 cm². Window space factor = copper area/window area, so the window area needed = 8.0/0.3 = 26.7 cm².
(ii) The window provided is 3 cm × 9 cm = 27 cm², which is (just) more than the 26.7 cm² needed, so the windings fit. The margin is very small: if the next standard wire sizes are larger than the calculated areas or the insulation is thicker, the window would have to be made slightly bigger (or the current density raised a little).
(iii) Silicon steel has high permeability and a narrow hysteresis loop, so the magnetising current and hysteresis loss are low, and the silicon raises the resistivity, which reduces eddy currents. Building the core from thin laminations (about 0.35-0.5 mm) insulated from each other breaks up the paths of the eddy currents; the eddy-current loss is proportional to the square of the lamination thickness, so it becomes small and the core runs cooler and more efficiently.', null, '[{"point": "(i) Total copper area 800 mm² (8 cm²); window area required = copper area/window space factor = 8/0.3 ≈ 26.7 cm²", "marks": 4}, {"point": "(ii) Window provided = 3 × 9 = 27 cm² ≥ 26.7 cm², so it is just enough (very small margin - little room for insulation tolerance or larger standard wire)", "marks": 3}, {"point": "(iii) Silicon steel: high permeability, low hysteresis loss, higher resistivity; thin insulated laminations: break eddy-current paths, so eddy-current loss (∝ t²) is small", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-ee2012-case2', 7, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q7';
commit;

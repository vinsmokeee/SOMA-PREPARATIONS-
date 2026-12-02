-- ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'mechanical-engineering', 'Mechanical Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'mechanical-engineering') is null then raise exception 'unknown specialisation mechanical-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A pipe carrying a fluid of density ρ = 800 kg/m³ narrows from 100 mm diameter at end A to 50 mm diameter at end B. If the fluid is pumped in at end A with an average velocity of 0.5 m/s, it will come out at end B with an average velocity of ________ if there is no accumulation.', null, 'Continuity: A₁V₁ = A₂V₂, so V₂ = V₁ (D₁/D₂)² = 0.5 x (100/50)² = 2 m/s (density does not change the answer for an incompressible fluid).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2 m/s', true, 1), ('B', '3 m/s', false, 2), ('C', '4 m/s', false, 3), ('D', '1 m/s', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The castings produced by forcing molten metal under pressure into a permanent metal mould is known as:', null, 'Die casting forces molten metal under pressure into a permanent metal mould (die); permanent mould casting fills the mould by gravity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Permanent mould casting', false, 1), ('B', 'Die casting', true, 2), ('C', 'Centrifugal casting', false, 3), ('D', 'Slush casting', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The diagram shows the pressure vs flow capacity graph of a relief valve in a hydraulic control system. What is "X"?', null, 'Pressure override is the difference between the full-flow pressure and the cracking pressure of a relief valve.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), '/papers/me/tech3-mechanical-2018-relief-valve.png')
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pressure drop', false, 1), ('B', 'Flow pressure', false, 2), ('C', 'Pressure override', true, 3), ('D', 'Actuation pressure', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '__________ are most commonly used for pneumatic control applications.', null, 'Pneumatic control systems mostly use positive displacement compressors (reciprocating, rotary screw/ vane) - modest flow at the required pressure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Centrifugal compressors', false, 1), ('B', 'Negative displacement compressors', false, 2), ('C', 'Turbo compressors', false, 3), ('D', 'Positive displacement compressors', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When there is a variation of load, engine speed is maintained within specified limits by:', null, 'A governor controls the fuel supply to keep the mean speed within limits as the load changes (a flywheel only limits speed fluctuation within a cycle).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Clutch', false, 1), ('B', 'Governor', true, 2), ('C', 'Dynamometer', false, 3), ('D', 'Flywheel', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An electrochemical energy converter that converts the chemical energy of a fuel directly into DC electricity is called:', null, 'A fuel cell converts the chemical energy of a fuel (e.g. hydrogen) directly into DC electricity by electrochemical reactions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Combustion Engine', false, 1), ('B', 'Fuel Generator', false, 2), ('C', 'DC Generator', false, 3), ('D', 'Fuel Cell', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The factor of safety for ductile materials is based on:', null, 'Ductile materials fail by yielding, so the factor of safety is based on the yield strength (ultimate strength for brittle materials).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Yield strength', true, 1), ('B', 'Ultimate strength', false, 2), ('C', 'Tensile strength', false, 3), ('D', 'Compressive strength', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ratio of power produced by the turbine runner to the power supplied by water at the turbine inlet is called:', null, 'Hydraulic efficiency = power developed by the runner / power supplied by the water at the inlet.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hydraulic efficiency', true, 1), ('B', 'Mechanical efficiency', false, 2), ('C', 'Overall efficiency', false, 3), ('D', 'Volumetric efficiency', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In maintenance engineering, MTTR stands for:', null, 'MTTR = Mean Time To Repair (average time to restore a failed item); MTBF = mean time between failures.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Minimum Time To Repair', false, 1), ('B', 'Mean Time To Repair', true, 2), ('C', 'Maximum Time To Repair', false, 3), ('D', 'Moderate Time To Repair', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The specific weight of one litre of a liquid weighing 7 Newton is:', null, 'Specific weight = weight/ volume = 7 N/ 0.001 m³ = 7000 N/m³.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '700 N/m³', false, 1), ('B', '7000 kg/m³', false, 2), ('C', '7000 N/m³', true, 3), ('D', '700 kg/m³', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The pressure relative to the atmosphere, as indicated by most instruments, is called:', null, 'Most gauges read pressure relative to atmospheric pressure: gauge pressure (absolute = gauge + atmospheric).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Atmospheric pressure', false, 1), ('B', 'Vacuum pressure', false, 2), ('C', 'Gauge pressure', true, 3), ('D', 'Absolute pressure', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As per the law of gravitation, the force of attraction between two bodies of masses 1 kg each separated by a distance of 1 m is:', null, 'F = G m₁m₂/r² = 6.67 x 10⁻¹¹ x 1 x 1/1² = 6.67 x 10⁻¹¹ N.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '66.70 x 10¹¹ N', false, 1), ('B', '6.67 x 10⁻¹¹ N', true, 2), ('C', '66.70 x 10⁻¹¹ N', false, 3), ('D', '6.67 x 10¹¹ N', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The crankshaft in an internal combustion engine:', null, 'The crankshaft (with the connecting rod) converts the reciprocating motion of the piston into rotary motion (and the reverse in compressors).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'converts reciprocating motion of the piston into rotary motion and vice versa.', true, 1), ('B', 'is manufactured by TIG welding.', false, 2), ('C', 'is a disc which reciprocates in a cylinder.', false, 3), ('D', 'is used to retain the working fluid and to guide the piston.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The heating and expanding of a gas is called', null, 'Heating and expanding a gas changes its state: a thermodynamic process (a series of processes returning to the start is a cycle).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'thermodynamic law', false, 1), ('B', 'thermodynamic process', true, 2), ('C', 'thermodynamic cycle', false, 3), ('D', 'thermodynamic system', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '_____________ is most commonly used in nuclear power plants:', null, 'Nuclear power plants use controlled nuclear fission (of U-235/ Pu-239); fusion is not yet used commercially.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nuclear fusion reaction', false, 1), ('B', 'Nuclear transmutation', false, 2), ('C', 'Nuclear decay', false, 3), ('D', 'Nuclear fission reaction', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The magnitude of a vector quantity is:', null, 'A · â = |A| |â| cos 0 = |A|, the magnitude; A · A = |A|² and A x A = 0.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The dot product of the vector with unit vector along itself.', true, 1), ('B', 'The dot product of the vector with itself.', false, 2), ('C', 'The cross product of the vector with unit vector along itself.', false, 3), ('D', 'The cross product of the vector with itself.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The resistance per unit area offered by a body against deformation is known as:', null, 'Stress = internal resisting force per unit area against deformation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Strain', false, 1), ('B', 'Stress', true, 2), ('C', 'Elasticity', false, 3), ('D', 'Elongation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'ASTM stands for:', null, 'ASTM = American Society for Testing and Materials (now ASTM International).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'American Society of Testing and Materials', true, 1), ('B', 'Australian Standards for Testing and Materials', false, 2), ('C', 'Australian Society of Testing and Materials', false, 3), ('D', 'American Standards for Testing and Materials', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common type of nuclear reactor used in the world is:', null, 'The pressurised water reactor (PWR) is the most common type - roughly two-thirds of the world''s power reactors.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pressurised heavy water reactor', false, 1), ('B', 'Gas-cooled reactor', false, 2), ('C', 'Pressurised water reactor', true, 3), ('D', 'Boiling water reactor', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A wrought iron bar 50 mm in diameter and 2.5 m long transmits a shock energy of 100 N-m. Find the maximum instantaneous stress and the elongation. Take E = 200 GN/m². (5 marks)', 'Given: d = 50 mm = 0.05 m, L = 2.5 m, shock (strain) energy U = 100 N-m, E = 200 GN/m² = 200 x 10⁹ N/m².
Area A = π/4 x 0.05² = 1.963 x 10⁻³ m²; volume V = A x L = 1.963 x 10⁻³ x 2.5 = 4.909 x 10⁻³ m³.
The energy is stored in the bar as strain energy: U = (σ²/2E) x V.
So σ² = 2 E U/ V = (2 x 200 x 10⁹ x 100)/ (4.909 x 10⁻³) = 8.149 x 10¹⁵, and σ = 90.3 x 10⁶ N/m².
Maximum instantaneous stress ≈ 90.3 MN/m² (90.3 N/mm²).
Elongation δ = σ L/E = (90.3 x 10⁶ x 2.5)/ (200 x 10⁹) = 1.128 x 10⁻³ m ≈ 1.13 mm.
(Check: U = ½ x P x δ = ½ x σA x δ = ½ x 90.3 x 10⁶ x 1.963 x 10⁻³ x 1.128 x 10⁻³ ≈ 100 N-m.)', null, '[{"point": "Strain energy stored U = (σ²/2E) x A x L", "marks": 1}, {"point": "A = π/4 x 0.05² = 1.963 x 10⁻³ m²; volume A L = 4.909 x 10⁻³ m³", "marks": 1}, {"point": "σ = √(2 E U/(A L)) = √(2 x 200 x 10⁹ x 100/ 4.909 x 10⁻³) = 90.3 x 10⁶ N/m² ≈ 90.3 MN/m²", "marks": 1.5}, {"point": "Elongation δ = σ L/E = 90.3 x 10⁶ x 2.5/ 200 x 10⁹ = 1.13 x 10⁻³ m ≈ 1.13 mm", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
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
  values ('ME', 'short_answer', 'A gas expands from pressure p₁ to pressure p₂ = p₁/10. If the process of expansion is isothermal, the volume at the end of expansion is 0.55 m³. If the process of expansion is adiabatic, estimate the volume at the end of expansion. Take γ = 1.4. (5 marks)', 'Isothermal expansion (pV = constant): p₁V₁ = p₂V₂, with p₂ = p₁/10 and V₂ = 0.55 m³.
So the initial volume V₁ = p₂V₂/p₁ = 0.55/10 = 0.055 m³.
Adiabatic expansion from the same initial state (pV^γ = constant): p₁V₁^γ = p₂V₂''^γ.
V₂'' = V₁ x (p₁/p₂)^(1/γ) = 0.055 x 10^(1/1.4) = 0.055 x 10^0.714 = 0.055 x 5.18 = 0.285 m³.
The volume at the end of adiabatic expansion is about 0.285 m³ - smaller than after isothermal expansion, because the gas cools as it expands adiabatically.', null, '[{"point": "Isothermal: p₁V₁ = p₂V₂ → V₁ = V₂ p₂/p₁ = 0.55/10 = 0.055 m³ (initial volume)", "marks": 2}, {"point": "Adiabatic: p₁V₁^γ = p₂V₂^γ → V₂ = V₁ (p₁/p₂)^(1/γ)", "marks": 1}, {"point": "V₂ = 0.055 x 10^(1/1.4) = 0.055 x 5.18 = 0.285 m³", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following.

a) Define thick and thin cylinders. Give at least one example each. (2.5 marks)', 'a) A thin cylinder is one whose wall thickness is small compared with its internal diameter - usually t less than about 1/20 of the diameter (d/t > 20). The hoop and longitudinal stresses can be taken as uniform through the thickness (σh = pd/2t, σl = pd/4t). Examples: boiler shells, air receivers, LPG and gas cylinders, water pipes and tanks.
A thick cylinder has a wall thickness greater than about 1/20 of the diameter (d/t < 20); the stresses vary across the wall and are found by Lamé''s equations, the hoop stress being greatest at the inner surface. Examples: hydraulic press and accumulator cylinders, gun barrels, high-pressure pipes and vessels, cylinders of IC engines.', null, '[{"point": "Thin cylinder: wall thickness small compared with diameter (t < d/20, or d/t > 20); hoop stress taken as uniform across the wall - e.g. boiler shells, LPG cylinders, pipes at low pressure", "marks": 1.25}, {"point": "Thick cylinder: t > d/20 (d/t < 20); stress varies across the wall (Lamé''s equations) - e.g. hydraulic press cylinders, gun barrels, high-pressure pipes, IC engine cylinders", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2018-s3', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following.

b) State three issues of concern in the debate against nuclear power plants. (2.5 marks)', 'b) Issues raised against nuclear power plants (any three):
1. Radioactive waste - spent fuel stays dangerous for thousands of years; safe long-term storage and disposal is unsolved in most countries.
2. Safety and accident risk - severe accidents such as Chernobyl (1986) and Fukushima (2011) release radiation, force evacuation and contaminate land.
3. Proliferation and security - enrichment and reprocessing can supply material for nuclear weapons; plants are possible targets for terrorism.
4. Economics - very high capital cost, long construction times, cost overruns and expensive decommissioning.
5. Environmental and health effects of uranium mining, thermal pollution of rivers, and public opposition in siting.', null, '[{"point": "Any three: radioactive waste - long-lived, storage and disposal; risk of serious accidents (Chernobyl, Fukushima) and radiation release; nuclear weapons proliferation and security/ terrorism; high capital cost, long construction, decommissioning cost; uranium mining impacts; thermal pollution and siting", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2018-s3', 2, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A welded platform top is made of 20 mm steel plates requiring 10 joints of 1 metre length each. The welding is done from one side only using a semi-automatic submerged arc welding set with 4 S.W.G. electrodes. The labour charges are Nu 150 per hour. The length of electrode required per metre run is 2.5 metres and it costs Nu 25 per metre. Power consumption is 6 kWh per metre of weld and power costs Nu 2 per kWh. The time required to weld 1 metre length is 20 minutes. Calculate the total cost of welding, considering the following:
(i) overhead charges = Nu 5 per hour;
(ii) loss of electrode due to spatter and vaporisation = 5%;
(iii) fatigue allowance for labour charges = 30%. (5 marks)', 'Total length of weld = 10 joints x 1 m = 10 m.
Welding time = 10 x 20 = 200 minutes = 3.333 h. With a 30% fatigue allowance, time charged = 3.333 x 1.30 = 4.333 h.
Labour cost = 4.333 x 150 = Nu 650.00.
Overhead charges = 4.333 x 5 = Nu 21.67.
Electrode: 2.5 m per metre x 10 m = 25 m deposited; allowing 5% loss, electrode used = 25/0.95 = 26.32 m; cost = 26.32 x 25 = Nu 657.89.
Power: 6 kWh/m x 10 m = 60 kWh; cost = 60 x 2 = Nu 120.00.
Total cost of welding = 650.00 + 21.67 + 657.89 + 120.00 = Nu 1449.56 (about Nu 1450).
(If the 5% loss is taken as 25 x 1.05 = 26.25 m, the electrode costs Nu 656.25 and the total is Nu 1447.92; if the overhead is charged on the actual 3.33 h only, it is Nu 16.67 - either method shown clearly should be accepted.)', null, '[{"point": "Total weld length 10 m; time 10 x 20 = 200 min = 3.33 h; with 30% fatigue allowance 3.33 x 1.3 = 4.33 h", "marks": 1}, {"point": "Labour 4.33 x 150 = Nu 650; overhead 4.33 x 5 = Nu 21.67", "marks": 1.5}, {"point": "Electrode 10 x 2.5 = 25 m; with 5% loss 25/0.95 = 26.32 m x Nu 25 = Nu 657.89 (Nu 656.25 if 25 x 1.05)", "marks": 1.5}, {"point": "Power 6 x 10 = 60 kWh x Nu 2 = Nu 120; total ≈ Nu 1449.56 (≈ Nu 1447.92 with 25 x 1.05)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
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
  values ('ME', 'passage', 'Case I
Machine design deals with creation of new and better machines and improvement of the existing ones. New and better machines are expected to be more economical in the overall cost of production and operation. Therefore, engineers need to consider numerous factors while designing any machines and mechanical systems. In this context, describe the following in detail.

1. Classification of machine design. (10 marks)', 'Machine design may be classified by the amount of novelty:
1. Adaptive design - the designer adapts an existing design to a new use with only minor changes (e.g. a larger version of a pump). Most industrial design is of this kind and needs mainly ordinary technical training.
2. Development (variant) design - an existing design is the starting point, but new ideas, materials or manufacturing methods are introduced so that the final product may differ considerably from the original (e.g. a new model of an engine).
3. New (original) design - a completely new machine or mechanism is created, which needs research, creativity, wide technical knowledge and testing (e.g. the first electric vehicle drive unit of its kind).
By the method used, design may be:
- Rational design - based on mathematical formulae of mechanics and strength of materials.
- Empirical design - based on empirical formulae, experience and practice.
- Industrial design - based on the production facilities and methods of a particular industry.
- Optimum design - the best design for a chosen criterion (minimum cost, weight).
- System design (a complete system of several elements) and element design (a single component).
- Computer-aided design - using CAD/ CAE software for modelling, analysis and drawing.', null, '[{"point": "Adaptive design - existing design adapted with minor changes (most common)", "marks": 2.5}, {"point": "Development (variant) design - existing design developed considerably, new materials/ methods, final product quite different", "marks": 2.5}, {"point": "New (original) design - entirely new machine; needs research, creativity, technical ability", "marks": 2.5}, {"point": "Classification by method: rational, empirical, industrial (production-based) design; also optimum, system, element, computer-aided design", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2018-case1', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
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
  values ('ME', 'passage', 'Case I
Machine design deals with creation of new and better machines and improvement of the existing ones. New and better machines are expected to be more economical in the overall cost of production and operation. Therefore, engineers need to consider numerous factors while designing any machines and mechanical systems. In this context, describe the following in detail.

2. Different phases of design. (10 marks)', 'The design process passes through these phases (with feedback and iteration between them):
1. Recognition of need - a need or problem is identified (from market, users or the organisation).
2. Definition of the problem and specifications - function, performance, size, cost, life, safety, standards and operating conditions are stated.
3. Synthesis (conceptual design) - possible mechanisms and arrangements are generated; the most suitable one is selected and a preliminary layout made.
4. Analysis of forces - forces on each element and the energy transmitted are found.
5. Selection of materials - for each element, considering strength, stiffness, wear, cost, availability.
6. Design of elements - sizes are fixed from stresses, deflection, wear and stability, with a suitable factor of safety and standard sizes.
7. Modification - the design is adjusted for manufacturing, assembly and cost.
8. Detailed drawings - assembly and part drawings with dimensions, tolerances, surface finish and material specifications; bill of materials.
9. Production, prototype testing and evaluation - the prototype is built and tested; results feed back to improve the design before mass production.', null, '[{"point": "Recognition of need and definition of the problem/ specifications", "marks": 2}, {"point": "Synthesis/ conceptual design - generating alternative mechanisms and selecting one; preliminary layout", "marks": 2}, {"point": "Analysis of forces, selection of materials, design of elements (size, stresses, deflection), modification", "marks": 3}, {"point": "Detailed drawings (assembly and part drawings, tolerances), production, prototype testing and evaluation, feedback/ iteration", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2018-case1', 2, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Machine design deals with creation of new and better machines and improvement of the existing ones. New and better machines are expected to be more economical in the overall cost of production and operation. Therefore, engineers need to consider numerous factors while designing any machines and mechanical systems. In this context, describe the following in detail.

3. General procedures in machine design. (10 marks)', 'The general procedure for designing a machine or machine element is:
1. Recognise the need and prepare a complete statement of the problem - purpose, capacity, speed, life, space, cost.
2. Select the possible mechanism(s) that give the desired motion and choose the best; draw a general layout sketch.
3. Analyse the forces - determine the forces acting on each member and the energy transmitted (static, dynamic, impact, fatigue loading).
4. Select the materials best suited to each member (strength, stiffness, wear and corrosion resistance, cost, availability).
5. Determine the size of each member from the permissible stresses (with a factor of safety), deflection, rigidity and wear; take standard sizes where possible.
6. Modify the design to suit manufacturing facilities, assembly, maintenance and cost, using past experience.
7. Prepare detailed drawings of components and the assembly, with dimensions, tolerances, fits, surface finish and a bill of materials.
8. Production and inspection of the component/ machine, followed by testing of a prototype and improvement.', null, '[{"point": "Prepare a statement of the problem/ specification; select the possible mechanism and draw a layout (sketch)", "marks": 2.5}, {"point": "Determine the forces acting on each element; select the material for each element", "marks": 2.5}, {"point": "Determine the sizes of elements from stresses, deflection, using standard sizes and factor of safety; modify for manufacture", "marks": 2.5}, {"point": "Make detailed drawings (part and assembly, tolerances, specifications); production and inspection", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2018-case1', 3, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Machine design deals with creation of new and better machines and improvement of the existing ones. New and better machines are expected to be more economical in the overall cost of production and operation. Therefore, engineers need to consider numerous factors while designing any machines and mechanical systems. In this context, describe the following in detail.

4. New and emerging practices in machine design. (10 marks)', '1. Computer-aided design and engineering (CAD/ CAE) - 3D solid modelling, finite element analysis (stress, vibration, fatigue), computational fluid dynamics and multibody dynamics allow virtual testing before building prototypes; simulation-driven design.
2. Digital twins - a virtual model of the machine fed with sensor data to predict performance and maintenance needs.
3. Optimisation, topology and generative design - software finds the lightest, strongest shapes; often combined with additive manufacturing (3D printing), which allows complex parts and rapid prototyping.
4. New materials - composites, high-strength steels, aluminium and titanium alloys, engineering plastics and smart materials for lighter, more efficient machines.
5. Concurrent engineering and design for manufacture and assembly (DFM/ DFA) - design, production, quality and purchase teams work together from the start to cut cost and time to market.
6. Design for reliability, maintainability, safety and ergonomics; robust design (Taguchi methods), FMEA, and quality function deployment.
7. Sustainable (eco) design - life-cycle assessment, energy efficiency, design for disassembly and recycling, low-emission products.
8. Mechatronics and smart machines - sensors, controllers, IoT connectivity and automation built into mechanical systems.
9. Product lifecycle management (PLM) and cloud-based collaboration tools for managing designs and changes.', null, '[{"point": "Computer-aided design and engineering - 3D CAD, FEA, CFD, multibody simulation; simulation-driven design, digital twins", "marks": 2.5}, {"point": "Optimisation - topology/ generative design, design for additive manufacturing (3D printing), lightweighting with new materials and composites", "marks": 2.5}, {"point": "Concurrent engineering/ DFM, DFA, DFMA; design for reliability, maintainability, ergonomics; rapid prototyping", "marks": 2.5}, {"point": "Sustainable/ eco-design (life-cycle assessment, recyclability, energy efficiency); mechatronics/ smart machines with sensors and IoT; robust design (Taguchi), PLM", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2018-case1', 4, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Machine design deals with creation of new and better machines and improvement of the existing ones. New and better machines are expected to be more economical in the overall cost of production and operation. Therefore, engineers need to consider numerous factors while designing any machines and mechanical systems. In this context, describe the following in detail.

5. Responsibilities of a professional mechanical design engineer. (10 marks)', 'A professional mechanical design engineer is responsible for:
1. Safety - protecting the health and safety of users, workers and the public: adequate factors of safety, guards, fail-safe features, risk assessment (FMEA), compliance with codes and standards.
2. Function and quality - designs that meet the specification, perform reliably over their intended life and are fit for purpose.
3. Economy - designs that are economical to produce, operate and maintain; use of standard parts and available manufacturing methods.
4. Environment and sustainability - efficient use of energy and materials, low emissions, recyclability and safe disposal.
5. Legal and contractual compliance - regulations, product liability, intellectual property (patents), contract terms.
6. Professional ethics - honesty and integrity, working only within one''s competence, avoiding conflicts of interest, protecting confidential information, reporting hazards, and accepting accountability for one''s work.
7. Documentation and communication - clear drawings, calculations, manuals and records; communication with clients, production and maintenance staff; teamwork.
8. Continuous professional development - keeping up with new technology, materials, software and standards, and mentoring junior engineers.', null, '[{"point": "Safety of users and the public first - safe designs, factor of safety, codes and standards, risk assessment", "marks": 2.5}, {"point": "Functional, reliable, economical designs - meet specifications, cost, quality; consider manufacturing, maintenance", "marks": 2.5}, {"point": "Ethics and professionalism - honesty, competence, confidentiality, avoid conflicts of interest, accountability, keep records and documentation", "marks": 2.5}, {"point": "Environment and sustainability; legal compliance (product liability, IP); continuous learning; teamwork and communication with clients", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2018-case1', 5, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Maintenance of plant and equipment is one of the important responsibilities of mechanical engineers working in power plants. If you are appointed as the Head of Maintenance Department of a Hydroelectric Power Plant, how will you address the maintenance to optimise the operation of the plant? Present your proposal on how you will organise and carry out the much needed maintenance functions. You are expected to analyse different types of maintenance and maintenance strategies applicable for hydropower plants and discuss how they will be implemented so that the plant downtime is minimised and power generation is maximised.

1. How will you organise the maintenance department and its functions? (10 marks)', 'Organisation: as Head of Maintenance I would set up sections for (1) mechanical maintenance (turbines, governors, valves, cranes, cooling water, compressors), (2) electrical maintenance (generators, excitation, transformers, switchyard, protection), (3) control and instrumentation (SCADA, governors and sensors), and (4) civil and hydro-mechanical works (intake, desilting chambers, gates, penstock, tailrace), supported by a planning and scheduling cell, a well-equipped workshop and a stores/ spares section.
Functions: planning and scheduling of all maintenance; preventive and predictive maintenance; corrective (breakdown) repair; annual and capital overhauls; condition monitoring; spare-parts planning and inventory control; maintenance records and failure analysis; safety management (permit-to-work, lock-out/ tag-out, confined-space entry); and training of technicians.
Systems: a computerised maintenance management system (CMMS) holding the asset register, maintenance schedules, work orders, equipment history, spare-parts stock and key performance indicators (availability, forced outage rate, MTBF, MTTR, backlog). Maintenance outages are agreed in advance with operations and the load dispatch centre so they do not clash with peak generation.', null, '[{"point": "Organisation structure: head of maintenance; mechanical, electrical, control & instrumentation and civil/ hydro-mechanical sections; planning cell; workshop; stores", "marks": 3}, {"point": "Functions: planning and scheduling, execution (preventive, corrective, overhaul), condition monitoring, spare parts and inventory, records, safety (permit-to-work, lock-out/ tag-out), training", "marks": 4}, {"point": "Tools: computerised maintenance management system (CMMS) - asset register, work orders, history, KPIs; coordination with operations and the grid/ load dispatch", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2018-case2', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Maintenance of plant and equipment is one of the important responsibilities of mechanical engineers working in power plants. If you are appointed as the Head of Maintenance Department of a Hydroelectric Power Plant, how will you address the maintenance to optimise the operation of the plant? Present your proposal on how you will organise and carry out the much needed maintenance functions. You are expected to analyse different types of maintenance and maintenance strategies applicable for hydropower plants and discuss how they will be implemented so that the plant downtime is minimised and power generation is maximised.

2. Analyse the different types of maintenance applicable to a hydropower plant, with examples. (15 marks)', '1. Breakdown (corrective) maintenance - equipment is repaired after it fails. Simple and cheap to plan, but forced outages of a generating unit lose much revenue and may damage other parts; suitable only for non-critical, low-cost items (lighting, small pumps with standby).
2. Preventive (time-based) maintenance - work at fixed intervals: daily/ weekly inspections, lubrication, cleaning of cooling-water strainers and filters, checking guide-vane linkages, shaft seals and bearings, testing of protection relays, and annual and capital (major) overhauls of turbine-generator units. Reduces failures but may replace parts that are still good and needs planned outages.
3. Predictive (condition-based) maintenance - action is decided by monitoring: vibration and shaft-runout monitoring, bearing temperature trends, oil analysis (turbine and transformer oil, dissolved gas analysis), infrared thermography of electrical connections, partial-discharge and insulation tests of generators, air-gap monitoring, efficiency tests, and inspection of runners for cavitation and silt erosion. It prevents failures while using parts to their full life, but needs instruments, data and skilled staff.
4. Proactive/ design-out maintenance - root-cause analysis to remove repeated failures, e.g. hard (tungsten-carbide) coating of runners and guide vanes against sediment erosion, better desilting, improved seals.
5. Shutdown/ opportunistic maintenance - major work done when the plant is shut down anyway (e.g. low river flow in the dry season, or grid shutdowns).
6. Reliability-centred maintenance combines these types, choosing for each item the most suitable one according to its failure modes and consequences.
For hydropower, high sediment loads during the monsoon cause erosion of runners, labyrinths and guide vanes and cavitation adds damage, so condition monitoring plus planned overhauls in the low-flow season give the best result.', null, '[{"point": "Breakdown/ corrective maintenance - run to failure; only for non-critical, cheap items; unplanned outages costly", "marks": 3}, {"point": "Preventive (time-based) maintenance - routine inspections, lubrication, filter changes, bearing checks, annual and capital overhauls of units", "marks": 3}, {"point": "Predictive/ condition-based maintenance - vibration, bearing temperature, oil analysis, thermography, partial discharge of generators, air-gap, cavitation/ erosion inspection", "marks": 4}, {"point": "Others: proactive/ design-out (root cause, e.g. hard coating of runners against silt erosion), opportunistic maintenance during low-flow or grid shutdowns, shutdown/ capital maintenance, reliability-centred maintenance", "marks": 3}, {"point": "Benefits and limits of each, linked to hydropower (silt, cavitation, monsoon high flows)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2018-case2', 2, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Maintenance of plant and equipment is one of the important responsibilities of mechanical engineers working in power plants. If you are appointed as the Head of Maintenance Department of a Hydroelectric Power Plant, how will you address the maintenance to optimise the operation of the plant? Present your proposal on how you will organise and carry out the much needed maintenance functions. You are expected to analyse different types of maintenance and maintenance strategies applicable for hydropower plants and discuss how they will be implemented so that the plant downtime is minimised and power generation is maximised.

3. Discuss the maintenance strategies you would adopt for the plant. (10 marks)', '1. Reliability-centred maintenance (RCM): list all equipment, rank it by criticality (effect of failure on generation, safety and environment), study failure modes and effects (FMEA), and select the right task for each: condition monitoring for turbines, generators, transformers; time-based tasks for wear items; run-to-failure for non-critical items.
2. Condition-based/ predictive strategy for critical items using online monitoring (vibration, temperatures, partial discharge) linked to SCADA and the CMMS, so that work is planned before failure.
3. Total productive maintenance (TPM): operators take part in autonomous maintenance - daily cleaning, inspection, tightening and lubrication - with 5S housekeeping and small-group improvement; maintenance and operations share the goal of high availability.
4. Spares and inventory strategy: critical spares held on site (a spare runner and guide-vane set, bearings, seals, excitation and governor cards, transformer bushings), ABC/ VED analysis and minimum stock levels; agreements with original equipment manufacturers.
5. Outsourcing and partnerships for specialised jobs (runner repair and coating, generator rewinding, NDT), while building in-house skills.
6. Continuous improvement: KPIs (availability, forced outage rate, MTBF, MTTR, cost per MWh), root-cause analysis of every forced outage, regular audits, training and up-to-date manuals.', null, '[{"point": "Reliability-centred maintenance (RCM) - criticality ranking of equipment, FMEA, choose task by consequence", "marks": 3}, {"point": "Total productive maintenance (TPM) - operators do autonomous maintenance (cleaning, inspection), OEE/ availability focus, 5S", "marks": 2.5}, {"point": "Risk-based and condition-based strategy, spares strategy (critical spares, spare runner), outsourcing specialised work/ OEM support", "marks": 2.5}, {"point": "Continuous improvement - KPIs, root-cause analysis, maintenance audits, training and documentation", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2018-case2', 3, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Maintenance of plant and equipment is one of the important responsibilities of mechanical engineers working in power plants. If you are appointed as the Head of Maintenance Department of a Hydroelectric Power Plant, how will you address the maintenance to optimise the operation of the plant? Present your proposal on how you will organise and carry out the much needed maintenance functions. You are expected to analyse different types of maintenance and maintenance strategies applicable for hydropower plants and discuss how they will be implemented so that the plant downtime is minimised and power generation is maximised.

4. How will you implement the maintenance plan so that plant downtime is minimised and power generation is maximised? (15 marks)', '1. Annual maintenance calendar matched to river flow: in a run-of-river plant, capital and annual overhauls of each unit are done one unit at a time during the dry, low-flow months when the full plant capacity is not needed, so no water is lost; during the monsoon high-flow months all units are kept available.
2. Careful outage planning: detailed work packages, critical-path scheduling, spares, tools, cranes and contractors arranged beforehand; working in shifts and in parallel to shorten each outage; quality checks and commissioning tests before return to service.
3. Condition monitoring and quick response: online monitoring of vibration, bearing temperatures, oil, generator insulation and transformer gases, with alarm limits, so problems are fixed before they cause forced outages.
4. Sediment management: efficient desilting arrangements and flushing; monitoring of sediment concentration and limiting or stopping units when it is extremely high; hard coating and timely repair of runners, guide vanes and seals to restore efficiency.
5. Critical spares and standby equipment (spare runner, bearings, seals, cooling-water pumps, compressors, battery chargers) and trained, multi-skilled technicians, with support from the equipment makers.
6. Safety: permit-to-work and lock-out/ tag-out systems to protect workers and avoid accidents that lengthen outages.
7. Monitoring results: track availability, forced outage rate, MTBF, MTTR, generation lost and maintenance cost; analyse the root cause of each failure; review and improve the plan each year.
Result: fewer unplanned outages, shorter planned outages in the low-flow season, higher unit efficiency and maximum energy generation.', null, '[{"point": "Schedule planned overhauls of units one at a time in the low-flow (dry/ winter) season, never in the high-flow monsoon when water would be spilled", "marks": 4}, {"point": "Prepare in advance: work packages, spares, tools, manpower, contractors; critical path planning to shorten outages; parallel work", "marks": 3}, {"point": "Condition monitoring and quick response to alarms; silt management - desilting, shutting/ limiting units at very high sediment; runner coating and repair", "marks": 3}, {"point": "Spares and skills: critical spares on site, trained multi-skilled staff, OEM support; standby equipment for auxiliaries", "marks": 2.5}, {"point": "Measure and improve: KPIs (availability, forced outages, MTTR), records, root-cause analysis, safety (permits) to avoid accidents that cause outages", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2018-case2', 4, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The pressure inside a soap bubble of 4 mm diameter is 20 N/m² above the outside pressure. The surface tension of the soap solution is', null, 'A soap bubble has two surfaces: Δp = 8σ/d, so σ = Δp d/8 = 20 x 0.004/8 = 0.01 N/m (a droplet, with one surface, uses Δp = 4σ/d).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.005 N/m', false, 1), ('B', '0.04 N/m', false, 2), ('C', '0.02 N/m', false, 3), ('D', '0.01 N/m', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a power station, the plant capacity factor is equal to', null, 'Capacity factor = average load/ rated capacity = (average load/ maximum demand) x (maximum demand/ rated capacity) = load factor x utilisation factor.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'utilisation factor ÷ load factor', false, 1), ('B', 'load factor ÷ utilisation factor', false, 2), ('C', 'demand factor x diversity factor', false, 3), ('D', 'load factor x utilisation factor', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Lami''s theorem can be applied to a body in equilibrium under the action of', null, 'Lami''s theorem: for three coplanar, concurrent forces in equilibrium, each force is proportional to the sine of the angle between the other two (P/sin α = Q/sin β = R/sin γ).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'four coplanar concurrent forces', false, 1), ('B', 'any number of non-concurrent forces', false, 2), ('C', 'three coplanar concurrent forces', true, 3), ('D', 'two parallel forces', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
commit;

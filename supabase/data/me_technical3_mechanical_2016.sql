-- ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'mechanical-engineering', 'Mechanical Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'mechanical-engineering') is null then raise exception 'unknown specialisation mechanical-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '_____________ is the technology that deals with the generation, control and transmission of power using pressurized fluids.', null, 'Fluid power is the technology of generating, controlling and transmitting power with pressurised fluids - hydraulics (liquids) and pneumatics (gases).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Compressive load', false, 1), ('B', 'Fluid power', true, 2), ('C', 'Pressurized power', false, 3), ('D', 'Fluctuating load', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'High variety and low volume is one of the characteristics of', null, 'A job shop makes many different products in small quantities (high variety, low volume) on general-purpose machines; mass and continuous production are low variety, high volume.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Job-Shop Production System', true, 1), ('B', 'Batch Production System', false, 2), ('C', 'Mass Production System', false, 3), ('D', 'Continuous Production System', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '______________ is a technique used to obtain a solution to complex problems by discretizing a given physical or mathematical problem into smaller fundamental parts called elements.', null, 'Finite element analysis divides (discretises) a body or problem into small elements connected at nodes and solves the equations for each element together.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All the above', false, 1), ('B', 'Parametric Analysis', false, 2), ('C', 'Finite Element Analysis', true, 3), ('D', 'Final Element Analysis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In worm gearing, the axial thrust on the worm, W_A, is given by (W_T is the tangential force acting on the worm, λ is the lead angle and φ is the pressure angle)', null, 'Neglecting friction, the worm''s tangential force and axial thrust are related by the lead angle: W_T = W_A tan λ, so W_A = W_T/ tan λ (the axial thrust on the worm equals the tangential force on the wheel).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'W_A = W_T × tan φ', false, 1), ('B', 'W_A = W_T / tan φ', false, 2), ('C', 'W_A = W_T / tan λ', true, 3), ('D', 'W_A = W_T × tan λ', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The force required to punch a circular blank of ϕ60 mm (d) in a plate of 5 mm thick (t), taking the ultimate shear stress of the plate as 3500 kgf/cm², is', null, 'F = π d t τ = π x 6 cm x 0.5 cm x 3500 kgf/cm² = 32,987 kgf.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '329.87 kgf', false, 1), ('B', '32.987 kgf', false, 2), ('C', '3298.70 kgf', false, 3), ('D', '32,987 kgf', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Manometric head of a centrifugal pump is given by', null, 'Manometric head = static (suction + delivery) head + friction and other losses in the pipes + kinetic head of the water leaving the delivery pipe (Vd²/2g).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Static head + losses + exit kinetic head', true, 1), ('B', 'Static head + losses', false, 2), ('C', 'Static head + exit kinetic head', false, 3), ('D', 'Static head', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In sheet metal bending process, the metal movement that causes a decrease in the bend angle due to elastic stresses remaining in the bend area after release of bending pressure is called', null, 'Springback is the partial elastic recovery of the bent metal after the load is released, which opens out the bend; it is allowed for by overbending.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bend repulsion', false, 1), ('B', 'Springback', true, 2), ('C', 'Release angle', false, 3), ('D', 'Angular reduction', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A high specific speed Francis turbine is a', null, 'A Francis turbine is a reaction turbine; low specific speed runners are nearly radial, high specific speed runners are mixed flow (water enters radially and leaves axially).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tangential flow turbine', false, 1), ('B', 'Radial flow turbine', false, 2), ('C', 'Axial flow turbine', false, 3), ('D', 'Mixed flow turbine', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements is true for a tyre specified as 225/75R16?', null, '225/75R16: section width 225 mm, aspect ratio 75% (sidewall height/ width), R = radial construction, 16 = rim diameter in inches.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Diameter of the tyre rim is 16 inches', true, 1), ('B', 'Diameter of the tyre rim is 225 mm', false, 2), ('C', 'The sizes of tyre bolts are M16.', false, 3), ('D', 'Diameter of the tyre is 225 mm', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A particle of mass m is projected with a velocity V at an angle of 45° with the horizontal. The magnitude of the angular momentum of the particle about the point of projection when the particle is at its maximum height h is', null, 'At maximum height the velocity is horizontal, V cos 45° = V/√2, and h = V² sin²45°/2g = V²/4g. L = m (V/√2) h = mV³/(4g√2).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'mV³/(g√(2g))', false, 1), ('B', 'mV³/(g√2)', false, 2), ('C', 'mV³/(4√(2g))', false, 3), ('D', 'mV³/(4g√2)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ISO standard pertaining to symbols used to describe fluid power components and their function is', null, 'ISO 1219 (Fluid power systems and components - graphical symbols and circuit diagrams) sets the symbols for hydraulic and pneumatic components.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ISO 1217', false, 1), ('B', 'ISO 1219', true, 2), ('C', 'ISO 1218', false, 3), ('D', 'ISO 1216', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The maximum bending moment in a simply supported beam of length L with a concentrated load W at the midpoint is given by', null, 'Each reaction is W/2; the moment at mid-span is (W/2)(L/2) = WL/4.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'WL/2', false, 1), ('B', 'WL/4', true, 2), ('C', 'WL', false, 3), ('D', 'WL/8', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The C.O.P. of a Carnot refrigerator is equal to (T₁ and T₂ are the high and low temperatures of the refrigeration cycle)', null, 'COP of a Carnot refrigerator = heat removed at T₂/ work = T₂/(T₁ − T₂).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '(T₁ − T₂)/T₁', false, 1), ('B', '(T₁ − T₂)/T₂', false, 2), ('C', 'T₁/(T₁ − T₂)', false, 3), ('D', 'T₂/(T₁ − T₂)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Specific gravity of water at 4 °C is', null, 'Water has its maximum density, 1000 kg/m³, at 4 °C, and is the reference for specific gravity, so its specific gravity there is 1.000.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.999', false, 1), ('B', '1.000', true, 2), ('C', '0.915', false, 3), ('D', '0.998', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Slenderness ratio is the ratio of', null, 'Slenderness ratio = effective length/ least radius of gyration (l_e/ k_min); it decides whether a column fails by crushing or by buckling.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'effective length of column to least radius of gyration of the column.', true, 1), ('B', 'effective length of column to width of column.', false, 2), ('C', 'maximum size of a column to minimum size of column.', false, 3), ('D', 'width of column to depth of column.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The total number of therbligs currently used for motion study is', null, 'Gilbreth''s elemental motions (therbligs) are usually given as 18 (17 by the Gilbreths, with ''find'' added later).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '18', true, 1), ('B', '9', false, 2), ('C', '6', false, 3), ('D', '3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dimensional specific speed for hydraulic turbines is (N = speed, P = power, H = head)', null, 'Specific speed of a turbine Ns = N√P/ H^(5/4) (N in rpm, P in kW or hp, H in m) - the speed of a geometrically similar turbine giving unit power under unit head.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'P√N / H^(5/4)', false, 1), ('B', 'N√H / P^(5/4)', false, 2), ('C', 'N√P / H^(5/4)', true, 3), ('D', 'P√H / N^(5/4)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Abrasive sticks made of aluminium oxide abrasive are often called', null, 'India oilstones are made of aluminium oxide; Arkansas stones are natural (novaculite) stones.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Arkansas stones', false, 1), ('B', 'India oilstones', true, 2), ('C', 'Natural abrasives', false, 3), ('D', 'Standard abrasives', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The surface finish factor for a mirror polished material is', null, 'A mirror-polished specimen is the reference for the fatigue (endurance) limit, so its surface finish factor is 1; ground, machined and forged surfaces have lower factors.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1', true, 1), ('B', '0.25', false, 2), ('C', '0.50', false, 3), ('D', '0.75', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Following are the advantages of 2-stroke engines over 4-stroke engines, EXCEPT:', null, 'Two-stroke engines are simpler, lighter and work in any position, but they are less fuel efficient (part of the fresh charge escapes during scavenging).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Better power to weight ratio', false, 1), ('B', 'Can work in any orientation', false, 2), ('C', 'More fuel efficient', true, 3), ('D', 'Simple in construction', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Machining centres are classified according to the', null, 'Machining centres are classified by the spindle configuration (orientation): horizontal, vertical and universal machining centres.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Machining speed', false, 1), ('B', 'Size of the machine', false, 2), ('C', 'Spindle configuration', true, 3), ('D', 'Number of tools in the magazine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The values of reliability (R) fall within the range of:', null, 'Reliability is a probability, so 0 ≤ R ≤ 1.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0 ≤ R ≤ 1', true, 1), ('B', '0 < R ≤ 1', false, 2), ('C', '0 ≤ R < 1', false, 3), ('D', '0 < R < 1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Determine the maximum stress induced in the following cases, considering the stress concentrations (see the figure). Use the theoretical stress concentration factor tables below (Annexure 1 of the paper).
Table 1 - plate with a hole of diameter d (plate width b, thickness t) in tension, net area A = (b − d)t:
d/b: 0.05, 0.10, 0.15, 0.20, 0.25, 0.30, 0.35, 0.40, 0.45, 0.50, 0.55
Kt: 2.83, 2.69, 2.59, 2.50, 2.43, 2.37, 2.32, 2.26, 2.22, 2.17, 2.13
Table 2 - stepped shaft with a shoulder fillet of radius r in tension, A = (π/4)d² (Kt for r/d = 0.08, 0.10, 0.12, 0.16, 0.18, 0.20, 0.22, 0.24, 0.28, 0.30):
D/d = 1.20: 1.82, 1.68, 1.62, 1.51, 1.47, 1.44, 1.41, 1.38, 1.35, 1.34
D/d = 1.50: 2.03, 1.84, 1.80, 1.66, 1.60, 1.56, 1.53, 1.50, 1.46, 1.44
D/d = 2.00: 2.14, 1.94, 1.89, 1.74, 1.68, 1.64, 1.59, 1.56, 1.50, 1.47

a) A rectangular plate of 60 mm x 10 mm with a hole of ϕ12 mm, subjected to a tensile load of 12 kN. (2.5 marks)', 'a) Plate with a hole: b = 60 mm, t = 10 mm, d = 12 mm.
d/b = 12/60 = 0.20, so from Table 1, Kt = 2.50.
Net area at the hole A = (b − d) t = (60 − 12) x 10 = 480 mm².
Nominal stress σ_nom = P/A = 12,000/480 = 25 N/mm².
Maximum stress σ_max = Kt x σ_nom = 2.50 x 25 = 62.5 N/mm² (62.5 MPa), at the edge of the hole.', null, '[{"point": "d/b = 12/60 = 0.20 → Kt = 2.50; net area A = (60 − 12) x 10 = 480 mm²", "marks": 1}, {"point": "Nominal stress = 12,000/480 = 25 N/mm²; maximum stress = 2.50 x 25 = 62.5 N/mm² (MPa)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2016-s1', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), '/papers/me/tech3-mechanical-2016-stress-concentration.png')
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Determine the maximum stress induced in the following cases, considering the stress concentrations (see the figure). Use the theoretical stress concentration factor tables below (Annexure 1 of the paper).
Table 1 - plate with a hole of diameter d (plate width b, thickness t) in tension, net area A = (b − d)t:
d/b: 0.05, 0.10, 0.15, 0.20, 0.25, 0.30, 0.35, 0.40, 0.45, 0.50, 0.55
Kt: 2.83, 2.69, 2.59, 2.50, 2.43, 2.37, 2.32, 2.26, 2.22, 2.17, 2.13
Table 2 - stepped shaft with a shoulder fillet of radius r in tension, A = (π/4)d² (Kt for r/d = 0.08, 0.10, 0.12, 0.16, 0.18, 0.20, 0.22, 0.24, 0.28, 0.30):
D/d = 1.20: 1.82, 1.68, 1.62, 1.51, 1.47, 1.44, 1.41, 1.38, 1.35, 1.34
D/d = 1.50: 2.03, 1.84, 1.80, 1.66, 1.60, 1.56, 1.53, 1.50, 1.46, 1.44
D/d = 2.00: 2.14, 1.94, 1.89, 1.74, 1.68, 1.64, 1.59, 1.56, 1.50, 1.47

b) A stepped shaft (D = 50 mm, d = 25 mm, fillet radius r = 5 mm) carrying a tensile load of 12 kN. (2.5 marks)', 'b) Stepped shaft: D = 50 mm, d = 25 mm, r = 5 mm.
D/d = 50/25 = 2.0 and r/d = 5/25 = 0.20, so from Table 2, Kt = 1.64.
Area of the smaller section A = (π/4) x 25² = 490.9 mm².
Nominal stress σ_nom = 12,000/490.9 = 24.45 N/mm².
Maximum stress σ_max = 1.64 x 24.45 = 40.1 N/mm² (about 40 MPa), at the root of the fillet.', null, '[{"point": "D/d = 50/25 = 2.0, r/d = 5/25 = 0.20 → Kt = 1.64; A = π/4 x 25² = 490.9 mm²", "marks": 1}, {"point": "Nominal stress = 12,000/490.9 = 24.45 N/mm²; maximum stress = 1.64 x 24.45 ≈ 40.1 N/mm² (MPa)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2016-s1', 2, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), '/papers/me/tech3-mechanical-2016-stress-concentration.png')
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on gaskets.

a) What is a gasket? State its function. (2 marks)', 'a) A gasket is a sealing element made of a deformable material that is placed between two stationary mating surfaces, such as pipe flanges or the cylinder head and engine block, and squeezed by the bolts. Its function is to fill the small irregularities and gaps between the surfaces and so make a leak-proof joint - preventing leakage of liquids or gases (and entry of dirt or moisture) under the working pressure and temperature, while allowing the joint to be opened for maintenance.', null, '[{"point": "A gasket is a deformable sealing element placed between two stationary mating surfaces (e.g. flanges, cylinder head and block) and compressed by bolts", "marks": 1}, {"point": "Function: fills the surface irregularities and prevents leakage of fluid/ gas (and entry of dirt) at the joint under pressure and temperature", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2016-s2', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on gaskets.

b) State two important properties a gasket must possess for its effectiveness. (2 marks)', 'b) Important properties (any two):
1. Compressibility and conformability - it must flow into the surface roughness under the bolt load.
2. Resilience (recovery) - it must spring back to keep the seal when the joint moves with pressure or temperature changes.
3. Resistance to creep and stress relaxation, so the bolt load is not lost over time.
4. Chemical compatibility with the fluid and resistance to the working temperature.
5. Enough strength to resist blow-out by the internal pressure.', null, '[{"point": "Any two: compressibility/ conformability; resilience (recovery); chemical resistance to the fluid; temperature resistance; resistance to creep/ stress relaxation; strength against blow-out", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2016-s2', 2, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on gaskets.

c) Mention two non-metallic base materials of a gasket. (1 mark)', 'c) Non-metallic base materials (any two): natural and synthetic rubbers (neoprene, nitrile, EPDM, silicone), cork, compressed non-asbestos fibre sheet, PTFE (Teflon), flexible graphite, paper/ cellulose fibre and felt. (Asbestos was used in older gaskets but is now banned in many countries.)', null, '[{"point": "Any two: rubber/ elastomers (neoprene, nitrile, EPDM), cork, compressed (non-asbestos) fibre, PTFE, flexible graphite, paper/ cellulose, felt (asbestos in older gaskets)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2016-s2', 3, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Operations Research.

a) What are the different phases of Operations Research? (4 marks)', 'a) An Operations Research study passes through these phases:
1. Formulation of the problem (judgement phase) - study the system, decide the objective, the decision variables, the constraints and the alternatives.
2. Construction of a model (research phase) - express the problem as a mathematical (or simulation) model relating the objective to the variables and constraints; collect the data.
3. Deriving the solution - solve the model by a suitable technique (e.g. simplex method) to find the optimal or best solution; carry out sensitivity analysis.
4. Testing (validation) of the model and solution - check that the model predicts the real system''s behaviour, using past data.
5. Establishing controls over the solution - decide how to update the solution when parameters change.
6. Implementation (action phase) - put the solution into practice with the people who will use it, and review the results.
(The phases are also grouped as the judgement phase, the research phase and the action phase.)', null, '[{"point": "Formulating the problem (objectives, decision variables, constraints) after observing the system", "marks": 1}, {"point": "Constructing a mathematical model of the system", "marks": 1}, {"point": "Deriving a solution from the model and testing/ validating the model and solution", "marks": 1}, {"point": "Establishing controls over the solution and implementing it (judgement, research and action phases)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2016-s3', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Operations Research.

b) State the Operations Research technique used for solving problems concerning allocation of limited resources. (1 mark)', 'b) Linear programming (LP) is used for allocating limited resources (men, machines, materials, money) among competing activities to maximise profit or minimise cost; transportation and assignment models are special cases of it.', null, '[{"point": "Linear programming (LP)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2016-s3', 2, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Calculate the energy generation cost per kWh for a power plant having the following details:
Installed capacity: 210 MW
Capital cost per kW installed: Nu 18,000
Interest and depreciation: 12%
Annual load factor: 60%
Annual capacity factor: 54%
Annual recurrent cost: Nu 200 million
Consumption of energy by power plant auxiliaries: 6% (5 marks)', 'Capital cost = 210 MW x 1000 x Nu 18,000 per kW = Nu 3,780 million.
Annual fixed charges (interest and depreciation at 12%) = 0.12 x 3,780 = Nu 453.6 million.
Annual recurrent (operation and maintenance) cost = Nu 200 million.
Total annual cost = 453.6 + 200 = Nu 653.6 million.
Energy generated per year = installed capacity x capacity factor x 8760 h = 210,000 x 0.54 x 8760 = 993,384,000 kWh (993.38 million kWh).
(The load factor is not needed for the energy: it gives the maximum demand = average load/ load factor = 0.54 x 210/0.60 = 189 MW.)
Energy used by auxiliaries = 6%, so net energy sent out = 0.94 x 993.38 = 933.78 million kWh.
Generation cost per kWh (on energy sent out) = 653.6 x 10⁶/ 933.78 x 10⁶ = Nu 0.70 per kWh.
(On gross generation it would be 653.6/993.38 = Nu 0.66 per kWh; the cost per unit sold is the usual answer.)', null, '[{"point": "Capital cost = 210,000 kW x Nu 18,000 = Nu 3,780 million; interest and depreciation 12% = Nu 453.6 million per year", "marks": 1.5}, {"point": "Total annual cost = 453.6 + 200 = Nu 653.6 million", "marks": 0.5}, {"point": "Energy generated = 210,000 kW x 0.54 x 8760 h = 993.38 million kWh (capacity factor used; load factor only gives maximum demand = 189 MW)", "marks": 1.5}, {"point": "Net energy after 6% auxiliaries = 0.94 x 993.38 = 933.78 million kWh; cost = 653.6/933.78 ≈ Nu 0.70 per kWh (Nu 0.66 per kWh generated, before auxiliaries)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
The Global Summit on the Future of Mechanical Engineering organised by ASME in 2008 agreed on the 2028 Vision for Mechanical Engineering: "Mechanical engineering will develop engineering solutions that foster a cleaner, healthier, safer and sustainable world".
While Bhutan may not have been party to formulating this objective, it is highly relevant to our national development goal, and it is worth considering as the vision of the mechanical engineering fraternity in Bhutan. In this context, what can you do as a new mechanical engineer to achieve this objective in the context of Bhutan? Answer the following as parts of your proposal.

1. Where does Bhutan stand in terms of achieving this objective (a cleaner, healthier, safer and sustainable world)? (8 marks)', 'Bhutan is in a good position on ''cleaner'' and ''sustainable'', but has gaps on ''healthier'' and ''safer'':
Strengths
1. Almost all electricity comes from renewable hydropower, and surplus power is exported, so electricity is nearly carbon-free.
2. The Constitution requires at least 60% of the land to remain under forest for all time, and in 2009 Bhutan pledged to remain carbon neutral; its forests absorb more carbon dioxide than the country emits.
3. Development is guided by Gross National Happiness, in which environmental conservation is one of the four pillars, and environmental laws and clearances are in place.
Gaps and pressures
1. Transport runs almost entirely on imported diesel and petrol; the number of vehicles is growing fast, with congestion and air pollution in towns such as Thimphu and Phuentsholing.
2. Energy-intensive industries (ferro-alloys, cement, steel) and the use of fuelwood and diesel boilers/ generators produce emissions and dust.
3. Solid waste, scrap vehicles and e-waste are growing, with limited recycling facilities.
4. Safety: road accidents, accidents in construction, workshops and industries, and weak maintenance of plant and machinery; occupational safety and health practice is still developing.
5. The country depends on imported machines, spare parts and expertise; local manufacturing and research capacity in mechanical engineering is small.
(Figures change from year to year; the answer should use current data where known.)', null, '[{"point": "Strengths: clean hydropower is the main source of electricity and the largest export; constitutional 60% minimum forest cover; pledge (2009) to remain carbon neutral; Gross National Happiness with environmental conservation as a pillar", "marks": 3}, {"point": "Gaps: rising imports of fossil fuel and vehicles; urban air pollution and congestion in towns; industrial emissions (ferro-alloy, cement); growing solid and e-waste; old, inefficient machinery and boilers", "marks": 3}, {"point": "Safety and health gaps: road accidents, workplace accidents in construction/ industry, limited occupational safety practice and maintenance culture; dependence on imported technology and skills", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2016-case1', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
The Global Summit on the Future of Mechanical Engineering organised by ASME in 2008 agreed on the 2028 Vision for Mechanical Engineering: "Mechanical engineering will develop engineering solutions that foster a cleaner, healthier, safer and sustainable world".
While Bhutan may not have been party to formulating this objective, it is highly relevant to our national development goal, and it is worth considering as the vision of the mechanical engineering fraternity in Bhutan. In this context, what can you do as a new mechanical engineer to achieve this objective in the context of Bhutan? Answer the following as parts of your proposal.

2. What have mechanical engineers done in Bhutan so far towards this objective? (8 marks)', 'Mechanical engineers in Bhutan have mainly contributed in these areas:
1. Hydropower - installation, operation and maintenance of turbines, governors, inlet valves, gates, cranes, cooling and drainage systems in the hydropower plants; repair of silt-eroded runners; this gives the country clean electricity.
2. Industries - operation and maintenance of plant and machinery in cement, ferro-alloy, steel, food and other industries; work on boilers, compressors, dust collectors and pollution control equipment.
3. Transport and equipment - design and supervision of vehicle workshops, maintenance of public and government fleets, heavy construction equipment, and vehicle inspection and emission testing.
4. Buildings and infrastructure - heating, ventilation and air-conditioning, plumbing, fire-fighting and lift systems in hospitals and public buildings.
5. Renewable energy and energy efficiency - improved (fuel-efficient) cook-stoves, biogas plants, solar water heaters and micro-hydro schemes in rural areas, and energy audits of buildings and industries.
6. Education and training - teaching in engineering colleges and technical training institutes, and building local skills.
(The expert should add current examples; the answer is judged on relevant, accurate examples.)', null, '[{"point": "Hydropower: erection, operation and maintenance of turbines, generators'' mechanical systems, gates and valves in the hydropower plants", "marks": 2.5}, {"point": "Industry and services: operation/ maintenance of plants (cement, ferro-alloy, other manufacturing), vehicle workshops, construction equipment and fleet management, building services (HVAC, plumbing, fire safety)", "marks": 2.5}, {"point": "Energy efficiency and renewables: improved cook-stoves, biogas, solar water heaters, micro-hydro, energy audits; vehicle emission testing; training in technical institutes", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2016-case1', 2, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
The Global Summit on the Future of Mechanical Engineering organised by ASME in 2008 agreed on the 2028 Vision for Mechanical Engineering: "Mechanical engineering will develop engineering solutions that foster a cleaner, healthier, safer and sustainable world".
While Bhutan may not have been party to formulating this objective, it is highly relevant to our national development goal, and it is worth considering as the vision of the mechanical engineering fraternity in Bhutan. In this context, what can you do as a new mechanical engineer to achieve this objective in the context of Bhutan? Answer the following as parts of your proposal.

3. Review the existing legislation and policies relevant to this objective. (10 marks)', '1. The Constitution of the Kingdom of Bhutan (2008), Article 5 - every Bhutanese is a trustee of the environment, and at least 60% forest cover must be kept for all time. Gross National Happiness and the five-year plans include environmental conservation and climate goals; Bhutan''s 2009 pledge to remain carbon neutral.
2. National Environment Protection Act 2007 - sets up the National Environment Commission as the authority to protect the environment and regulate sustainable development; pollution standards.
3. Environmental Assessment Act 2000 and regulations - projects (industries, hydropower, roads) need environmental clearance and must control emissions, effluents and noise.
4. Waste Prevention and Management Act 2009 (with regulations) - reduce waste at source, segregation, reuse and recycling; responsibilities for industrial, medical and e-waste.
5. Water Act 2011 - protection of water resources and control of pollution.
6. Alternative Renewable Energy Policy 2013 - promotes solar, wind, bio-energy, geothermal, small hydro and waste-to-energy, with fiscal incentives, to diversify energy supply beyond large hydropower.
7. Road Safety and Transport Act 1999 and its regulations - vehicle registration, fitness and emission testing, road safety.
8. Labour and Employment Act 2007 and its regulations - occupational health and safety duties of employers in workplaces.
9. Economic development and fiscal policies - tax incentives for clean technologies and electric vehicles.
Review: the framework is strong on paper, but gaps remain - weak enforcement and monitoring, few national standards for machinery, energy efficiency and emissions, limited incentives for local clean-technology manufacturing, and few trained inspectors. Mechanical engineers can help by drafting standards and supporting enforcement.', null, '[{"point": "Constitution (2008) Article 5 - environment, 60% forest cover; Gross National Happiness and five-year plans with environment/ climate goals", "marks": 2}, {"point": "Environmental laws: National Environment Protection Act 2007, Environmental Assessment Act 2000 (environmental clearance of projects), Waste Prevention and Management Act 2009 and its regulations, Water Act 2011", "marks": 3}, {"point": "Energy policies: Alternative Renewable Energy Policy 2013 (solar, wind, biomass, small hydro, waste to energy), hydropower policy, energy efficiency initiatives", "marks": 2.5}, {"point": "Safety/ transport: Road Safety and Transport Act 1999 (vehicle fitness, emission limits), Labour and Employment Act 2007 (occupational health and safety); strengths and gaps (enforcement, standards, incentives)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2016-case1', 3, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
The Global Summit on the Future of Mechanical Engineering organised by ASME in 2008 agreed on the 2028 Vision for Mechanical Engineering: "Mechanical engineering will develop engineering solutions that foster a cleaner, healthier, safer and sustainable world".
While Bhutan may not have been party to formulating this objective, it is highly relevant to our national development goal, and it is worth considering as the vision of the mechanical engineering fraternity in Bhutan. In this context, what can you do as a new mechanical engineer to achieve this objective in the context of Bhutan? Answer the following as parts of your proposal.

4. What will you do as a new mechanical engineer to achieve this objective in Bhutan? Give your proposal. (12 marks)', 'My proposal, linked to the four parts of the vision:
Cleaner
1. Carry out energy audits in buildings and industries; replace inefficient motors, pumps, fans and boilers; recover waste heat; use variable-speed drives.
2. Promote the use of Bhutan''s own clean electricity in place of fossil fuels: electric vehicles and charging infrastructure, electric cooking and heat pumps for space heating in place of fuelwood, kerosene and LPG.
3. Improve maintenance and inspection of vehicles and machinery so they burn fuel cleanly; support emission testing.
Healthier
4. Reduce indoor air pollution by promoting clean cook-stoves and electric heating; install dust collectors and fume extraction in industries and workshops; reduce noise.
Safer
5. Apply safety in design and operation: risk assessment, machine guarding, lock-out/ tag-out, regular inspection of boilers, pressure vessels, cranes and lifts, and use of personal protective equipment; promote road safety through vehicle fitness checks.
Sustainable
6. Promote reuse and recycling: scrap-vehicle and metal recycling, e-waste handling, waste-to-energy and composting machinery; design products that use local materials and are easy to repair.
7. Support local manufacturing and repair (agricultural machinery, small hydro and solar equipment) to create jobs and reduce imports.
Capacity
8. Train technicians, operators and drivers; mentor students; share knowledge through a professional body of Bhutanese mechanical engineers.
9. Work with government agencies, industries, colleges and development partners on pilot projects with clear targets (energy saved, emissions cut, accidents reduced), and monitor and report the results.', null, '[{"point": "Cleaner: promote energy efficiency (audits, efficient motors, boilers, heat recovery) and renewable/ electric options - electric vehicles and charging, electric cooking and heating in place of fuelwood/ LPG, solar thermal", "marks": 3}, {"point": "Cleaner/ sustainable: better maintenance of vehicles and machinery to cut emissions; recycling and waste management (scrap vehicles, e-waste, waste to energy); design for local materials and repair", "marks": 3}, {"point": "Safer and healthier: safety in design, risk assessment, guarding, lock-out/ tag-out, pressure vessel and lift inspection, road-worthiness testing; dust and fume control, ergonomics", "marks": 3}, {"point": "Capacity and partnership: train technicians and operators, work with government agencies, industries and colleges, develop standards, pilot projects with measurable targets and monitoring", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2016-case1', 4, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
The Global Summit on the Future of Mechanical Engineering organised by ASME in 2008 agreed on the 2028 Vision for Mechanical Engineering: "Mechanical engineering will develop engineering solutions that foster a cleaner, healthier, safer and sustainable world".
While Bhutan may not have been party to formulating this objective, it is highly relevant to our national development goal, and it is worth considering as the vision of the mechanical engineering fraternity in Bhutan. In this context, what can you do as a new mechanical engineer to achieve this objective in the context of Bhutan? Answer the following as parts of your proposal.

5. What resources will be required to carry out your proposal? (6 marks)', '1. Human resources - qualified mechanical engineers and technicians, energy auditors, safety inspectors and trainers; training programmes and study visits.
2. Financial resources - government budget, tax and duty incentives, low-interest loans, support from development partners and climate funds, public-private partnership and private investment.
3. Equipment and facilities - energy audit instruments (power analysers, flue-gas analysers, thermal cameras), emission and vehicle testing equipment, workshops, laboratories, charging stations and demonstration units.
4. Information - baseline data on energy use, emissions, accidents and waste; a monitoring system to measure progress.
5. Institutional support - policies, standards and regulations; cooperation among ministries, local governments, industries, colleges and communities; awareness programmes.', null, '[{"point": "Human resources: trained engineers, technicians, inspectors; training and capacity building", "marks": 2}, {"point": "Financial resources: government budget, incentives, loans, development partners/ climate funds, private investment", "marks": 2}, {"point": "Technical/ physical: testing and audit equipment, workshops and laboratories, data and information systems, standards, policy and institutional support", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2016-case1', 5, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
The Global Summit on the Future of Mechanical Engineering organised by ASME in 2008 agreed on the 2028 Vision for Mechanical Engineering: "Mechanical engineering will develop engineering solutions that foster a cleaner, healthier, safer and sustainable world".
While Bhutan may not have been party to formulating this objective, it is highly relevant to our national development goal, and it is worth considering as the vision of the mechanical engineering fraternity in Bhutan. In this context, what can you do as a new mechanical engineer to achieve this objective in the context of Bhutan? Answer the following as parts of your proposal.

6. What challenges do you expect, and how would you address them? (6 marks)', '1. Funding - clean technologies (electric vehicles, efficient equipment) have high initial costs; address with incentives, phased projects and development-partner and climate finance.
2. Small market and dependence on imports - machines, spare parts and expertise come from abroad; address by standardising equipment, building local repair capacity and regional cooperation.
3. Shortage of skilled manpower - few specialised engineers and technicians; address with training, on-the-job learning and retention incentives.
4. Weak enforcement, standards and data - laws exist but monitoring is limited; help develop standards, inspection systems and databases.
5. Geography and climate - rugged terrain, scattered settlements, cold winters and lower winter hydropower output make supply and services harder; plan for local solutions and diversified renewable energy.
6. Attitude and awareness - resistance to change and low awareness of safety and efficiency; address through demonstrations, awareness campaigns and showing cost savings.', null, '[{"point": "Funding and high initial cost of clean technologies; small market and dependence on imports", "marks": 2}, {"point": "Shortage of skilled people, weak enforcement of standards and limited data; rugged terrain and scattered settlements", "marks": 2}, {"point": "Resistance to change/ low awareness; with ways to overcome (incentives, phased pilots, training, awareness, partnerships)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2016-case1', 6, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Mechanical engineers play a very important role in the design and manufacture of products. Mechanical engineering design involves all the disciplines of mechanical engineering. Answer the following on the engineering design process commonly adopted by mechanical engineers.

1. What is the engineering design process, and how does it begin? (12 marks)', 'The engineering design process is a systematic, creative and iterative decision-making process by which engineers turn a need into a product, machine or system that performs the required function, is safe and reliable, can be manufactured economically and satisfies the customer. It uses basic science, mathematics, engineering knowledge and experience, and it repeats steps (feedback) until a satisfactory solution is found.
How it begins
1. Recognition of a need - a customer request, a market opportunity, a problem or failure with an existing product, a new technology or a regulation creates the need. The need is often vague at first (''we need a better way to lift loads at site'').
2. Definition of the problem - the need is turned into a clear problem statement and a design specification: the functions the product must perform, performance targets (capacity, speed, efficiency, life), constraints (cost, size, weight, materials, standards, safety, environment, manufacturing facilities) and the quantity required.
3. Gathering information - study of existing products, catalogues, patents, standards, codes and technical literature, and talking with users, so that the designer understands the problem fully before generating solutions.', null, '[{"point": "Definition: a systematic, iterative decision-making process of turning a need into a product/ system that meets requirements, using science, mathematics and engineering", "marks": 3}, {"point": "It begins with recognition of a need (market, customer, problem, failure, opportunity)", "marks": 3}, {"point": "Definition of the problem: clear statement of objectives, functions, performance, constraints (cost, size, weight, safety, standards, environment), specifications", "marks": 4}, {"point": "Information gathering: existing designs, patents, standards, customer requirements, literature", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2016-case2', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Mechanical engineers play a very important role in the design and manufacture of products. Mechanical engineering design involves all the disciplines of mechanical engineering. Answer the following on the engineering design process commonly adopted by mechanical engineers.

2. Does the engineer simply sit down at a desk with a blank sheet of paper and jot down ideas? Explain how design ideas (concepts) are generated and selected. (12 marks)', 'No. Design does not start from a blank sheet. Ideas are generated only after the need, the problem statement and the specifications are clear and information has been collected, and today it is usually teamwork involving designers, production, marketing and the customer.
Generating ideas (conceptual design / synthesis)
1. Functional decomposition - the overall function is broken into sub-functions (e.g. ''store energy'', ''transmit torque'').
2. Creative techniques - brainstorming, sketching, analogies (including nature/ biomimicry), TRIZ, morphological charts combining solutions for each sub-function, and study of existing products, patents and competitors.
3. Several alternative concepts are developed, each described by sketches and rough calculations.
Evaluating and selecting
4. Each concept is checked for technical feasibility, safety, cost, manufacturability, maintainability and environmental impact.
5. Concepts are compared using a decision (weighted) matrix or Pugh chart against the requirements; the best concept is chosen, sometimes combining good features of others.
The chosen concept then goes forward to detailed engineering, with feedback to earlier steps if problems are found.', null, '[{"point": "No - ideas come after the problem is defined and information gathered; design is systematic, often teamwork", "marks": 2}, {"point": "Creative methods: brainstorming, functional decomposition and morphological chart, analogy/ biomimicry, TRIZ, sketching, study of existing products/ patents", "marks": 4}, {"point": "Several alternative concepts are developed (synthesis)", "marks": 2}, {"point": "Evaluation and selection: feasibility, decision (weighted) matrix/ Pugh chart against the specification, cost, manufacturability; best concept chosen", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2016-case2', 2, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Mechanical engineers play a very important role in the design and manufacture of products. Mechanical engineering design involves all the disciplines of mechanical engineering. Answer the following on the engineering design process commonly adopted by mechanical engineers.

3. What factors influence or control the decisions that have to be made during design? (14 marks)', 'Decisions in design are controlled by:
1. Function and performance - the product must do the required job (capacity, speed, accuracy, efficiency).
2. Strength, stiffness and failure modes - stresses, deflection, buckling, fatigue, wear and corrosion; a suitable factor of safety.
3. Safety and reliability - the safety of users and the public, reliability and service life.
4. Materials - mechanical properties, weight, availability and cost of the materials.
5. Manufacturing - available processes and facilities, tolerances and surface finish, ease of assembly (design for manufacture and assembly).
6. Cost and quantity - initial and life-cycle cost, production volume, time to market and competition.
7. Standardisation - use of standard sizes and bought-out standard parts (bearings, fasteners) to cut cost.
8. Ergonomics and aesthetics - comfort and convenience of operators, controls, appearance.
9. Maintenance and repair - accessibility, interchangeability, spares.
10. Codes, standards and laws - design codes, safety regulations, product liability.
11. Environment and sustainability - energy consumption, emissions, noise, recyclability and disposal.
12. Customer needs and company policy - requirements of the client, marketing considerations and the organisation''s resources.
These factors often conflict (e.g. strength against weight and cost), so the designer has to make trade-offs, often using optimisation and judgement.', null, '[{"point": "Function and performance requirements; strength, stiffness, wear, reliability and life; safety and factor of safety", "marks": 3}, {"point": "Materials (properties, availability, cost) and manufacturing processes/ facilities; standardisation and use of standard parts", "marks": 3}, {"point": "Cost and economics; quantity to be produced; time to market", "marks": 2}, {"point": "Ergonomics, aesthetics, ease of operation, assembly, maintenance and repair", "marks": 2}, {"point": "Codes, standards and legal requirements; environmental impact, sustainability, energy use; customer needs, market and company policy", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2016-case2', 3, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Mechanical engineers play a very important role in the design and manufacture of products. Mechanical engineering design involves all the disciplines of mechanical engineering. Answer the following on the engineering design process commonly adopted by mechanical engineers.

4. Finally, how does the design process end? (12 marks)', 'The design process ends when the design is fully specified, proven and handed over for manufacture:
1. Detailed design - every part is fully defined: dimensions, tolerances, fits, surface finish, materials and heat treatment; assembly drawings; bill of materials; calculations checked.
2. Prototype and testing - a prototype or computer model is built and tested to check performance, strength, safety and reliability against the specification; any faults lead to modifications (going back to earlier steps).
3. Communication - the final design is presented to management or the client in a design report with drawings, specifications, cost estimates and test results, and approved.
4. Release for production - drawings and documents go to production planning, purchase and quality control; tooling is made and manufacture starts; operating and maintenance manuals are prepared.
5. Feedback - information from manufacturing, customers and service is fed back to improve the product or the next design; in a wider sense the designer also considers the product''s whole life cycle, up to maintenance and recycling or disposal.
So the process ends with a documented, tested design that can be made and used, but it remains open to improvement through feedback.', null, '[{"point": "Detailed design: final drawings (part and assembly), tolerances, materials, bill of materials, specifications", "marks": 3}, {"point": "Prototype building and testing; evaluation against the specification; modification (iteration)", "marks": 3}, {"point": "Communication of the design: design report, drawings and documents for production; production planning; approval", "marks": 3}, {"point": "Product goes into manufacture and use; feedback from users for improvement - design continues through the product life cycle (maintenance, disposal/ recycling)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2016-case2', 4, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a power station, the ratio of the average load to the maximum demand over a given period is called the', null, 'Load factor = average load/ maximum demand over the period; demand factor = maximum demand/ connected load; diversity factor = sum of individual maximum demands/ maximum demand of the system.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'utilisation factor', false, 1), ('B', 'load factor', true, 2), ('C', 'diversity factor', false, 3), ('D', 'demand factor', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Water rises in a clean glass tube of 2 mm diameter (contact angle 0°, surface tension 0.073 N/m, density 1000 kg/m³, g = 9.81 m/s²). The capillary rise is about', null, 'h = 4σ cos θ/(ρ g d) = 4 x 0.073 x 1/(1000 x 9.81 x 0.002) = 0.0149 m ≈ 14.9 mm.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1.49 mm', false, 1), ('B', '7.4 mm', false, 2), ('C', '29.8 mm', false, 3), ('D', '14.9 mm', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A power screw is self-locking when (φ = friction angle, α = helix angle of the thread)', null, 'The load cannot lower itself (the screw does not overhaul) when the friction angle is greater than the helix angle: tan φ > tan α, i.e. μ > tan α.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'α = 90°', false, 1), ('B', 'φ = 0', false, 2), ('C', 'φ > α', true, 3), ('D', 'φ < α', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which two-input logic gate gives an output of 0 only when both inputs are 1?', null, 'NAND = NOT(A AND B): the output is 1 for 00, 01 and 10 and 0 only for 11. NOR gives 1 only for 00; XOR gives 0 for both 00 and 11.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'AND', false, 1), ('B', 'XOR', false, 2), ('C', 'NOR', false, 3), ('D', 'NAND', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
commit;

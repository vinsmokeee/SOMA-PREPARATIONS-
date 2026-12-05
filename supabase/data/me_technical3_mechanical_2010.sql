-- ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'mechanical-engineering', 'Mechanical Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'mechanical-engineering') is null then raise exception 'unknown specialisation mechanical-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Water is available at 10 m height. What is the pressure available? (g = 9.81 m/s²)', null, 'p = ρgh = 1000 x 9.81 x 10 = 98 100 N/m² (about 1 bar).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '9.81 N/m²', false, 1), ('B', '98.1 N/m²', false, 2), ('C', '98100 N/m²', true, 3), ('D', '9810 N/m²', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The power consumed by an electrical device is 1000 W at 250 V. What is the resistance of the device?', null, 'P = V²/R, so R = V²/P = 250²/1000 = 62.5 Ω.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '250000 Ω', false, 1), ('B', '4 Ω', false, 2), ('C', '60 Ω', false, 3), ('D', '62.5 Ω', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An assembly line is an example of a', null, 'In Heizer and Render''s four process strategies, the classic assembly line (modules assembled in sequence, e.g. cars, appliances) is the repetitive process; product focus is continuous high-volume, low-variety production such as steel, glass or paper.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Customised process', false, 1), ('B', 'Specialised process', false, 2), ('C', 'Repetitive process', true, 3), ('D', 'Product-focused process', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A drawing of the movement of material or people is a', null, 'A flow diagram is a drawing used to analyse the movement of people or material; a process chart uses symbols to record the steps, a service blueprint maps a service and its customer interactions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Flow diagram', true, 1), ('B', 'Process chart', false, 2), ('C', 'Process map', false, 3), ('D', 'Service blueprint', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Strategies for improving productivity in services are', null, 'Heizer and Render list separation, self-service, postponement, focus, modules, automation, scheduling and training as ways to improve service productivity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reduce inventory, reduce waste, reduce inspection and just-in-time', false, 1), ('B', 'Lean production, strategy-driven investments, automation and process focus', false, 2), ('C', 'High interaction, mass customisation, service factory and just-in-time', false, 3), ('D', 'Separation, self-service, automation and scheduling', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is the purpose of lubrication?', null, 'A lubricant separates surfaces to reduce friction and wear, and also carries away heat, keeps out dirt and protects against corrosion.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'To prevent corrosion', false, 1), ('B', 'To reduce friction', false, 2), ('C', 'All the above', true, 3), ('D', 'To reduce wear', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The use of information technology to monitor and control a physical process is known as', null, 'Process control is the use of information technology (sensors, computers, controllers) to monitor and control a physical process, e.g. temperature or flow in a plant.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Computer-aided design', false, 1), ('B', 'Process control', true, 2), ('C', 'Numeric control', false, 3), ('D', 'Information numeric control', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '''Automatic placement and withdrawal of parts and products into and from designated places in a warehouse'' describes', null, 'An automated storage and retrieval system (ASRS) automatically places parts and products into, and takes them out of, designated places in a warehouse.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ASRS', true, 1), ('B', 'AGV', false, 2), ('C', 'CAD/CAM', false, 3), ('D', 'CIM', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following technologies is used only for material handling, not actual production or assembly?', null, 'Automated guided vehicles only move material (electronically guided carts); robots, CNC machines and CAD are used in production or design.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Robots', false, 1), ('B', 'CAD', false, 2), ('C', 'CNC', false, 3), ('D', 'AGVs', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Making environmentally sound products through efficient processes', null, 'Efficient, environmentally sound processes cut waste, energy and material costs, so green products can still be profitable.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'can still be profitable', true, 1), ('B', 'is easier for repetitive processes than for product-focused processes', false, 2), ('C', 'is unprofitable, as long as recyclable materials prices are soft', false, 3), ('D', 'is known as lean manufacturing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Examples of the impact of technology on services include', null, 'Scanners, debit cards and electronic hotel key systems are all examples of technology improving service operations.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Debit cards', false, 1), ('B', 'All of the above', true, 2), ('C', 'Electronic hotel key/ lock systems', false, 3), ('D', 'Supermarket scanners', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Identify the type of equipment shown in the figure.', null, 'The figure shows a cylinder pressure regulator with a contents gauge and a graduated flow tube (flow meter) that sets the shielding-gas flow to the welding gun.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), '/papers/me/tech3-mechanical-2010-regulator.png')
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gun of MAGS machine', false, 1), ('B', 'Power supply of MAGS machine', false, 2), ('C', 'Regulator and flow meter of MAGS machine', true, 3), ('D', 'Wire feed of MAGS machine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following are products made from polyvinyl chloride (PVC)?', null, 'PVC is a good, cheap electrical insulator used for cable insulation, wiring harnesses and conduit; connecting rods, bolt cutters and bicycle frames are metal parts.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Electrical insulation and wiring harnesses', true, 1), ('B', 'Bicycle frame', false, 2), ('C', 'Bolt cutter', false, 3), ('D', 'Connecting rods', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Identify the types of screw threads shown in the figure, (A), (B) and (C) (p = pitch).', null, '(A) has a rectangular profile - square thread; (B) a trapezoidal profile with flat crest and root - Acme thread (29°); (C) a V profile - ISO metric thread (60°).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), '/papers/me/tech3-mechanical-2010-threads.png')
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Coarse; fine; super coarse', false, 1), ('B', 'Super coarse; fine; coarse', false, 2), ('C', 'Square; ACME; ISO metric', true, 3), ('D', 'ACME; ISO metric; square', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the main function of the inert gas used in MIG welding?', null, 'The shielding gas in MIG welding protects the arc and molten pool from oxygen and nitrogen of the air, preventing oxidation and porosity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reduces heat and stress in the weld', false, 1), ('B', 'Reduces grain growth', false, 2), ('C', 'Makes cleaning of the weld easy', false, 3), ('D', 'Keeps contaminants out and prevents oxidation in the weld', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Identify the type of milling cutter shown in the figure.', null, 'The figure shows a disc cutter with teeth on the periphery and sides and a keyed bore for an arbor - a side-and-face cutter; slot drills and end mills are shank cutters.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), '/papers/me/tech3-mechanical-2010-milling-cutter.png')
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Shell end mill', false, 1), ('B', 'Side-and-face cutter', true, 2), ('C', 'End mill', false, 3), ('D', 'Slot drill', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What force is produced by the piston shown in the figure if the air pressure is 1.2 N/mm²? (Hint: 1 N/mm² = 1 MPa)', null, 'F = p x A = 1.2 N/mm² x π/4 x 50² mm² = 1.2 x 1963.5 = 2356.19 N.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), '/papers/me/tech3-mechanical-2010-cylinder.png')
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5632.87 N', false, 1), ('B', '2738.49 N', false, 2), ('C', '3265.91 N', false, 3), ('D', '2356.19 N', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In any hydropower plant, the energy conversion takes place in a sequence of', null, 'Water stored at height (potential energy) flows through the penstock and gains velocity (kinetic energy), turns the turbine (mechanical energy) and the generator produces electrical energy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Electrical energy - potential energy - mechanical energy - kinetic energy', false, 1), ('B', 'Potential energy - kinetic energy - mechanical energy - electrical energy', true, 2), ('C', 'Mechanical energy - kinetic energy - potential energy - electrical energy', false, 3), ('D', 'Potential energy - mechanical energy - electrical energy - kinetic energy', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Octane number refers to the quality of which fuel?', null, 'Octane number measures the anti-knock quality of petrol (spark-ignition fuel); diesel quality is given by the cetane number.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Coal fuel', false, 1), ('B', 'Kerosene fuel', false, 2), ('C', 'Diesel fuel', false, 3), ('D', 'Petrol/ gasoline fuel', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A sphere of wax (density 900 kg/m³) has a volume of 20 cm³. Iron nails are pierced into it so that it just gets submerged in water. If the volume of the iron nails is negligible compared to the volume of the sphere of wax, what is the mass of the iron nails in the sphere?', null, 'Wax mass = 900 x 20 x 10^-6 = 0.018 kg; fully submerged it displaces 20 x 10^-6 m³ of water = 0.020 kg. Floating just submerged: total mass = 0.020 kg, so the nails weigh 0.002 kg.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.002 kg', true, 1), ('B', '0.001 kg', false, 2), ('C', '0.02 kg', false, 3), ('D', '0.01 kg', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Water is flowing steadily through two horizontal pipes of radii 3 cm and 6 cm connected in series. The speed of water in the first pipe is 2 m/s and the pressure of water in it is 2 x 10⁴ pascal. The pressure of water in the second pipe will be nearly', null, 'Continuity: v2 = v1 (r1/r2)² = 2 x 1/4 = 0.5 m/s. Bernoulli: p2 = p1 + ½ρ(v1² - v2²) = 2 x 10⁴ + 500 x (4 - 0.25) = 21 875 Pa ≈ 2.2 x 10⁴ Pa.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2 x 10⁴ pascal', false, 1), ('B', '2.4 x 10⁴ pascal', false, 2), ('C', '2.6 x 10⁴ pascal', false, 3), ('D', '2.2 x 10⁴ pascal', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the cyclic process on an ideal gas shown in the PV diagram, what is the net work done on the gas during the cycle?', null, 'The cycle A(V, 3P) - P(3V, 3P) - B(3V, P) - Q(V, P) - A is clockwise, so the net work done BY the gas is the enclosed area 2V x 2P = 4PV; the work done ON the gas is -4PV.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), '/papers/me/tech3-mechanical-2010-pv-cycle.png')
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '-4PV', true, 1), ('B', '2PV', false, 2), ('C', '4PV', false, 3), ('D', '-2PV', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A sample of gas (assumed to be ideal) is adiabatically compressed to have its volume reduced to 20% of its initial volume. If the internal energy of the gas is increased by 200 J, the work done on the gas must be', null, 'Adiabatic: Q = 0, so by the first law ΔU = work done on the gas = 200 J.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '200 J', true, 1), ('B', '100 J', false, 2), ('C', '400 J', false, 3), ('D', '40 J', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When the amplitude of a wave is increased by 50%, its intensity will be increased by', null, 'Intensity ∝ amplitude²: (1.5)² = 2.25 times the original, an increase of 125%.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '150%', false, 1), ('B', '100%', false, 2), ('C', '125%', true, 3), ('D', '50%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ratio of the actual partial pressure of the water vapour in a space to the saturation pressure of pure water at the same temperature is', null, 'Relative humidity φ = pv/psat at the same temperature; the humidity ratio is the mass of vapour per kg of dry air.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dew point temperature ratio', false, 1), ('B', 'Relative humidity', true, 2), ('C', 'Absolute humidity ratio', false, 3), ('D', 'Humidity ratio', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A water storage tank has a square hole of side 2 cm at its bottom. A plumber, unaware of the hole, admits water into the tank at a constant rate of √2 litre per second. Up to what height can water remain in the tank? (g = 10 m/s²)', 'The level rises until the outflow through the hole equals the inflow; after that the height stays constant.
Velocity of efflux (Torricelli): v = √(2gh). Outflow Q = a v = a√(2gh).
Area of hole a = 2 cm x 2 cm = 4 cm² = 4 x 10^-4 m². Inflow Q = √2 litre/s = √2 x 10^-3 m³/s.
√(2gh) = Q/a = √2 x 10^-3 / 4 x 10^-4 = 3.536 m/s, so 2gh = 12.5 m²/s² and h = 12.5/(2 x 10) = 0.625 m.
The water can remain at a height of 62.5 cm (ideal orifice; with a discharge coefficient Cd < 1 the level would be higher).', null, '[{"point": "Steady level when outflow through the hole equals inflow: a√(2gh) = Q (Torricelli''s theorem, ideal orifice)", "marks": 1.5}, {"point": "a = 0.02 x 0.02 = 4 x 10^-4 m²; Q = √2 x 10^-3 m³/s", "marks": 1}, {"point": "√(2gh) = √2 x 10^-3/(4 x 10^-4) = 3.54 m/s, so 2gh = 12.5", "marks": 1}, {"point": "h = 12.5/20 = 0.625 m (62.5 cm)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A bubble rises from the bottom of a lake to the surface, and its radius doubles at the surface. The atmospheric pressure is equal to that of a column of water of height H. Show how you can calculate the depth ''h'' of the lake using Boyle''s law.', 'Assume the temperature of the air in the bubble stays constant (Boyle''s law: pV = constant) and neglect surface tension.
At the bottom of the lake (depth h): pressure p1 = atmospheric + water column = ρgH + ρgh = ρg(H + h); volume V1 = (4/3)πr³.
At the surface: pressure p2 = ρgH; radius 2r, so volume V2 = (4/3)π(2r)³ = 8V1.
Boyle''s law: p1V1 = p2V2 → ρg(H + h)V1 = ρgH x 8V1 → H + h = 8H → h = 7H.
So the lake is seven times the height of the water column equal to atmospheric pressure (about 7 x 10.3 = 72 m).', null, '[{"point": "Pressure at the bottom p1 = ρg(H + h); at the surface p2 = ρgH (temperature assumed constant)", "marks": 1.5}, {"point": "Volumes: V2 = (4/3)π(2r)³ = 8 V1", "marks": 1}, {"point": "Boyle''s law p1V1 = p2V2: ρg(H + h)V1 = ρgH x 8V1", "marks": 1.5}, {"point": "H + h = 8H, so h = 7H", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is biofuel? Explain two types of biofuel that are used in modern vehicles.', 'A biofuel is a fuel produced from biomass - recently living organic matter such as crops, wood, agricultural and food wastes, animal fats or algae - rather than from fossil deposits. It is renewable and, because the CO2 released on burning was absorbed by the plants while growing, its net carbon emission is lower than that of petrol or diesel.
1. Bioethanol: ethyl alcohol made by fermenting the sugars in sugarcane, maize, wheat or (second generation) cellulose from crop residues, followed by distillation. It is blended with petrol - E10 or E20 in ordinary petrol cars, up to E85 or E100 in flexible-fuel vehicles. It has a high octane number and burns cleaner, but has a lower calorific value than petrol and can attack some rubber and plastic parts.
2. Biodiesel: fatty acid methyl esters produced by transesterification of vegetable oils (jatropha, rapeseed, soybean, palm), animal fats or used cooking oil with methanol and a catalyst (glycerine is the by-product). It is used in compression-ignition engines, pure (B100) or blended with diesel (B5, B20), with little or no engine modification; it lubricates well and reduces smoke, CO and hydrocarbons, but may thicken in cold weather.
(Biogas upgraded to biomethane, used like CNG, is another accepted example.)', null, '[{"point": "Biofuel: liquid or gaseous fuel made from biomass (plants, crops, organic wastes, algae) - renewable, close to carbon-neutral", "marks": 1}, {"point": "Bioethanol: made by fermenting sugar/ starch (sugarcane, maize) or cellulose; blended with petrol (E10, E20, E85 in flex-fuel vehicles); high octane", "marks": 2}, {"point": "Biodiesel: fatty acid methyl esters made by transesterification of vegetable oils (jatropha, rapeseed, palm), animal fats or used cooking oil with methanol; used in diesel engines pure (B100) or blended (B5, B20); (biogas/ CNG-type biomethane also acceptable)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Illustrate a simple line diagram of a hydraulic machine. List any five basic components of a simple hydraulic machine. Give three examples of hydraulics applications in modern industries.', 'Line diagram (described): an oil tank (reservoir) with a filter feeds a pump driven by an electric motor. From the pump the pressure line passes a pressure relief valve (returning excess oil to the tank) and goes to a 4/3 direction control valve. The valve sends oil to one side of a double-acting cylinder, whose piston and rod move the load, while oil from the other side returns through the valve to the tank. (Equally, a simple hydraulic press: a small plunger and a large ram connected by a pipe filled with oil, F/a = W/A by Pascal''s law.)
Basic components (any five): (1) reservoir or tank; (2) pump (gear, vane or piston); (3) prime mover - electric motor or engine; (4) pressure relief valve; (5) direction control valve; (6) flow control valve; (7) actuator - hydraulic cylinder or hydraulic motor; (8) pipes and hoses; (9) filter; (10) hydraulic oil; (11) accumulator and pressure gauge.
Applications (any three): hydraulic presses for forging, stamping and moulding; earth-moving and construction machines such as excavators, loaders, cranes and tippers; vehicle and aircraft brakes, power steering and landing gear; lifts, jacks and dock levellers; machine-tool feeds and clamping; plastic injection moulding machines; turbine governors and gate operation in hydropower plants.', null, '[{"point": "Line diagram: reservoir - pump (driven by motor) - relief valve - direction control valve - actuator (cylinder/ ram) and return line to tank; or a hydraulic press with small plunger and large ram connected by a pipe (Pascal''s law)", "marks": 1.5}, {"point": "Any five components: reservoir/ tank, pump, prime mover (motor/ engine), pressure relief valve, direction control valve, flow control valve, actuator (cylinder or hydraulic motor), pipes/ hoses, filter, hydraulic fluid (oil), accumulator, gauge", "marks": 2}, {"point": "Any three applications: hydraulic presses (forging, stamping), excavators/ cranes/ dump trucks, aircraft and vehicle brakes and power steering, injection moulding, lifts and jacks, machine tool feeds, hydropower turbine governors and gates", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Lots of fuel wood is used in manufacturing red bricks, which are popularly used in construction in Bhutan. This leads to a burden on forest resources as well as the production of carbon dioxide, which is contributing to global warming. To discourage the use of such imported materials, whose production is hazardous to the environment, the Government of Bhutan would like to encourage the use of local, environmentally friendly materials in the booming construction industry.

1. Suggest what construction materials you would like to produce in Bhutan to replace these red bricks without adversely affecting the environment. (20 marks)', 'I would promote walling materials that need no firing with fuel wood and use local raw materials:
1. Cement-sand and concrete hollow or solid blocks made with vibro-compacting machines - sand and aggregate are available from river beds and quarries, and cement is made in Bhutan; hollow blocks are lighter, faster to lay and insulate better.
2. Fly-ash and slag blocks or bricks - using fly ash and slag from industries (ferro-alloy and steel plants, or imported fly ash) with lime or cement, cured by water or steam instead of being fired, which also uses industrial waste.
3. Compressed stabilised earth blocks (CSEB) - local soil mixed with 5-10% cement or lime and pressed in manual or hydraulic presses, cured for about four weeks; cheap and suited to rural areas.
4. Autoclaved aerated concrete (AAC) blocks - light, insulating and earthquake-friendly, for larger urban buildings (the autoclave can use electricity from hydropower).
5. Traditional materials improved: rammed earth and stone masonry, which suit Bhutanese architecture, and engineered timber or bamboo panels from sustainably managed forests; gypsum boards for partitions.
These materials avoid fuel wood, cut CO2 emissions and forest loss, reduce imports, and give strength, thermal insulation and earthquake resistance comparable to or better than red bricks. Quality would be ensured by standard specifications and testing of compressive strength, water absorption and dimensions, and electricity (clean hydropower) would be used wherever energy is needed for crushing, mixing or curing.', null, '[{"point": "Suitable materials named and described: fly-ash or cement-sand (concrete) hollow/ solid blocks, compressed stabilised earth blocks (CSEB), autoclaved aerated concrete (AAC) blocks, stone masonry, rammed earth, timber/ bamboo panels, gypsum boards", "marks": 8}, {"point": "Why they suit Bhutan: local raw materials (sand, stone, soil, fly ash/ slag from industries, gypsum), no fuel wood - cold pressing or curing; lower CO2; good strength and insulation; traditional rammed earth/ stone fits Bhutanese architecture", "marks": 6}, {"point": "Production and quality: simple machines (hydraulic/ manual block presses, vibro-compactors), quality standards and testing (compressive strength, water absorption), use of hydro-electricity where energy is needed, waste reuse", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan building-material industries, schemes and policies given in general terms: expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2010-case1', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Lots of fuel wood is used in manufacturing red bricks, which are popularly used in construction in Bhutan. This leads to a burden on forest resources as well as the production of carbon dioxide, which is contributing to global warming. To discourage the use of such imported materials, whose production is hazardous to the environment, the Government of Bhutan would like to encourage the use of local, environmentally friendly materials in the booming construction industry.

2. How would you involve the local population in such industries in a way that helps reduce unemployment? (15 marks)', '1. Set up small and medium block-making units in each dzongkhag close to sand, soil and stone sources and to construction sites, using simple, labour-intensive machines (manual or small hydraulic presses, mixers, vibro-compactors) so that each unit employs many local people.
2. Organise local youth, women and farmers into cooperatives or community enterprises so that the income stays in the village, and allow off-season farm workers to join.
3. Train people: short courses with technical training institutes and engineering colleges in block making, mixing proportions, curing, quality testing, masonry with the new blocks, machine maintenance and basic business management; apprenticeships with established producers.
4. Support the units: soft loans and credit through banks and government enterprise schemes, common facility centres with testing equipment, help in getting quarry and sand permits, and simple product standards.
5. Link them to markets: government agencies, local governments and housing projects buy their products, which gives them a steady demand. Construction workers trained to build with the new materials also find jobs, so unemployment falls in both production and construction.', null, '[{"point": "Small and cottage units close to raw materials and villages; cooperatives/ community enterprises; labour-intensive simple machines", "marks": 5}, {"point": "Skills training (block making, masonry, quality testing, business skills) with TTIs/ CST; youth and women; apprenticeships", "marks": 5}, {"point": "Finance and support: soft loans (e.g. through BDBL/ priority-sector schemes), common facilities, raw material access, buy-back/ market linkage, entrepreneurship programmes", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan building-material industries, schemes and policies given in general terms: expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2010-case1', 2, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Lots of fuel wood is used in manufacturing red bricks, which are popularly used in construction in Bhutan. This leads to a burden on forest resources as well as the production of carbon dioxide, which is contributing to global warming. To discourage the use of such imported materials, whose production is hazardous to the environment, the Government of Bhutan would like to encourage the use of local, environmentally friendly materials in the booming construction industry.

3. How would you encourage the local builders to use the materials that you are proposing to produce locally? (15 marks)', '1. Show that the materials work: build demonstration houses and public buildings with them, publish test results on strength, durability, thermal insulation and cost, and hold workshops and site visits for builders, engineers, architects and house owners.
2. Make them standard: include the blocks in the building code, standard specifications and the schedule of rates used for estimates, so that designers specify them and approvals are easy; require government and donor-funded buildings to use them first; add them to green-building guidelines.
3. Make them cheaper and easy to get: keep prices competitive through efficient production, give tax or duty relief and subsidies at the start, and discourage fuel-wood-fired bricks (for example by levies or by restricting imports) so that the local materials are more attractive; ensure a reliable supply with consistent quality.
4. Train masons and contractors in laying the new blocks (mortar, reinforcement, finishing) and give technical support on site.
5. Promote them as part of Bhutan''s environmental conservation and carbon-neutral commitment and as ''Made in Bhutan'' products that keep money and jobs in the country.', null, '[{"point": "Awareness and demonstration: model/ demonstration buildings, test results (strength, insulation, cost), workshops for builders, engineers and owners", "marks": 5}, {"point": "Policy and standards: include the materials in building codes, schedules of rates and specifications; government buildings to use them first; green-building rules", "marks": 5}, {"point": "Economic incentives and supply: competitive price, tax/ duty relief, subsidies or levies on fuel-wood bricks, reliable supply and quality, training of masons, after-sales technical support", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan building-material industries, schemes and policies given in general terms: expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2010-case1', 3, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
The Government of Bhutan is planning to produce ten thousand megawatts of hydropower by 2020. We are also aware of the harsh reality of the ever-receding Himalayan glaciers due to global warming. Most of the perennial rivers proposed to run these power plants in Bhutan originate from Himalayan glacial lakes. The unprecedented economic development that would come to Bhutan by exporting this huge amount of energy would be in grave danger if these rivers dry up.
You are a planner and manager.

1. As a planner and manager, what would you suggest to the Government to sustain future development if the glacier-fed rivers that run the hydropower plants dry up? (25 marks)', 'Bhutan''s plan in 2010 was to develop 10 000 MW of hydropower and export most of it; that income depends on rivers fed partly by glaciers that are receding. To sustain development I would suggest:
1. Protect and understand the water resource: keep the forest cover and conserve watersheds (which also feed rivers through monsoon rain and groundwater), monitor glaciers, glacial lakes and river flows, study climate scenarios before approving each project, and install glacial lake outburst flood (GLOF) early-warning systems. Design new plants for future flows - with storage reservoirs or pondage to save monsoon water for the dry season, and with sediment management.
2. Diversify the economy so that it does not depend on one export: develop high-value, low-volume tourism, organic and niche agriculture, agro-processing, IT and services, and clean manufacturing that uses electricity within the country (adding value to exports instead of exporting raw power).
3. Diversify the sources of energy and revenue: develop solar, wind, small and mini hydro and biomass, and sign regional power-trade agreements so that Bhutan can import as well as export.
4. Save and invest the hydropower income: put part of the revenue in a stabilisation or sovereign wealth fund, repay debt, and invest in education, health and skills so that people can earn in other sectors.
5. Act on climate: keep Bhutan carbon-neutral, take part in international climate negotiations and access adaptation funds, and cooperate with neighbouring countries on Himalayan river basin management.', null, '[{"point": "Protect the water resources: watershed and forest conservation, glacier and glacial-lake monitoring, GLOF early warning, river flow and climate data, climate-resilient design of plants (reservoir storage, run-of-river with pondage, sediment management)", "marks": 7}, {"point": "Diversify the economy: tourism (high value), agriculture and organic products, IT and services, small and medium industries, mining and manufacturing using clean power - less dependence on hydropower export revenue", "marks": 7}, {"point": "Diversify the energy base and exports: solar, wind, small hydro, biomass; energy efficiency; regional power trade agreements", "marks": 6}, {"point": "Financial and human capital: save part of hydropower revenue in a wealth/ stabilisation fund, invest in education and skills, regional/ global climate action and adaptation funds", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Case printed ''10 000 MW by 2010''; the official target was 10 000 MW by 2020 (Dialogue Earth, https://dialogue.earth/en/energy/bhutan-failed-hydropower-goal-and-geopolitics-of-energy/) and was not met: case kept as the 2010 plan. Energy figures given in general terms: expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2010-case2', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
The Government of Bhutan is planning to produce ten thousand megawatts of hydropower by 2020. We are also aware of the harsh reality of the ever-receding Himalayan glaciers due to global warming. Most of the perennial rivers proposed to run these power plants in Bhutan originate from Himalayan glacial lakes. The unprecedented economic development that would come to Bhutan by exporting this huge amount of energy would be in grave danger if these rivers dry up.
You are a planner and manager.

2. How would you ensure internal energy security for Bhutan if we are left without hydropower? (25 marks)', 'Energy security means having enough reliable and affordable energy for the country''s own needs even if hydropower declines. My suggestions:
1. Develop other renewable sources: solar photovoltaic (rooftop on homes and offices, ground-mounted and floating plants), wind farms at identified windy sites, small and micro hydro on rain- and spring-fed streams, biomass (sustainable fuel wood, briquettes) and biogas from animal and kitchen wastes; study geothermal potential. Add energy storage - batteries and pumped storage - to make solar and wind supply firm.
2. Reduce and manage demand: energy-efficient lighting, appliances and motors; insulated, passive-solar buildings suited to the cold climate; efficient cook stoves and heaters; energy audits and standards for industries; time-of-day tariffs to flatten peaks.
3. Strengthen the grid and trade: a reliable national grid with interconnections so that power can be imported from neighbouring countries during shortages; keep reserve capacity and strategic stocks of petroleum fuels and LPG for emergencies.
4. Plan and build capacity: an integrated energy policy and master plan based on good data, training of engineers and technicians, research in renewable technologies, incentives for private and community investment, and decentralised village energy systems for remote areas.
5. Use energy wisely in transport: public transport and, where electricity supply is clean and secure, electric vehicles; otherwise efficient vehicles and fuel standards.
With a mix of sources, efficient use and regional cooperation, Bhutan''s own needs - which are small compared with the export potential - can be met securely.', null, '[{"point": "Alternative renewable supply: solar PV (rooftop, ground-mounted, floating), wind (identified sites), small/ micro hydro on spring- and rain-fed streams, biomass and biogas, possibly geothermal; with storage (batteries, pumped storage)", "marks": 8}, {"point": "Demand side: energy efficiency (LED lighting, efficient motors, insulated buildings), efficient cook stoves, electric vehicles only with clean supply, energy audits in industries", "marks": 6}, {"point": "Grid and trade: strong national grid, cross-border import agreements (India, Nepal, Bangladesh), reserve capacity and fuel storage for emergencies", "marks": 5}, {"point": "Planning and institutions: energy policy and master plan, data, research, training of engineers, private investment and incentives, community energy schemes", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Case printed ''10 000 MW by 2010''; the official target was 10 000 MW by 2020 (Dialogue Earth, https://dialogue.earth/en/energy/bhutan-failed-hydropower-goal-and-geopolitics-of-energy/) and was not met: case kept as the 2010 plan. Energy figures given in general terms: expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2010-case2', 2, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Brass is an alloy of', null, 'Brass is copper with zinc (typically 10-40% Zn); bronze is copper with tin; copper-nickel is cupronickel; copper-aluminium is aluminium bronze.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Copper and aluminium', false, 1), ('B', 'Copper and zinc', true, 2), ('C', 'Copper and nickel', false, 3), ('D', 'Copper and tin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Cast iron is an iron-carbon alloy whose carbon content is generally in the range of', null, 'Iron with more than about 2% carbon is cast iron (commercially about 2-4.5%); steels contain up to about 2% carbon (most below 1.5%).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.8 to 1.5%', false, 1), ('B', '0.008 to 0.3%', false, 2), ('C', '2 to 4.5%', true, 3), ('D', '0.3 to 0.8%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following engineering materials is a synthetic composite?', null, 'GFRP is a man-made composite - glass fibres (reinforcement) in a polymer matrix; brass and stainless steel are alloys, and nylon is a single polymer.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stainless steel', false, 1), ('B', 'Glass-fibre reinforced plastic (GFRP)', true, 2), ('C', 'Nylon', false, 3), ('D', 'Brass', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Shear stress is the stress that acts', null, 'Shear stress τ = F/A acts tangentially to the area; tensile and compressive stresses are normal (perpendicular) stresses; equal all-round pressure is hydrostatic stress.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Perpendicular to the surface, pushing it together', false, 1), ('B', 'Parallel (tangential) to the surface on which it acts', true, 2), ('C', 'Equally in all directions, as in a fluid at rest', false, 3), ('D', 'Perpendicular to the surface, pulling it apart', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An ideal gas expands from volume V1 to V2 by three different processes starting from the same state: isobaric, isothermal and adiabatic. The work done by the gas is', null, 'On a p-V diagram from the same starting point, the isobaric line stays highest, the isothermal falls below it and the adiabatic (steeper) falls lowest; work = area under the curve, so isobaric > isothermal > adiabatic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Maximum in the isobaric process', true, 1), ('B', 'Maximum in the isothermal process', false, 2), ('C', 'Maximum in the adiabatic process', false, 3), ('D', 'The same in all three processes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
commit;

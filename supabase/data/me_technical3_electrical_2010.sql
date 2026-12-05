-- ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'electrical-engineering', 'Electrical Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'electrical-engineering-2025') is null then raise exception 'unknown specialisation electrical-engineering-2025'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The unit of resistivity (of a conductor material) is:', null, 'R = ρl/A, so ρ = RA/l has the unit ohm x m²/m = ohm-metre (Ω m).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ohm/m', false, 1), ('B', 'ohm/m²', false, 2), ('C', 'ohm', false, 3), ('D', 'ohm-m', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following materials has a negative temperature coefficient of resistance?', null, 'Carbon (like semiconductors and insulators) has a negative temperature coefficient: its resistance falls as temperature rises; metals have a positive one.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'copper', false, 1), ('B', 'carbon', true, 2), ('C', 'brass', false, 3), ('D', 'aluminium', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Superposition Theorem can be applied only to circuits having ……….. elements.', null, 'Superposition needs linearity (and bilateral elements): responses to each source can then be added.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'non-linear', false, 1), ('B', 'passive', false, 2), ('C', 'linear bilateral', true, 3), ('D', 'resistive', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A diesel-electric generating set supplies an output of 25 kW. The calorific value of the fuel oil used is 12,500 kcal/kg. If the overall efficiency of the unit is 35%, the mass of oil required per hour will be:', null, 'Output 25 kWh = 25 x 860 = 21,500 kcal; input = 21,500/0.35 = 61,429 kcal; oil = 61,429/12,500 = 4.91 kg per hour.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25 kg', false, 1), ('B', '60.2 kg', false, 2), ('C', '0.2 kg', false, 3), ('D', '4.91 kg', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a hydroelectric generating station, the mean head available is 400 m. If the overall efficiency of the generating station is 0.7, how many litres of water will be required to generate 1 kWh of electric energy, assuming one litre of water to have a mass of 1 kg?', null, '1 kWh = 3.6 x 10^6 J = m g H η; m = 3.6 x 10^6 / (9.81 x 400 x 0.7) = 1310 kg, i.e. about 1310 litres.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '400 kg', false, 1), ('B', '917 kg', false, 2), ('C', '1310 kg', true, 3), ('D', '360 kg', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If a 220 V heater is used on a 110 V supply, the heat produced will be …….. as much.', null, 'P = V²/R: halving the voltage gives (1/2)² = one-fourth of the heat.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'one-half', false, 1), ('B', 'four times', false, 2), ('C', 'one-fourth', true, 3), ('D', 'twice', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Fig. 1 below (C1 = 1 µF and C2 = 2 µF in series across a 300 V d.c. supply), the voltage across capacitor C1 will be:', null, 'Series capacitors share voltage inversely to capacitance: V1 = 300 x C2/(C1 + C2) = 300 x 2/3 = 200 V.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), '/papers/me/tech3-electrical-2010-capacitors.png')
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '200 V', true, 1), ('B', '300 V', false, 2), ('C', '100 V', false, 3), ('D', '150 V', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Permeability in a magnetic circuit corresponds to ……….. in an electric circuit.', null, 'Magnetic circuit: flux, mmf, reluctance and permeability correspond to current, emf, resistance and conductivity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'reluctivity', false, 1), ('B', 'conductivity', true, 2), ('C', 'conductance', false, 3), ('D', 'resistivity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a d.c. generator, the generated e.m.f. is directly proportional to the:', null, 'E = PΦZN/(60A): for a given machine and speed, E is directly proportional to the flux per pole.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'number of armature parallel paths', false, 1), ('B', 'number of dummy coils', false, 2), ('C', 'field current', false, 3), ('D', 'pole flux', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '…………states that "electromagnetically induced current always flows in such direction that the action of the magnetic field set up by it tends to oppose the very cause which produces it".', null, 'Lenz''s law: the induced current opposes the change that produces it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lenz''s Law', true, 1), ('B', 'Gauss Law', false, 2), ('C', 'Reciprocity Theorem', false, 3), ('D', 'Millman''s Theorem', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The phenomenon of conduction of electricity without resistance at very low temperatures is called:', null, 'Superconductivity: resistance falls to zero below a critical temperature.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'poor conductivity', false, 1), ('B', 'superconductivity', true, 2), ('C', 'none of the above', false, 3), ('D', 'relative conductivity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The equation (d²x/dt²) + 2(dx/dt) + sin x = f(t) represents a:', null, 'The sin x term makes the equation non-linear in x.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'discrete system', false, 1), ('B', 'non-linear system', true, 2), ('C', 'time-varying system', false, 3), ('D', 'linear system', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Table 1 below represents the truth table for a 2-input ………. logic gate.
Table 1 (inputs A, B -> output Y): 0, 0 -> 0; 0, 1 -> 1; 1, 0 -> 1; 1, 1 -> 1', null, 'The output is 1 when either or both inputs are 1: OR gate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'OR', true, 1), ('B', 'NOT', false, 2), ('C', 'AND', false, 3), ('D', 'NAND', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The root locus is a plot of the characteristic equation of a closed loop system as a function of the gain. It incorporates both the transient response and the frequency response methods. The main objective of drawing/plotting the root locus is to find the:', null, 'The root locus shows how the closed-loop poles (roots of the characteristic equation) move as the gain or another parameter varies; stability and transient behaviour are read from it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'time response of the system', false, 1), ('B', 'stability of the system', false, 2), ('C', 'roots of the characteristic equation for different values of the system parameters', true, 3), ('D', 'frequency response of the system', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the equation P = √3VI cos Φ, which represents power in a 3-phase system, Φ is the angle between:', null, 'Φ is the power-factor angle between the phase voltage and the phase current; √3 VL IL already converts line quantities.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'phase voltage and line current', false, 1), ('B', 'phase voltage and phase current', true, 2), ('C', 'line voltage and phase current', false, 3), ('D', 'line voltage and line current', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In an a.c. circuit, the ratio kW/kVA represents:', null, 'Power factor = true power/ apparent power = kW/kVA.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'form factor', false, 1), ('B', 'load factor', false, 2), ('C', 'power factor', true, 3), ('D', 'diversity factor', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If three similar resistors are connected in star across 400 V, 3-phase lines with a line current of 5 A, the value of each resistor will be:', null, 'Phase voltage = 400/√3 = 230.9 V; in star the phase current equals the line current, so R = 230.9/5 = 46.2 Ω.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '46.2 Ω', true, 1), ('B', '2000 Ω', false, 2), ('C', '26.6 Ω', false, 3), ('D', '80 Ω', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A Wheatstone Bridge is a device suitable for the measurement of:', null, 'The Wheatstone bridge suits medium resistances (about 1 Ω to 100 kΩ); low ones use a Kelvin double bridge, high ones a megger.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'none of the above', false, 1), ('B', 'very low resistance', false, 2), ('C', 'medium resistance', true, 3), ('D', 'very high resistance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'From the point of view of safety, the resistance of an earthing electrode should be:', null, 'A low earth resistance lets fault current flow easily to operate protection and keeps touch voltages low.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'low', true, 1), ('B', 'high', false, 2), ('C', 'very high', false, 3), ('D', 'medium', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The source of emission of electrons in a CRT (Cathode Ray Tube) is:', null, 'Electrons come from a heated cathode coated with barium and strontium oxides (thermionic emission).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a barium and strontium oxide coated cathode', true, 1), ('B', 'PN junction diode', false, 2), ('C', 'accelerating anodes', false, 3), ('D', 'post-accelerating anodes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In order for the a.c. bridge given in Fig. 3 to be balanced, which of the following conditions apply?', null, 'At balance no current flows in the detector, so I1 = I3 and I2 = I4, and Z1Z4 = Z2Z3 in both magnitude and angle (θ1 + θ4 = θ2 + θ3).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), '/papers/me/tech3-electrical-2010-bridge.png')
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'I1 = I3 and I2 = I4', false, 1), ('B', 'Z1Z4 = Z2Z3', false, 2), ('C', '∠θ1 + ∠θ4 = ∠θ2 + ∠θ3', false, 3), ('D', 'all of the above', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The necessity for interrupting small inductive current arises while disconnecting transformers on no-load. When interrupting such low inductive currents, the rapid deionization of contact space and blast effect may cause the current to be interrupted before its natural zero. The phenomenon of interruption of current before its natural zero is called:', null, 'Current chopping: interruption before natural current zero, which can cause high overvoltages.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'current balancing', false, 1), ('B', 'current chopping', true, 2), ('C', 'none of the above', false, 3), ('D', 'current disruption', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The rated normal current of a circuit breaker is the ……….. value of current which the circuit breaker can carry continuously and with temperature rise of the various parts within specified limits.', null, 'The rated normal current is the r.m.s. value the breaker carries continuously within its temperature-rise limits.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'rms', true, 1), ('B', 'highest', false, 2), ('C', 'lowest', false, 3), ('D', 'specified', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT TRUE about SF6 circuit breakers?', null, 'Pure SF6 is non-toxic, but arcing produces toxic decomposition products (e.g. sulphur fluorides), so d is not true.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'there is no over-voltage problem', false, 1), ('B', 'there is no danger of fire or explosion', false, 2), ('C', 'requirement of SF6 gas is small due to re-circulation', false, 3), ('D', 'SF6 gas is non-poisonous under any circumstance', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The 1020 MW Tala Hydroelectric Project has ………. generators in the underground power house:', null, 'Tala (2006-07) has six 170 MW Pelton generating units in an underground powerhouse.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'four 255 MW', false, 1), ('B', 'six 170 MW', true, 2), ('C', 'ten 102 MW', false, 3), ('D', 'two 510 MW', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Two capacitors A and B are connected in series across a 100 V supply and it is observed that the potential differences across them are 60 V and 40 V respectively. A capacitor of 2 µF capacitance is then connected in parallel with capacitor A and the potential difference across capacitor B rises to 90 V. Calculate the values of capacitors A and B. Draw appropriate circuit diagrams to illustrate your answer. (5 marks)', 'Diagrams: (1) A and B in series across the 100 V supply; (2) the same circuit with a 2 µF capacitor connected in parallel with A.
In series both capacitors carry the same charge Q = CV.
First case: CA x 60 = CB x 40, so CA = (2/3) CB.
Second case: B has 90 V, so the parallel group (CA + 2 µF) has 100 - 90 = 10 V: (CA + 2) x 10 = CB x 90, so CA + 2 = 9 CB.
Substituting: (2/3) CB + 2 = 9 CB, so (25/3) CB = 2 and CB = 0.24 µF; CA = (2/3)(0.24) = 0.16 µF.
Check: 0.16 and 0.24 µF in series on 100 V give VA = 100 x 0.24/0.40 = 60 V; with 2 µF added, VB = 100 x 2.16/2.40 = 90 V.', null, '[{"point": "Circuit diagrams: A and B in series across 100 V; then 2 µF in parallel with A", "marks": 1}, {"point": "First condition: same charge, CA x 60 = CB x 40, so CA = (2/3) CB", "marks": 1.5}, {"point": "Second condition: (CA + 2) x 10 = CB x 90, so CA + 2 = 9 CB", "marks": 1.5}, {"point": "Solve: CB = 0.24 µF, CA = 0.16 µF (with check)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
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
  values ('ME', 'short_answer', 'Answer the following on corona in transmission lines.

a) What is corona loss in transmission lines? (1 mark)', 'a) When the voltage of an overhead line is high enough, the electric field at the conductor surface exceeds the dielectric strength of the surrounding air (about 30 kV/cm peak). The air near the conductor ionises, giving a faint violet glow, a hissing noise and ozone. This is corona, and the power it dissipates is the corona loss.', null, '[{"point": "Corona: ionisation of the air around a conductor when the surface field exceeds the breakdown strength of air (about 30 kV/cm peak), with violet glow, hissing, ozone; the power dissipated is corona loss", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-electrical2010-s2', 1, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on corona in transmission lines.

b) List and briefly explain any three factors that affect corona loss. (3 marks)', 'b) Factors: (1) Line voltage - corona starts above the disruptive critical voltage and the loss increases roughly as (V - Vd)² (Peek''s formula), so it rises sharply on high-voltage lines. (2) Conductor size and surface - a larger diameter (or bundled conductors) lowers the surface field and the loss; stranded, rough, dirty or damaged surfaces raise local stress and increase it. (3) Spacing between conductors - larger spacing lowers the field and reduces corona. (4) Atmospheric conditions - low air density (high altitude, high temperature), rain, fog, snow and humidity lower the breakdown strength and increase the loss. (5) Frequency - the loss is proportional to (f + 25).', null, '[{"point": "Any three, 1 mark each: supply voltage (loss rises sharply above the critical voltage, ∝ (V - Vd)²); conductor size/ surface (larger diameter or smooth surface reduces it; stranded/ dirty/ rough surfaces increase it); spacing between conductors (larger spacing reduces it); atmospheric conditions (air density, rain, fog, humidity, altitude increase it); frequency (∝ f + 25)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-electrical2010-s2', 2, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on corona in transmission lines.

c) What is disruptive critical voltage? (1 mark)', 'c) The disruptive critical voltage is the minimum phase-to-neutral voltage at which the electric field at the conductor surface reaches the breakdown strength of air, so that corona just begins: Vd = m0 g0 δ r ln(d/r) kV, where g0 is about 30 kV/cm peak (21.1 kV/cm r.m.s.), δ is the air density factor, m0 the irregularity factor, r the conductor radius and d the spacing. (Visual corona starts at a somewhat higher voltage.)', null, '[{"point": "Disruptive critical voltage: the minimum phase-to-neutral voltage at which the field at the conductor surface reaches the breakdown strength of air and corona starts; Vd = m0 g0 δ r ln(d/r)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-electrical2010-s2', 3, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A circuit consists of four 100 W lamps connected in parallel across a 230 V supply. Inadvertently, a voltmeter has been connected in series with the lamps (the voltmeter in one supply lead, the four lamps in parallel as the load). The resistance of the voltmeter is 1500 Ω and that of the lamps under the conditions stated is six times their value when burning normally. What will be the reading of the voltmeter? (5 marks)', 'Resistance of one lamp burning normally: R = V²/P = 230²/100 = 529 Ω.
Under the stated conditions (lamps barely lit, filaments cold) each lamp has 6 x 529 = 3174 Ω; four in parallel give 3174/4 = 793.5 Ω.
The voltmeter (1500 Ω) is in series with this load across 230 V: I = 230/(1500 + 793.5) = 230/2293.5 = 0.1003 A.
The voltmeter reads the voltage across its own resistance: V = 0.1003 x 1500 ≈ 150.4 V, i.e. about 150 V (the lamps get only about 80 V and hardly glow).', null, '[{"point": "Normal lamp resistance R = V²/P = 230²/100 = 529 Ω", "marks": 1.5}, {"point": "Cold/ dim resistance 6 x 529 = 3174 Ω each; four in parallel = 793.5 Ω", "marks": 1.5}, {"point": "Series circuit: I = 230/(1500 + 793.5) = 0.1003 A; voltmeter reading = I x 1500 ≈ 150 V", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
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
  values ('ME', 'passage', 'Q1. The Utility Company has planned for the improvement and up-gradation of the power transmission and distribution for the Mega City in view of its accelerated growth over the recent years. The Utility, while preparing the plan, has submitted the proposal as follows:
- Construction of a 400 kV double circuit ring-main transmission network connecting major Substations A, B, C and D, all of which will be located in the outskirts of the city;
- The 220 kV system has been chosen as the transmission feeders to the City load centres emanating from those four main substations;
- The power from the two thermal stations (TS1 and TS2) is planned for connecting to Substation B at 400 kV, while the 1500 MW hydroelectric power station located at a distance of 800 km is planned for connecting with Substation D through an HVDC bipole link;
- A large nuclear power station already supplying power to another distant city via a 765 kV double circuit line is planned for connecting to the ring-main Substation C through a Loop-In-Loop-Out (LILO) arrangement, and this substation also feeds the nearby industrial load at 132 kV.
Given the above information, answer the following.

Question 1: Draw a conceptual single-line diagram of the power supply network being proposed for the mega city. Show the schematics for the HVDC and LILO connections to the ring-main system. (20 marks)', 'The diagram shows four 400 kV substations A, B, C and D on the outskirts joined in a closed ring by 400 kV double-circuit lines (A-B, B-C, C-D, D-A), each substation with its 400 kV bus, breakers and isolators.
Substation B: incoming 400 kV lines from thermal stations TS1 and TS2, each through its generator step-up transformer (e.g. 21/400 kV).
Substation D: the 1500 MW hydro station is connected through an HVDC bipole: at the sending end the generators feed a 400 kV AC bus, converter transformers and a 12-pulse rectifier for each pole; a ±500 kV (typical) two-pole overhead DC line about 800 km long with smoothing reactors and earth electrodes at each end; at D an inverter station (converter valves, converter transformers, AC harmonic filters and capacitor banks for reactive power) feeds the 400 kV bus.
Substation C: the existing 765 kV double-circuit line from the nuclear station to the distant city is cut and both circuits are looped in to C''s 765 kV bus and looped out again towards the city (LILO: two circuits in, two out); 765/400 kV interconnecting transformers (ICTs) connect C''s 765 kV bus to the 400 kV ring; a 400/132 kV transformer feeds the 132 kV bus supplying the nearby industrial load.
From each of A, B, C and D, 400/220 kV transformers feed 220 kV buses, from which 220 kV lines run to the city load-centre substations (220/66 or 220/33 kV).', null, '[{"point": "400 kV double-circuit ring connecting substations A-B-C-D (closed ring) with bus bars and breakers", "marks": 5}, {"point": "TS1 and TS2 with generator step-up transformers connected to substation B at 400 kV", "marks": 3}, {"point": "HVDC bipole: hydro station - converter (rectifier) station with converter transformers - two-pole DC line (+/-) 800 km with earth electrodes/ return - inverter station at D with filters and reactive compensation - 400 kV AC bus", "marks": 5}, {"point": "LILO: the existing 765 kV double-circuit line looped into and out of substation C (two incoming, two outgoing circuits), 765/400 kV ICTs; 400/132 kV transformer feeding industrial load", "marks": 4}, {"point": "220 kV feeders from each substation through 400/220 kV transformers to city load centres; neat labelling", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Paper printed ''200kV'' feeders; read as the standard 220 kV. Questions 1-3 ask for drawings: uploaded as photos."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-electrical2010-case1', 1, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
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
  values ('ME', 'passage', 'Q1. The Utility Company has planned for the improvement and up-gradation of the power transmission and distribution for the Mega City in view of its accelerated growth over the recent years. The Utility, while preparing the plan, has submitted the proposal as follows:
- Construction of a 400 kV double circuit ring-main transmission network connecting major Substations A, B, C and D, all of which will be located in the outskirts of the city;
- The 220 kV system has been chosen as the transmission feeders to the City load centres emanating from those four main substations;
- The power from the two thermal stations (TS1 and TS2) is planned for connecting to Substation B at 400 kV, while the 1500 MW hydroelectric power station located at a distance of 800 km is planned for connecting with Substation D through an HVDC bipole link;
- A large nuclear power station already supplying power to another distant city via a 765 kV double circuit line is planned for connecting to the ring-main Substation C through a Loop-In-Loop-Out (LILO) arrangement, and this substation also feeds the nearby industrial load at 132 kV.
Given the above information, answer the following.

Question 2: If the HVAC substations were to be built with a breaker-and-a-half bus-bar scheme, illustrate the working of such a scheme. What are its main advantages? (7 marks)', 'Scheme: two main bus bars (Bus 1 and Bus 2). Between them each ''diameter'' (bay) has three circuit breakers in series; two circuits (e.g. a line and a transformer) are connected at the two points between the breakers. So each circuit has one breaker of its own plus one shared (the middle, ''tie'' breaker) - one and a half breakers per circuit.
Working: normally all breakers and both buses are closed and energised, so each circuit is fed from both buses. For a fault on a circuit, its outer breaker and the tie breaker trip; the other circuit of the diameter stays in service. For a fault on a bus, all breakers connected to that bus trip and the bus is cleared, but every circuit remains supplied from the other bus. Any breaker can be isolated for maintenance without interrupting any circuit.
Advantages: high reliability and security of supply; flexible operation; bus faults and breaker maintenance cause no circuit outage; each circuit is protected by two breakers; cheaper than a double-bus double-breaker scheme (1.5 instead of 2 breakers per circuit). Disadvantages: more complex protection and control, and more breakers than single or double bus schemes.', null, '[{"point": "Diagram: two main buses; bays of three breakers in series between the buses, two circuits per bay (1.5 breakers per circuit)", "marks": 3}, {"point": "Working: normally all breakers closed, both buses energised; a fault on a circuit opens its two adjacent breakers; a bus fault clears that bus without loss of any circuit; any breaker can be taken out for maintenance without outage", "marks": 2}, {"point": "Advantages: high reliability and flexibility, no circuit lost for bus fault or breaker maintenance, each circuit fed from two sides; cheaper than double-bus double-breaker", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Paper printed ''200kV'' feeders; read as the standard 220 kV. Questions 1-3 ask for drawings: uploaded as photos."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-electrical2010-case1', 2, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Q1. The Utility Company has planned for the improvement and up-gradation of the power transmission and distribution for the Mega City in view of its accelerated growth over the recent years. The Utility, while preparing the plan, has submitted the proposal as follows:
- Construction of a 400 kV double circuit ring-main transmission network connecting major Substations A, B, C and D, all of which will be located in the outskirts of the city;
- The 220 kV system has been chosen as the transmission feeders to the City load centres emanating from those four main substations;
- The power from the two thermal stations (TS1 and TS2) is planned for connecting to Substation B at 400 kV, while the 1500 MW hydroelectric power station located at a distance of 800 km is planned for connecting with Substation D through an HVDC bipole link;
- A large nuclear power station already supplying power to another distant city via a 765 kV double circuit line is planned for connecting to the ring-main Substation C through a Loop-In-Loop-Out (LILO) arrangement, and this substation also feeds the nearby industrial load at 132 kV.
Given the above information, answer the following.

Question 3: For the substations to be constructed, the engineers will have to ensure that the earthing system is effective through validation of tests carried out over several periods of the year. If you were engaged as one of the engineers in the project, explain how the fall-of-potential method can be employed to ascertain the correct value of the earth resistance. Illustrate with the help of the circuit diagram and graphs. (15 marks)', 'Circuit: the earth electrode or grid under test (E) is disconnected from the system if possible. A current electrode C is driven into the ground in a straight line away from E, far enough to be outside its resistance area (typically 5-10 times the largest dimension of the grid, or tens of metres for a rod). A potential probe P is driven between E and C on the same line. An a.c. source (or earth tester) passes a current I through E, the soil and C, measured by an ammeter; a high-resistance voltmeter measures the voltage V between E and P.
Procedure: with I flowing, P is moved in steps (e.g. every 10% of the distance EC) from E towards C and V is read at each position; the apparent resistance R = V/I is calculated and plotted against the distance of P from E.
Graph: R rises steeply near E (P inside E''s resistance area), then flattens into a plateau over the middle part, and rises again as P enters C''s resistance area. The flat part gives the true earth resistance. For a hemispherical electrode in uniform soil the correct value is at about 61.8% (the ''62% rule'') of the distance EC; readings at 52%, 62% and 72% of EC that agree within a few percent confirm it. If no plateau appears, C is moved farther away.
Validation over the year: the test is repeated in the dry (winter) and wet (monsoon) seasons and in different directions, because soil moisture and temperature change the resistance; the highest (dry-season) value must meet the design limit (e.g. below about 1 Ω for a large EHV substation); results are recorded and the grid is improved (more rods, treatment) if needed.', null, '[{"point": "Circuit: earth electrode/ grid E under test, current electrode C driven at a distance (e.g. 5-10 times the grid''s largest dimension), potential probe P between them on a straight line; AC test current source/ earth tester, ammeter, voltmeter", "marks": 5}, {"point": "Procedure: pass current I between E and C, measure V between E and P, move P in steps (e.g. 10% of EC) and compute R = V/I at each position", "marks": 4}, {"point": "Graph: R against distance of P - rises near E, flat plateau in the middle, rises near C; true earth resistance from the plateau, at about 61.8% (62%) of EC for a hemispherical electrode", "marks": 4}, {"point": "Validation: repeat in dry and wet seasons, different directions; seasonal variation; compare with design limit (e.g. below 1 Ω for large substations)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Paper printed ''200kV'' feeders; read as the standard 220 kV. Questions 1-3 ask for drawings: uploaded as photos."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-electrical2010-case1', 3, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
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
  values ('ME', 'passage', 'Q1. The Utility Company has planned for the improvement and up-gradation of the power transmission and distribution for the Mega City in view of its accelerated growth over the recent years. The Utility, while preparing the plan, has submitted the proposal as follows:
- Construction of a 400 kV double circuit ring-main transmission network connecting major Substations A, B, C and D, all of which will be located in the outskirts of the city;
- The 220 kV system has been chosen as the transmission feeders to the City load centres emanating from those four main substations;
- The power from the two thermal stations (TS1 and TS2) is planned for connecting to Substation B at 400 kV, while the 1500 MW hydroelectric power station located at a distance of 800 km is planned for connecting with Substation D through an HVDC bipole link;
- A large nuclear power station already supplying power to another distant city via a 765 kV double circuit line is planned for connecting to the ring-main Substation C through a Loop-In-Loop-Out (LILO) arrangement, and this substation also feeds the nearby industrial load at 132 kV.
Given the above information, answer the following.

Question 4: What are the commonly used devices for protection against lightning surges at a substation? Explain how overhead ground wires provide protection against direct lightning strokes. (8 marks)', 'Devices: (1) surge (lightning) arresters - today gapless metal-oxide (zinc oxide) arresters, earlier gapped silicon-carbide types - connected between each phase and earth near transformers and at line entrances; they conduct heavily when the voltage exceeds their rating and divert the surge to earth, then reseal; (2) rod gaps and horn gaps (simple backup); (3) overhead shield (earth/ ground) wires over lines and lightning masts or spikes over the substation yard to intercept direct strokes; (4) surge absorbers/ capacitors at rotating machines; (5) a low-resistance earth mat to which all of these are bonded.
Overhead ground wires: one or two earthed conductors are strung above the phase conductors along the line (and over the substation), each connected to earth at every tower. They are placed so that the phase conductors lie within a shielding angle of about 30° or less below them. A direct lightning stroke then strikes the ground wire instead of a phase conductor; the stroke current divides in both directions along the wire and flows to earth through the towers and their footing resistance. The surge voltage on the phases is only a small induced value, so insulators do not flash over. The tower footing resistance must be low (e.g. below about 10 Ω) so that the tower-top voltage does not rise high enough to cause a back-flashover to the phases. The ground wire also gives some electrostatic screening against induced surges.', null, '[{"point": "Devices: surge (lightning) arresters - metal-oxide (ZnO) gapless, earlier gapped SiC; rod/ horn gaps; overhead shield (earth) wires and lightning masts/ spikes; surge absorbers/ capacitors; good earthing", "marks": 4}, {"point": "Overhead ground wires: earthed conductors above the phase conductors, shielding angle about 30°; a stroke hits the ground wire instead of the phases; current divides and flows to earth through towers and footing resistance; low tower footing resistance avoids back-flashover", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Paper printed ''200kV'' feeders; read as the standard 220 kV. Questions 1-3 ask for drawings: uploaded as photos."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-electrical2010-case1', 4, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Q2. A nation endowed with huge hydropower potential has identified development of its hydropower potential under its common minimum programme to achieve a capacity of 50,000 MW by 2030. This initiative was adopted mainly to enhance the power generation to meet the growing internal demand and for export of electricity so as to stimulate the growth of industries and earn revenues for the socio-economic development of the country. However, all the project sites are located far away from the load centres. In an effort to realise the set target, the agency entrusted with the responsibility to achieve the target has initiated the following:
- Engagement of national and international consultants to carry out and prepare the necessary and definitive prefeasibility studies and the detailed project reports.
- Engagement of an international consultant to develop a transmission master plan so as to ensure the reliable supply of electricity in the country and ensure smooth evacuation of export power.
- Seeking financial resources from national and international financial institutions for the commitment of funds for the development of hydropower projects confirmed for development.
Considering the advanced stage of the above initiatives, answer the following.

Question 1: The transmission costs as per the master plan study team have been found to be high; explain why. List the possible voltage levels to be considered in the master plan, given the capacity of the potential to be developed, and say why. What would be the purpose of undertaking such a transmission master plan study? (12 marks)', 'Why the costs are high: the project sites are far from the load centres and export points, so long extra-high-voltage lines must cross difficult mountainous terrain with costly towers, foundations, access roads and right of way; very large power (up to 50,000 MW) has to be carried, needing many circuits, pooling substations and possibly HVDC converter stations; lines must be built with redundancy (N-1 security) and often before all projects are complete, so parts are under-used for years.
Voltage levels: 220 kV (and 132 kV) for collecting power from smaller plants and for domestic supply; 400 kV AC as the main backbone and for pooling stations; 765 kV AC and/ or HVDC (e.g. ±500 to ±800 kV) for bulk transfer over long distances to export points. Higher voltages are chosen because the power a line can carry rises roughly with the square of the voltage (surge impedance loading) while losses and the number of corridors fall; HVDC is economic for very long distances and controls power flow.
Purpose of the master plan study: to identify a least-cost, technically sound and reliable transmission network for evacuating power from all planned projects and supplying the domestic load; to fix routes, voltage levels, pooling stations and timing in step with the generation programme; to carry out system studies (load flow, short circuit, stability, reliability); to avoid duplicated or stranded lines; to plan cross-border export links; and to support financing and coordination between agencies.', null, '[{"point": "Why costly: remote sites far from load centres, long EHV lines over difficult (mountain) terrain, large transfer capacity (50,000 MW), substations, converter stations, right of way, redundancy (N-1), towers/ foundations, access", "marks": 4}, {"point": "Voltage levels: 400 kV and 765 kV AC (and 220 kV for collection/ internal supply), HVDC (e.g. ±500/ ±800 kV) for bulk long-distance export; reason - transfer capacity rises roughly with V², lower losses and fewer corridors", "marks": 4}, {"point": "Purpose: plan least-cost, reliable grid for evacuation and domestic supply, sequence/ timing with projects, pooling stations and corridors, system studies (load flow, stability, short circuit), avoid stranded/ duplicated assets, secure financing and cross-border links", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Printed part ii) (components of a hydropower plant with a schematic; merits and demerits) is a repeat of live questions and is left out; the other parts were re-marked from 8, 10, 12 and 5 to 12, 14, 17 and 7 so the case still totals 50."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-electrical2010-case2', 1, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Q2. A nation endowed with huge hydropower potential has identified development of its hydropower potential under its common minimum programme to achieve a capacity of 50,000 MW by 2030. This initiative was adopted mainly to enhance the power generation to meet the growing internal demand and for export of electricity so as to stimulate the growth of industries and earn revenues for the socio-economic development of the country. However, all the project sites are located far away from the load centres. In an effort to realise the set target, the agency entrusted with the responsibility to achieve the target has initiated the following:
- Engagement of national and international consultants to carry out and prepare the necessary and definitive prefeasibility studies and the detailed project reports.
- Engagement of an international consultant to develop a transmission master plan so as to ensure the reliable supply of electricity in the country and ensure smooth evacuation of export power.
- Seeking financial resources from national and international financial institutions for the commitment of funds for the development of hydropower projects confirmed for development.
Considering the advanced stage of the above initiatives, answer the following.

Question 2: The choice of frequency to be adopted has been debated among the experts, and ultimately 50 Hz has been chosen instead of the possible 60 Hz, considering the long transmission lines involved in evacuating power from the hydroelectric plants. Explain why 50 Hz is preferable to 60 Hz in such a case. If the power were to be distributed at 60 Hz, what economic advantage would it entail? (14 marks)', 'Why 50 Hz for long lines: the series reactance of a line is X = 2πfL, so it is about 17% lower at 50 Hz than at 60 Hz. Lower reactance means smaller voltage drop and better regulation, and a higher steady-state power-transfer and stability limit (P = V1V2 sin δ / X), so more power can be sent over each long line. The shunt capacitive (charging) current is proportional to f, so at 50 Hz there is less charging current and reactive power, less Ferranti voltage rise at light load and less reactive compensation is needed. Skin effect (a.c. resistance) and corona loss (proportional to f + 25) are also slightly lower. Using the same frequency as the neighbouring grid also allows synchronous interconnection for export.
Economic advantage of 60 Hz distribution: for a given rating the size of transformer cores, motors and generators varies roughly inversely with frequency (E = 4.44 f N Φ), so 60 Hz equipment is about 15-20% smaller, lighter and cheaper; induction motors run faster (higher output per frame size); and lamp flicker is less noticeable. These gains matter for distribution equipment, not for long-distance transmission.', null, '[{"point": "Line reactance X = 2πfL is lower at 50 Hz: less voltage drop, better regulation, higher power-transfer (stability) limit P = V1V2 sin δ/X", "marks": 4}, {"point": "Lower charging current and reactive power (Xc = 1/2πfC), less Ferranti rise and compensation; lower skin effect and corona loss (∝ f + 25); lower losses over long lines", "marks": 4}, {"point": "60 Hz advantages: smaller, lighter and cheaper transformers, motors and generators for the same rating (size ∝ 1/f), higher motor speeds, less lamp flicker", "marks": 4}, {"point": "Conclusion/ interconnection: 50 Hz suits long lines and matches neighbouring grid (export/ synchronous interconnection)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Printed part ii) (components of a hydropower plant with a schematic; merits and demerits) is a repeat of live questions and is left out; the other parts were re-marked from 8, 10, 12 and 5 to 12, 14, 17 and 7 so the case still totals 50."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-electrical2010-case2', 2, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Q2. A nation endowed with huge hydropower potential has identified development of its hydropower potential under its common minimum programme to achieve a capacity of 50,000 MW by 2030. This initiative was adopted mainly to enhance the power generation to meet the growing internal demand and for export of electricity so as to stimulate the growth of industries and earn revenues for the socio-economic development of the country. However, all the project sites are located far away from the load centres. In an effort to realise the set target, the agency entrusted with the responsibility to achieve the target has initiated the following:
- Engagement of national and international consultants to carry out and prepare the necessary and definitive prefeasibility studies and the detailed project reports.
- Engagement of an international consultant to develop a transmission master plan so as to ensure the reliable supply of electricity in the country and ensure smooth evacuation of export power.
- Seeking financial resources from national and international financial institutions for the commitment of funds for the development of hydropower projects confirmed for development.
Considering the advanced stage of the above initiatives, answer the following.

Question 3: If one of the potential hydroelectric project sites has an estimated minimum runoff of about 112 m³/s and an available head of 175 m, what would be the firm capacity of the project and its yearly gross output, assuming the efficiency of the plant to be 90%? If the plant is to be built as a stand-alone project, what should be the rating of the generator, assuming a load factor of 40%? The study also confirmed that the per-unit cost of power production from the hydroelectric plants is the determining factor in the economics of their development, with a certain rate of depreciation considered per annum. List the different types of depreciation methods applicable, and say which method you would apply and why. (17 marks)', 'Firm capacity (from the minimum runoff, available all the time): P = ρ g Q H η = 1000 x 9.81 x 112 x 175 x 0.9 W = 173.05 x 10^6 W ≈ 173 MW.
Yearly gross output: 173.05 MW x 8760 h = 1,515,900 MWh ≈ 1516 GWh (about 1.52 TWh).
Stand-alone plant: the firm output of 173 MW can be delivered as an average load. With a load factor of 40%, maximum demand = average load / load factor = 173/0.4 ≈ 433 MW, so the generators must be rated for about 433 MW in total (e.g. four units of about 110 MW, or 5 x 90 MW), with the reservoir/ pondage supplying the peaks; a margin or spare unit may be added.
Depreciation methods: (1) straight-line method - equal yearly charge = (initial cost - salvage value)/ useful life; (2) diminishing (reducing) balance method - a fixed percentage of the remaining book value each year, large charges early; (3) sinking fund method - a fixed yearly amount is invested at compound interest so that the fund equals (cost - salvage) at the end of the life; (4) sum-of-years''-digits/ annuity methods.
Choice: for a hydro plant with a long life (40-50 years or more), steady output and low running cost, I would use the sinking fund method (or straight-line, which regulators often require): it gives a uniform yearly charge, so the cost per unit of energy is stable over the life, and it builds up money for replacement at the end of the life. The diminishing balance method loads early years heavily and would make the early tariff high.', null, '[{"point": "Firm capacity P = 9.81 x Q x H x η = 9.81 x 112 x 175 x 0.9 ≈ 173,000 kW ≈ 173 MW", "marks": 4}, {"point": "Yearly gross output = 173 MW x 8760 h ≈ 1.516 x 10^6 MWh ≈ 1516 GWh", "marks": 3}, {"point": "Generator rating = average output / load factor = 173/0.4 ≈ 433 MW (with spare/ unit choice stated)", "marks": 4}, {"point": "Depreciation methods: straight-line, diminishing (reducing) balance, sinking fund (and sum-of-years'' digits/ annuity)", "marks": 3}, {"point": "Choice with reason: e.g. sinking-fund or straight-line for a long-life hydro plant with steady output (simple, uniform charge, funds replacement); or as per regulations", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 17,
    1836, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Printed part ii) (components of a hydropower plant with a schematic; merits and demerits) is a repeat of live questions and is left out; the other parts were re-marked from 8, 10, 12 and 5 to 12, 14, 17 and 7 so the case still totals 50."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-electrical2010-case2', 3, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 10.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Q2. A nation endowed with huge hydropower potential has identified development of its hydropower potential under its common minimum programme to achieve a capacity of 50,000 MW by 2030. This initiative was adopted mainly to enhance the power generation to meet the growing internal demand and for export of electricity so as to stimulate the growth of industries and earn revenues for the socio-economic development of the country. However, all the project sites are located far away from the load centres. In an effort to realise the set target, the agency entrusted with the responsibility to achieve the target has initiated the following:
- Engagement of national and international consultants to carry out and prepare the necessary and definitive prefeasibility studies and the detailed project reports.
- Engagement of an international consultant to develop a transmission master plan so as to ensure the reliable supply of electricity in the country and ensure smooth evacuation of export power.
- Seeking financial resources from national and international financial institutions for the commitment of funds for the development of hydropower projects confirmed for development.
Considering the advanced stage of the above initiatives, answer the following.

Question 4: The project authority formed for construction of one of the remote hydropower projects desires to install a diesel generator to meet the initial power supply requirements at the project site, having the following particulars: 100 camp houses with an average connected load of 1.5 kW in each camp, with a demand factor of 0.4 and a diversity factor of 2.5; ten locations having heavy-duty construction machines with a maximum overall demand of 100 kW; seven tunnelling machines of 8 kW each, operating together in the morning. The diversity factor among the above three types of loads is 1.2. What should be the minimum capacity of the diesel plant to be installed at the site? (7 marks)', 'Camp houses: connected load = 100 x 1.5 = 150 kW; sum of individual maximum demands = 150 x 0.4 = 60 kW; maximum demand of the camp group = 60/2.5 = 24 kW.
Construction machines: maximum demand = 100 kW.
Tunnelling machines: 7 x 8 = 56 kW (they run together).
Sum of the group maximum demands = 24 + 100 + 56 = 180 kW. With a diversity factor of 1.2 between the groups, the maximum demand on the plant = 180/1.2 = 150 kW.
The minimum capacity of the diesel plant is therefore 150 kW (about 190 kVA at 0.8 power factor); in practice a standard size above this, with some spare, would be chosen.', null, '[{"point": "Camps: connected 100 x 1.5 = 150 kW; sum of maximum demands = 150 x 0.4 = 60 kW; group maximum demand = 60/2.5 = 24 kW", "marks": 3}, {"point": "Machines 100 kW; tunnelling 7 x 8 = 56 kW", "marks": 1}, {"point": "Plant maximum demand = (24 + 100 + 56)/1.2 = 180/1.2 = 150 kW: minimum DG capacity 150 kW (in kVA at an assumed p.f., e.g. about 190 kVA at 0.8)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Printed part ii) (components of a hydropower plant with a schematic; merits and demerits) is a repeat of live questions and is left out; the other parts were re-marked from 8, 10, 12 and 5 to 12, 14, 17 and 7 so the case still totals 50."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Electrical Engineering", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-electrical2010-case2', 4, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which type of instrument can be used ONLY on d.c. circuits?', null, 'In a PMMC instrument the torque reverses with the current, so on a.c. it reads the average (zero); moving-iron, dynamometer and hot-wire types work on a.c. and d.c.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hot-wire', false, 1), ('B', 'Electrodynamometer', false, 2), ('C', 'Moving iron', false, 3), ('D', 'Permanent magnet moving coil (PMMC)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Boolean expression Y = A''B + AB'' is realised by a single', null, 'Y = A''B + AB'' is 1 when the inputs differ: exclusive-OR.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'NOR gate', false, 1), ('B', 'XNOR gate', false, 2), ('C', 'XOR gate', true, 3), ('D', 'NAND gate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In a logic circuit, inputs A and B are fed to an OR gate and also to a NAND gate. The outputs of the OR gate and the NAND gate are fed to a two-input AND gate whose output is C. Write the Boolean expression for C, simplify it, and verify the result with a truth table. (5 marks)', 'C = (A + B) . (AB)''.
By De Morgan, (AB)'' = A'' + B'', so C = (A + B)(A'' + B'') = AA'' + AB'' + A''B + BB'' = AB'' + A''B, which is the exclusive-OR function: C = A ⊕ B.
Truth table (A, B | A + B | (AB)'' | C): 0, 0 | 0 | 1 | 0; 0, 1 | 1 | 1 | 1; 1, 0 | 1 | 1 | 1; 1, 1 | 1 | 0 | 0.
C is 1 only when the inputs differ, which verifies C = AB'' + A''B (XOR).', null, '[{"point": "Expression: C = (A + B) . (AB)''", "marks": 1.5}, {"point": "Simplification: (A + B)(A'' + B'') = AA'' + AB'' + A''B + BB'' = AB'' + A''B = A XOR B", "marks": 1.5}, {"point": "Truth table with intermediate columns (A + B, (AB)'') for all four input combinations: C = 0, 1, 1, 0", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'electrical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Electrical Engineering): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'electrical-engineering-2025'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
commit;

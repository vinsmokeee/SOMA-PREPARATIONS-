-- ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'mechanical-engineering', 'Mechanical Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'mechanical-engineering') is null then raise exception 'unknown specialisation mechanical-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '1h.p = _______________', null, '1 metric horsepower = 75 kgf·m/s = 735.5 W ≈ 736 W (the British hp is 746 W).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '736 W', true, 1), ('B', '73.6 W', false, 2), ('C', '7.36 W', false, 3), ('D', '7360 W', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The failure of 6 parts out of every 1000 manufactured represents a reliability of', null, 'Reliability = parts that do not fail / total = 994/1000 = 0.994.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '9.94', false, 1), ('B', '99.4', false, 2), ('C', '994', false, 3), ('D', '0.994', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A bolt with nominal diameter 24mm and the 2mm pitch can be specified as', null, 'ISO metric fine thread: M (nominal diameter) x pitch = M24 x 2; plain M24 means the coarse pitch (3 mm).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'M24 x 2', true, 1), ('B', 'M2 x 24', false, 2), ('C', 'M24', false, 3), ('D', 'M(12 x 2)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Gears 1 and 2 in the following figure (two bevel gears, shaft angle θs = 90°) are called', null, 'Two equal bevel gears with shafts at 90° (equal pitch angles of 45°) are mitre gears.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), '/papers/me/tech3-mech-2020-mitre-gears.png')
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mitre gears', true, 1), ('B', 'Angular bevel gears', false, 2), ('C', 'Internal bevel gears', false, 3), ('D', 'Crown gears', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Young’s modulus of timber is', null, 'Young''s modulus of timber (along the grain) is about 10 GN/m² (10 GPa).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10 kgf/cm²', false, 1), ('B', '10 GN/m²', true, 2), ('C', '1 GN/m²', false, 3), ('D', '1 kgf/cm²', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Admiralty gun metal is an alloy of', null, 'Admiralty gun metal: 88% copper, 10% tin, 2% zinc.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '88% Cu, 10% Pb, 2% Ag', false, 1), ('B', '88% Fe, 10% Zn, 2% C', false, 2), ('C', '88% Cu, 10% Sn, 2% Zn', true, 3), ('D', '88% Fe, 10% C, 2% Cu', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Case hardening _______________________________________.', null, 'Case hardening by carburising adds carbon to the surface layer, which is then hardened; the core stays tough.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'decreases carbon content at the surface', false, 1), ('B', 'neither increases nor decreases carbon content at the surface', false, 2), ('C', 'increases carbon content at the surface', true, 3), ('D', 'changes the ductility and toughness in the core', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Centrifugal force acting on the rim causes _________________ on the flywheel arms.', null, 'The centrifugal force on the rim pulls the arms outward: direct tensile stress in the arms.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'tensile stress', true, 1), ('B', 'compressive stress', false, 2), ('C', 'torsional stress', false, 3), ('D', 'shear stress', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The following figure is the stress-time diagram for (stress varies between σmin = 0 and a maximum; σm = mean stress, σv = stress amplitude)', null, 'Stress varies from zero (σmin = 0) to a maximum in one direction: repeated stress.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), '/papers/me/tech3-mech-2020-stress-cycle.png')
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Endurance limit', false, 1), ('B', 'Repeated stress', true, 2), ('C', 'Completely reversed stress', false, 3), ('D', 'Fluctuating stress', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The productivity of a plant producing 200 parts per shift of 8 hours is 5/6 if the standard time to produce a part is', null, 'Productivity = (200 x standard time)/480 min = 5/6 → standard time = 400/200 = 2 minutes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2 minutes', true, 1), ('B', '8 minutes', false, 2), ('C', '10 minutes', false, 3), ('D', '5 minutes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Stoichiometric ratio is', null, 'The stoichiometric air-fuel ratio is the chemically correct ratio for complete combustion.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the calorific ratio of the fuel.', false, 1), ('B', 'the ratio of fuel burnt to the fuel balance in the tank.', false, 2), ('C', 'the air-fuel ratio necessary to achieve complete combustion.', true, 3), ('D', 'the air-fuel ratio necessary to start combustion.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A supersaturated solid solution of carbon in ferrite and the hardest and strongest form of steel is', null, 'Martensite is a supersaturated solid solution of carbon in (body-centred tetragonal) iron - the hardest form of steel.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Austenite', false, 1), ('B', 'Pearlite', false, 2), ('C', 'Bainite', false, 3), ('D', 'Martensite', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In compression-ignition engine', null, 'In a CI (diesel) engine, fuel injected into hot compressed air ignites by the heat of compression.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'fuel is compressed before combustion.', false, 1), ('B', 'fuel is ignited by the heat of compression.', true, 2), ('C', 'compression of air-fuel mixture initiates ignition.', false, 3), ('D', 'air is compressed before compression.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Current meter is used to measure', null, 'A current meter measures the velocity of flow in rivers and channels.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Viscosity', false, 1), ('B', 'Velocity', true, 2), ('C', 'Density', false, 3), ('D', 'Pressure', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In composite materials', null, 'In a composite the filler (reinforcement) gives stiffness and strength; the matrix binds it together.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'filler holds the material together, the matrix provides stiffness and strength.', false, 1), ('B', 'filler and matrix are of same materials.', false, 2), ('C', 'the materials in a composite remain identical to each other at the macroscopic level.', false, 3), ('D', 'filler provides stiffness and strength, the matrix holds the material together.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A couple produces a', null, 'A couple has zero resultant force, so it produces only rotation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'motion of rotation of the body on which it acts.', true, 1), ('B', 'motion of translation followed by rotation of the body on which it acts.', false, 2), ('C', 'motion of rotation followed by translation of the body on which it acts.', false, 3), ('D', 'translatory motion of the body on which it acts.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Self lubricating bearings are produced by', null, 'Porous self-lubricating (oil-impregnated) bearings are made by powder metallurgy (sintering).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chemical machining', false, 1), ('B', 'Water jet machining', false, 2), ('C', 'Powder metallurgy', true, 3), ('D', 'Injection moulding', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Caulking in a riveted joint makes the joint', null, 'Caulking (and fullering) closes the plate edges to make the joint leak-proof (fluid-tight).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Free from corrosion', false, 1), ('B', 'Resistant to shear', false, 2), ('C', 'Free from stresses', false, 3), ('D', 'Leak-proof', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A hollow shaft of 40 mm outer diameter and 25 mm inner diameter is subjected to a twisting moment of 120 N-m; simultaneously it is subjected to an axial thrust of 10 kN and a bending moment of 80 N-m. Calculate the direct compressive stress due to the axial thrust, the section modulus of the shaft, the bending stress due to the bending moment, the maximum compressive stress and the shear stress. (5 marks)', 'Given: D = 40 mm, d = 25 mm, T = 120 N-m = 120 000 N-mm, P = 10 kN = 10 000 N, M = 80 N-m = 80 000 N-mm.
Area A = (π/4)(D² - d²) = (π/4)(1600 - 625) = (π/4)(975) = 765.8 mm².
1. Direct compressive stress σc = P/A = 10 000/765.8 = 13.06 N/mm² (MPa).
2. Section modulus Z = I/(D/2) = π(D⁴ - d⁴)/(32D) = π(2 560 000 - 390 625)/(32 x 40) = π x 2 169 375/1280 = 5324 mm³ (I = 106 489 mm⁴).
3. Bending stress σb = M/Z = 80 000/5324 = 15.03 N/mm².
4. Maximum compressive stress (on the compression side of the bending) = σc + σb = 13.06 + 15.03 = 28.08 N/mm². (On the other side: 15.03 - 13.06 = 1.97 N/mm² tension.)
5. Shear stress due to torque: polar section modulus Zp = π(D⁴ - d⁴)/(16D) = 2Z = 10 649 mm³, so τ = T/Zp = 120 000/10 649 = 11.27 N/mm².
(These can then be combined, e.g. maximum principal stress = 28.08/2 + √[(28.08/2)² + 11.27²] = 14.04 + 18.00 = 32.04 N/mm² compression, and maximum shear stress = 18.00 N/mm².)', null, '[{"point": "Area = (π/4)(40² - 25²) = 765.8 mm²; direct compressive stress = 10 000/765.8 = 13.06 N/mm²", "marks": 1}, {"point": "Section modulus Z = π(D⁴ - d⁴)/(32D) = π(40⁴ - 25⁴)/(32 x 40) = 5324 mm³", "marks": 1}, {"point": "Bending stress = M/Z = 80 000/5324 = 15.03 N/mm²", "marks": 1}, {"point": "Maximum compressive stress = 13.06 + 15.03 = 28.08 N/mm²", "marks": 1}, {"point": "Shear stress τ = T/Zp, Zp = 2Z = 10 649 mm³ → τ = 120 000/10 649 = 11.27 N/mm²", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on energy schemes.

a) State at least five energy (storage) schemes. (2.5 marks)', 'a) Energy storage schemes (any five):
1. Pumped hydro storage - water pumped uphill with surplus power and run back through turbines.
2. Battery energy storage - lithium-ion, lead-acid, sodium-sulphur and flow (vanadium redox) batteries.
3. Compressed air energy storage (CAES) - air compressed into caverns or tanks and expanded through a turbine.
4. Flywheel energy storage - kinetic energy of a fast-spinning rotor.
5. Thermal energy storage - molten salt (solar thermal plants), hot water, ice storage for cooling.
6. Hydrogen storage - electrolysis of water with surplus power; hydrogen used later in fuel cells or turbines.
7. Supercapacitors and superconducting magnetic energy storage (SMES) for very fast, short-duration support.
8. Gravity storage - lifting heavy blocks or weights.', null, '[{"point": "Any five: pumped hydro storage; batteries (lithium-ion, lead-acid, flow batteries); compressed air energy storage; flywheels; thermal storage (molten salt, ice, hot water); hydrogen (electrolysis + fuel cell); supercapacitors; superconducting magnetic storage; gravity storage", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2020-s3', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on energy schemes.

b) What are the different losses in a pumped hydro (pumped storage) system? (2.5 marks)', 'b) Losses in a pumped hydro system (energy is lost twice - pumping and generating):
- Pumping mode: motor (electrical) losses and pump hydraulic, mechanical and volumetric losses.
- Generating mode: turbine hydraulic, mechanical and leakage losses and generator losses.
- Hydraulic (head) losses: friction in the tunnel and penstock, losses at the intake, bends, valves and the draft tube - in both directions.
- Electrical losses in transformers and the transmission line to and from the grid; auxiliary power use.
- Water losses: evaporation and seepage from the upper and lower reservoirs.
- Standby losses (spinning in air/ dewatered operation, start-up).
Overall turnaround (round-trip) efficiency is therefore about 70-80%.', null, '[{"point": "Losses: pump and motor losses (pumping mode); turbine and generator losses (generating mode); hydraulic friction losses in penstock/ tunnel, valves and bends (both directions); transformer and transmission losses; evaporation and seepage from reservoirs; auxiliary power, standby/ spinning losses - giving a round-trip efficiency of about 70-80%", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2020-s3', 2, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Determine the oil film thickness between the plates of a collar bearing of 0.2 m internal diameter and 0.3 m outer diameter, if 50 W is required to overcome viscous friction while running at 700 rpm. The oil used has a viscosity of 30 cP. (5 marks)', 'Given: R₁ = 0.2/2 = 0.1 m, R₂ = 0.3/2 = 0.15 m, P = 50 W, N = 700 rpm, μ = 30 cP = 0.30 poise = 0.03 N s/m².
Angular speed ω = 2πN/60 = 2π x 700/60 = 73.30 rad/s.
At radius r the velocity is ωr, so the shear stress in an oil film of thickness h is τ = μ(ωr/h).
Friction torque on an elementary ring of width dr: dT = τ x (2πr dr) x r = (2πμω/h) r³ dr.
T = (2πμω/h) [r⁴/4] from R₁ to R₂ = πμω(R₂⁴ - R₁⁴)/(2h).
Power lost P = Tω = πμω²(R₂⁴ - R₁⁴)/(2h), so h = πμω²(R₂⁴ - R₁⁴)/(2P).
R₂⁴ - R₁⁴ = 0.15⁴ - 0.1⁴ = 5.0625 x 10⁻⁴ - 1.0 x 10⁻⁴ = 4.0625 x 10⁻⁴ m⁴.
h = π x 0.03 x (73.30)² x 4.0625 x 10⁻⁴/(2 x 50) = π x 0.03 x 5373.4 x 4.0625 x 10⁻⁴/100 = 0.2057/100 = 2.06 x 10⁻³ m.
Oil film thickness h ≈ 2.06 mm. (Check: torque T = P/ω = 50/73.30 = 0.682 N m.)', null, '[{"point": "Data: μ = 30 cP = 0.03 N s/m²; ω = 2π x 700/60 = 73.30 rad/s; R₁ = 0.1 m, R₂ = 0.15 m", "marks": 1}, {"point": "Shear stress at radius r: τ = μωr/h; torque T = ∫ τ(2πr dr) r = πμω(R₂⁴ - R₁⁴)/(2h)", "marks": 1.5}, {"point": "Power P = Tω = πμω²(R₂⁴ - R₁⁴)/(2h) → h = πμω²(R₂⁴ - R₁⁴)/(2P)", "marks": 1}, {"point": "h = π x 0.03 x 73.30² x (0.15⁴ - 0.1⁴)/(2 x 50) = 2.06 x 10⁻³ m ≈ 2.06 mm (T = 0.682 N m)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Describe cold economy, discuss the feasibility of application, issues and challenges, particularly relating to tackling the current Covid-19 pandemic, and the role of mechanical engineers in implementing it. Assessment will be done on the precise understanding of the concept and an exhaustive description of the technical and infrastructure requirements.

Write an answer covering:
(i) the concept of the cold economy;
(ii) the technical and infrastructure requirements;
(iii) the feasibility of its application in Bhutan;
(iv) issues and challenges, particularly in tackling the Covid-19 pandemic (vaccine and medical cold chain);
(v) the role of mechanical engineers in implementing it. (50 marks)', '(i) Concept of the cold economy: the cold economy is the whole system by which a society produces, stores, moves and uses cooling ("cold") - for food, medicines and vaccines, comfort cooling, industry and data centres - and the effort to do this efficiently, affordably and sustainably. It treats cold as a resource and energy vector, not just a by-product of electricity: cooling can be stored (ice, chilled water, phase-change materials, liquid air), recovered from waste cold (for example LNG regasification), and produced with renewable power and low-GWP natural refrigerants. Its core is the cold chain - an unbroken chain of temperature-controlled production, storage and distribution from the farm or factory to the consumer or patient.
(ii) Technical and infrastructure requirements: (1) pack houses with pre-cooling (forced-air, hydro-cooling) close to farms; (2) cold stores and controlled-atmosphere stores for fruit (apples, oranges), potatoes, dairy, meat and fish, with proper insulation (PUF panels), vapour barriers and refrigeration plant (vapour compression with suitable refrigerants, compressors, condensers, evaporators, defrost); (3) refrigerated transport - insulated and reefer trucks and containers; (4) retail and household refrigerators and display cabinets; (5) for health: national and regional vaccine stores with walk-in cold rooms (+2 to +8 °C) and freezer rooms (-15 to -25 °C), ultra-low-temperature freezers (-60 to -80 °C), ice-lined refrigerators, solar direct-drive refrigerators for off-grid sites, cold boxes, vaccine carriers and ice packs, dry ice; (6) temperature monitoring - data loggers, remote IoT sensors and alarms, vaccine vial monitors; (7) reliable power with back-up generators, UPS or solar and thermal storage; (8) roads, logistics planning and information systems; (9) trained refrigeration technicians, workshops and spare parts; (10) standards, codes and regulation for food safety, refrigerants and energy efficiency.
(iii) Feasibility of application in Bhutan: Bhutan has clean, low-cost hydropower and an extensive grid, so electric refrigeration can be low-carbon. Horticultural exports (apples, mandarins, potatoes, cardamom), vegetables, dairy, meat and fish suffer large post-harvest losses and seasonal gluts; cold storage and cold transport would reduce losses, stabilise prices, increase farmers'' incomes, cut imports and allow off-season and export sales. The health system already runs an immunisation cold chain that can be strengthened. Constraints: small and scattered volumes, steep mountain roads, high capital and running costs, few trained technicians, dependence on imported equipment. The cold economy is therefore feasible if built in phases - regional cold-chain hubs at key markets and border towns, community or cooperative cold stores, solar and thermal-storage units for remote areas, and public-private partnerships.
(iv) Issues and challenges, particularly for Covid-19: Covid-19 vaccines needed different temperatures - +2 to +8 °C (e.g. AstraZeneca/ Covishield), -15 to -25 °C (Moderna) and -60 to -90 °C (Pfizer-BioNTech) - so the existing cold chain needed rapid expansion: more cold-room and freezer capacity, ultra-cold freezers and dry ice, and reliable transport to remote gewogs by road and sometimes helicopter. Challenges: power interruptions and lack of back-up; temperature excursions leading to vaccine wastage; limited capacity for surge volumes; shortage of trained cold-chain technicians and spare parts; real-time temperature monitoring; safe handling of dry ice and refrigerants; cost and import lead times; also for food - keeping supply chains running during lockdowns. Other issues: energy use, refrigerant leakage (high-GWP HFCs under the Kigali Amendment), poor insulation and maintenance. Interventions: planning and mapping of capacity, standby power and solar fridges, IoT temperature monitoring, training, preventive maintenance and spare-parts stock, and partnerships with WHO/ UNICEF and suppliers.
(v) Role of mechanical engineers: estimate cooling loads and design, size and select refrigeration systems, cold rooms, insulation and reefer vehicles; choose efficient, low-GWP refrigerants and natural refrigerants; integrate renewable energy, thermal energy storage and heat recovery; install, test and commission plant; plan operation and preventive maintenance and manage spare parts; ensure safety (refrigerant leaks, ammonia, dry ice, pressure systems); set up temperature monitoring; prepare standards and specifications for procurement; train technicians and operators; and do research and innovation on low-cost, energy-efficient cooling suited to Bhutan''s conditions.', null, '[{"point": "(i) Concept: cold economy = the whole system of producing, storing, moving and using ''cold'' (cooling) efficiently and sustainably to meet needs - food cold chain, vaccine/ medical cold chain, air conditioning, data centres; treating cold as an energy vector/ resource (waste cold, e.g. LNG cold, thermal storage); clean cooling with low-GWP refrigerants and renewable power", "marks": 10}, {"point": "(ii) Technical/ infrastructure: pack houses and pre-cooling, cold stores and controlled-atmosphere stores, refrigerated (reefer) trucks/ containers, retail and household refrigeration, vaccine stores (walk-in coolers 2-8 °C, freezers -20 °C, ultra-cold -70 °C), ice-lined refrigerators and solar direct-drive fridges, cold boxes/ vaccine carriers; temperature monitoring and data loggers (IoT), reliable power/ back-up, thermal energy storage, refrigerant handling, roads/ logistics, trained technicians, standards", "marks": 12}, {"point": "(iii) Feasibility in Bhutan: clean hydropower and good grid; horticulture (apples, oranges, potatoes, vegetables), dairy, meat and fish need cold chain to cut losses and add export value; existing health vaccine cold chain (EPI); limits - small volumes, mountain roads, high capital and running costs, few technicians; feasible with phased hubs, solar units in remote areas, PPP", "marks": 10}, {"point": "(iv) Issues/ challenges and Covid-19: Covid-19 vaccines needing 2-8 °C, -20 °C or -70 °C storage; surge capacity, ultra-cold freezers, dry ice, last-mile delivery to remote gewogs, power failures, temperature excursions and wastage, monitoring, maintenance and spare parts, refrigerant leaks/ environment (HFC phase-down), cost; interventions - planning, back-up, training, monitoring", "marks": 10}, {"point": "(v) Role of mechanical engineers: design, sizing and selection of refrigeration and cold-store systems (load calculation, insulation), energy efficiency and renewable/ thermal storage integration, installation, commissioning, operation and preventive maintenance, refrigerant management and safety, reefer transport, monitoring systems, standards, training technicians, research/ innovation", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 50,
    5400, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2020-case1', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 30.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 12.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 7.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Decarbonization of transportation has potential to reduce environmental pollution and sustain the carbon neutral vision of Bhutan. As an electricity abundant country, switching the transport system from the current fossil fuel based transport system to an electricity based transport system seems to be a viable option. In view of this, answer the following.

1. Describe the different electricity-based transportation technologies available in the world. (10 marks)', 'Electricity-based transport technologies: (1) Battery electric vehicles (BEVs) - cars, taxis, buses, two- and three-wheelers and trucks driven by electric motors from lithium-ion batteries, charged by AC (slow) or DC fast chargers, or by battery swapping; plug-in hybrid vehicles (PHEVs) combine a battery with an engine. (2) Fuel-cell electric vehicles (FCEVs) - hydrogen (made by electrolysis with clean electricity) converted to electricity in a fuel cell; used for buses, trucks and some cars. (3) Electric rail - trams, light rail, metro, suburban and main-line electric trains and high-speed rail taking power from overhead lines or a third rail. (4) Trolley buses and electric road systems - buses or trucks fed from overhead wires or in-road conductors while moving. (5) Aerial ropeways, cable cars, gondolas and funiculars - suitable for steep terrain. (6) Electric boats and ferries, electric bicycles and scooters. Newer developments include autonomous electric shuttles and electric aircraft for short flights.', null, '[{"point": "Battery electric vehicles (cars, buses, two-wheelers, trucks) and plug-in hybrids; charging (AC slow, DC fast, battery swapping)", "marks": 3}, {"point": "Fuel-cell electric vehicles (green hydrogen made by electrolysis)", "marks": 2}, {"point": "Electric rail: trams, metro, electric trains/ high-speed rail, light rail; trolley buses (overhead wires)", "marks": 3}, {"point": "Ropeways/ cable cars and funiculars; electric boats/ ferries, e-bikes; emerging - electric road systems, autonomous EVs", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2020-case2', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Decarbonization of transportation has potential to reduce environmental pollution and sustain the carbon neutral vision of Bhutan. As an electricity abundant country, switching the transport system from the current fossil fuel based transport system to an electricity based transport system seems to be a viable option. In view of this, answer the following.

2. In your opinion, which technology would you propose to introduce in the country? Describe it with elaborate justifications. (10 marks)', 'Proposal: battery electric vehicles (BEVs), introduced first for taxis, city and inter-district buses, government and corporate pool vehicles and private cars, supported by a public charging network; complemented in Thimphu by urban electric buses and, where useful, aerial ropeways/ cable cars for steep routes.
Justification: (1) Bhutan generates abundant clean hydropower, so EVs run on domestic renewable energy with near-zero tailpipe emissions, supporting the carbon-neutral commitment. (2) Fossil fuel is fully imported and is one of the largest import items; EVs reduce the fuel bill and the pressure on foreign currency (Indian rupee) reserves. (3) Running and maintenance costs are much lower (fewer moving parts, no oil changes; electricity cheaper per km). (4) BEV technology is mature, widely available from neighbouring markets and falling in price. (5) Most trips are short (urban and between nearby towns), within typical EV range; regenerative braking recovers energy on long descents in hilly terrain. (6) Cleaner air and less noise in towns. (7) Bhutan already has experience with electric taxis (pilot projects) to build on. Rail, metro and trams are not proposed now: mountain terrain, small and scattered population and very high capital cost make them uneconomic, although electric rail links to the Indian border may be studied in future. Hydrogen fuel cells are less efficient and costlier at present.', null, '[{"point": "Clear proposal suited to Bhutan, e.g. battery electric vehicles - taxis, city buses, government fleet and private cars first (with charging network); ropeways/ cable cars for urban/ steep areas as a complement", "marks": 4}, {"point": "Justification: abundant clean hydropower (low running cost, near-zero emissions), fuel imports cut (foreign exchange, rupee), carbon neutrality, mature affordable technology, short daily trip lengths, regenerative braking on hills, lower maintenance; rail/ tram unsuited (terrain, cost, low demand)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2020-case2', 2, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Decarbonization of transportation has potential to reduce environmental pollution and sustain the carbon neutral vision of Bhutan. As an electricity abundant country, switching the transport system from the current fossil fuel based transport system to an electricity based transport system seems to be a viable option. In view of this, answer the following.

3. Describe the key infrastructure required for the adoption of the proposed technology. (10 marks)', 'Key infrastructure for battery electric transport: (1) Charging network - slow AC chargers at homes, offices and parking lots; public DC fast chargers in every town and along the main highways at regular intervals (so long journeys such as Thimphu-Trashigang are possible); depot and opportunity chargers for buses and taxis; common connector standards (e.g. CCS2/ GB/T as used by the vehicles imported) and payment systems. (2) Electricity grid - upgraded distribution lines and transformers where chargers cluster, reliable supply in rural areas, smart charging and time-of-day tariffs so that charging is spread off-peak, metering and billing systems. (3) Service infrastructure - workshops with diagnostic tools, trained EV technicians, stock of spare parts and battery modules, emergency roadside support. (4) Battery end-of-life - collection, second-life use (e.g. storage), safe disposal or export for recycling. (5) Parking and building codes that provide charging points in new buildings and car parks. (6) Fire safety arrangements and standards for chargers and battery fires. (7) Information systems - apps showing charger locations, and data on fleet performance.', null, '[{"point": "Charging infrastructure: home/ workplace AC chargers, public DC fast chargers along highways (every ~50-100 km) and in towns, bus depot charging; standards for connectors", "marks": 4}, {"point": "Grid: distribution upgrades, transformers, smart charging/ time-of-day tariffs, reliable supply and metering/ billing", "marks": 3}, {"point": "Support: workshops, trained technicians, spare parts and battery service; battery recycling/ disposal facilities; parking with charging; data/ app systems; safety and fire codes", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2020-case2', 3, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Decarbonization of transportation has potential to reduce environmental pollution and sustain the carbon neutral vision of Bhutan. As an electricity abundant country, switching the transport system from the current fossil fuel based transport system to an electricity based transport system seems to be a viable option. In view of this, answer the following.

4. Identify and describe the issues, challenges and possible interventions. (10 marks)', 'Issues and challenges: (1) high purchase price of EVs compared with petrol/ diesel vehicles and limited access to finance; (2) limited range and range anxiety on long, steep mountain highways, and reduced battery performance in cold winters at high altitude; (3) too few public chargers and long charging times; (4) limited choice of models, dealers and after-sales service; shortage of trained technicians and spare parts; (5) high cost of battery replacement, uncertain resale value and lack of battery recycling; (6) grid capacity and the dry-season (winter) fall in hydropower generation, when Bhutan imports some power; (7) low public awareness and habits; (8) loss of fuel tax revenue for government.
Possible interventions: tax and duty exemptions, subsidies and low-interest green loans for EVs (especially taxis); building a reliable charging network first, through government and public-private partnership; converting government pool vehicles, taxis and city buses first to create demand; training technicians at TVET institutes and colleges; warranties and battery leasing/ swapping models; battery recycling and disposal regulations; smart and off-peak charging, and solar charging stations; awareness campaigns and pilot projects showing real costs; replacing lost fuel tax with other revenue measures.', null, '[{"point": "Issues: high upfront vehicle cost, limited range/ range anxiety on long mountain roads, cold-weather battery performance, few chargers, long charging time, limited models/ dealers, lack of technicians and spares, battery replacement cost and disposal, grid load and winter (dry season) power shortfall, resale value, public awareness", "marks": 5}, {"point": "Interventions: tax/ duty exemptions, subsidies and green loans; build charging network first (PPP); fleet conversion (taxis, buses, government); training; battery recycling rules; smart charging; awareness and pilot projects", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2020-case2', 4, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Decarbonization of transportation has potential to reduce environmental pollution and sustain the carbon neutral vision of Bhutan. As an electricity abundant country, switching the transport system from the current fossil fuel based transport system to an electricity based transport system seems to be a viable option. In view of this, answer the following.

5. What policy and regulatory changes may be needed for the successful introduction of the proposed technology? (10 marks)', 'Policy and regulatory changes: (1) a national electric mobility policy and roadmap with clear targets (for example, a share of new vehicle registrations, all taxis and government vehicles electric by a set year), linked to the national climate, energy and transport policies; (2) fiscal policies - exemption or reduction of customs duty, sales tax and green tax on EVs and chargers, higher taxes on fossil-fuel vehicles, subsidies or rebates, and green financing through banks; (3) electricity regulation - a special tariff for EV charging (off-peak rates), rules allowing private companies to own and operate charging stations and sell electricity, and grid connection standards; (4) technical regulations and standards - type approval of EVs, charger and connector standards, electrical and fire safety codes, battery standards; (5) building and urban planning codes requiring charging points in new buildings and car parks and dedicated EV parking; (6) battery end-of-life rules - extended producer responsibility, collection and recycling; (7) public procurement rules requiring government agencies to buy EVs; (8) registration, inspection and insurance rules adapted for EVs; (9) certification of EV technicians and inclusion of EV courses in TVET and engineering curricula; (10) gradual restrictions on the import of old or highly polluting vehicles. Policies should be reviewed regularly as the technology and costs change.', null, '[{"point": "National EV/ e-mobility policy and targets (share of new vehicles, fleets), integrated with low-emission/ carbon-neutral and transport policies", "marks": 3}, {"point": "Fiscal measures: import duty/ sales tax exemptions, higher taxes on fossil vehicles, subsidies, financing schemes, electricity tariff for charging", "marks": 3}, {"point": "Regulations: vehicle and charger technical standards and safety, licensing of charging operators, building codes for charging points, battery recycling/ extended producer responsibility, registration/ road-worthiness rules for EVs, technician certification, phasing out old fossil vehicles, procurement rules (government buys EVs)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2020-case2', 5, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The fissile isotope present in natural uranium (about 0.7%) is', null, 'Natural uranium is about 99.3% U-238 and 0.7% U-235; U-235 is the fissile isotope (Pu-239 is made in reactors, Th-232 is fertile).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Th-232', false, 1), ('B', 'U-235', true, 2), ('C', 'Pu-239', false, 3), ('D', 'U-238', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a thick cylinder subjected to internal pressure, the hoop (circumferential) stress is maximum at the', null, 'Lame''s equations: hoop stress σt = A + B/r² is largest at the inner radius and falls towards the outer surface.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'same at all radii', false, 1), ('B', 'outer surface', false, 2), ('C', 'middle of the wall', false, 3), ('D', 'inner surface', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Of the following hydraulic turbines, the one with the highest specific speed is the', null, 'Specific speed rises from impulse turbines (Pelton, Turgo) through Francis to propeller/ Kaplan turbines, which suit low heads and large flows.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Francis turbine', false, 1), ('B', 'Kaplan turbine', true, 2), ('C', 'Turgo impulse turbine', false, 3), ('D', 'Pelton wheel', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Compared with a flat belt drive, a V-belt drive', null, 'The wedge action of the V-belt in the sheave groove increases the effective friction, so V-belts transmit more power with less slip and suit short centre distances.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'cannot be used for short centre distances', false, 1), ('B', 'must always be used as a crossed belt', false, 2), ('C', 'gives a better grip because of the wedging action in the groove, so it can transmit more power', true, 3), ('D', 'slips more and transmits less power', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The stiffness of a closely coiled helical spring (wire diameter d, mean coil diameter D, n active turns, modulus of rigidity G) is', null, 'Deflection δ = 8WD³n/(Gd⁴), so stiffness k = W/δ = Gd⁴/(8D³n).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gd⁴/(8D³n)', true, 1), ('B', '8D³n/(Gd⁴)', false, 2), ('C', 'Gd³/(8D⁴n)', false, 3), ('D', 'Ed⁴/(64D³n)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A round steel rod carries an axial tensile load of 50 kN. If the permissible tensile stress is 100 MPa, the minimum diameter of the rod is about', null, 'Area = 50 000/100 = 500 mm²; d = √(4 x 500/π) = √636.6 = 25.2 mm, so about 25 mm.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '32 mm', false, 1), ('B', '18 mm', false, 2), ('C', '25 mm', true, 3), ('D', '50 mm', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a pumped storage hydropower plant, water is pumped from the lower reservoir to the upper reservoir', null, 'Pumped storage uses surplus off-peak electricity to pump water up, then generates during peak demand; the round-trip (turnaround) efficiency is about 70-80%.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'continuously while the turbines generate', false, 1), ('B', 'only during the monsoon', false, 2), ('C', 'during peak-load hours', false, 3), ('D', 'during off-peak hours, using surplus (cheap) electricity', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The change of entropy when 1 kg of water (specific heat cpw) is heated at constant pressure from T₁ to T₂ (in kelvin) is', null, 'ds = cpw dT/T, so Δs = cpw logₑ(T₂/T₁); with 0 °C (273 K) as datum the entropy of water at T K is cpw logₑ(T/273).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'cpw log₁₀(T₂/T₁)', false, 1), ('B', 'cpw logₑ(T₂/T₁)', true, 2), ('C', 'cpw (T₂ - T₁)', false, 3), ('D', 'cpw (T₂ - T₁)/T₁', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
commit;

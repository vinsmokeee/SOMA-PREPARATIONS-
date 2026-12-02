-- ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'civil-engineering', 'Civil Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'civil-engineering') is null then raise exception 'unknown specialisation civil-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The cable resists external load by', null, 'A cable is flexible and carries load in pure tension.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bending', false, 1), ('B', 'Tension', true, 2), ('C', 'Compression & Bending', false, 3), ('D', 'Compression', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The fixed end moment MFAB for the given beam (AB fixed at both ends, each half of length L, with a couple M applied at mid-span) is', null, 'For a couple M at a point a from A and b from B on a fixed beam of span l, the fixed end moment at A is Mb(2a − b)/l²; with a = b = L, l = 2L it is M/4.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2016-m2-beam.png')
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'M/4', true, 1), ('B', 'M/2', false, 2), ('C', 'Zero', false, 3), ('D', 'M/8', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Strength of concrete is directly proportional to', null, 'Strength rises as the water-cement ratio falls, i.e. it is directly proportional to the cement-water ratio (Lyse''s rule).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cement water ratio', true, 1), ('B', 'Water cement ratio', false, 2), ('C', 'Sand cement ratio', false, 3), ('D', 'Water aggregate ratio', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For protection from frost, concrete should be', null, 'Frost-resistant concrete must be dense, crack-free and well bonded.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'free from cracks.', false, 1), ('B', 'adhesion between mortar and aggregate should be perfect.', false, 2), ('C', 'All of the above.', true, 3), ('D', 'dense', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The pH value of water for quality concrete shall not be less than', null, 'IS 456 requires mixing water with pH not less than 6.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2', false, 1), ('B', '12', false, 2), ('C', '4', false, 3), ('D', '6', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Deep beams are designed for', null, 'Deep beams are designed for both bending (lever-arm method) and shear.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above.', false, 1), ('B', 'bending moment only.', false, 2), ('C', 'both shear force & bending moment.', true, 3), ('D', 'shear force only.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Loss of stress with time at constant strain in steel is called', null, 'Loss of stress at constant strain is relaxation (creep is strain growth at constant stress).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ductility', false, 1), ('B', 'Creep', false, 2), ('C', 'Shrinkage', false, 3), ('D', 'Relaxation', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In-case of 2-way slab, the limiting deflection of the slab is', null, 'Deflection of a two-way slab is governed by the shorter span (IS 456 uses it for the span/depth ratio).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'primarily a function of the long span.', false, 1), ('B', 'dependent on both long and short spans.', false, 2), ('C', 'independent of long or short span.', false, 3), ('D', 'primarily a function of the short span.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Given that ''φ'' is the angle of internal friction, ''P'' is the safe bearing capacity and ''γ'' is the unit weight of soil, the minimum depth of the foundation of a masonry footing is given by', null, 'Rankine''s formula: h = (P/γ)[(1 − sin φ)/(1 + sin φ)]².', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '(P/γ) [(1 + sin φ)/(1 − sin φ)]', false, 1), ('B', '(P/γ) [(1 − sin φ)/(1 + sin φ)]²', true, 2), ('C', '(P/γ) [(1 − sin φ)/(1 + sin φ)]', false, 3), ('D', '(P/γ) [(1 + sin φ)/(1 − sin φ)]²', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In an RCC beam, side face reinforcement is provided if its depth exceeds', null, 'IS 456 cl. 26.5.1.3: side face reinforcement where the web depth exceeds 750 mm.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '750 mm', true, 1), ('B', '300 mm', false, 2), ('C', '700 mm', false, 3), ('D', '500 mm', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The purpose of reinforcement in pre-stressed concrete is to', null, 'The high-tensile tendons put an initial compressive stress into the concrete.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above.', false, 1), ('B', 'impart initial compressive stress in concrete.', true, 2), ('C', 'resist tensile stresses.', false, 3), ('D', 'provide adequate bond stress.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The bond strength between steel and concrete is due to', null, 'Bond comes from adhesion and friction (plus mechanical interlock of deformed bars).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'adhesion.', false, 1), ('B', 'None of the above.', false, 2), ('C', 'both friction & adhesion.', true, 3), ('D', 'friction.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The efficient and economical section used as a beam is', null, 'An I-section places most material in the flanges, far from the neutral axis - high section modulus per unit weight.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Circular section', false, 1), ('B', 'Angles', false, 2), ('C', 'H section', false, 3), ('D', 'I section', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Generally the purlins are placed at the panel points so as to avoid', null, 'Loads applied at panel points avoid bending in the rafter, which then carries axial force only.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'shear force in rafter.', false, 1), ('B', 'deflection of rafter.', false, 2), ('C', 'bending moment in rafter.', true, 3), ('D', 'axial force in rafter.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is true for the discharge through a triangular notch:', null, 'V-notch: Q = (8/15) Cd tan(θ/2) √(2g) H^(5/2).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'Q = (8/15) Cd tan(θ/2) √(2g) H^(5/2)', true, 2), ('C', 'Q = (2/3) Cd tan(θ/2) √(2gH)', false, 3), ('D', 'Q = (2/3) Cd tan(θ/2) √(2g) H^(3/2)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For a laminar flow through a circular pipe,', null, 'Laminar (Poiseuille) flow in a pipe: umax = 2 × mean velocity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the maximum velocity = 2.0 times the average velocity.', true, 1), ('B', 'the maximum velocity = specific gravity of water times the average velocity.', false, 2), ('C', 'the maximum velocity = 9.8 times the average velocity.', false, 3), ('D', 'the maximum velocity = 1.5 times the average velocity.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The aggregate is called coarse aggregate if it is completely retained on', null, 'Coarse aggregate is retained on the 4.75 mm IS sieve.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15mm sieve', false, 1), ('B', '4.75 mm sieve', true, 2), ('C', '29 mm sieve', false, 3), ('D', '10 mm sieve', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If a rectangular section has dimension of 10 cm x 20 cm. What would be the ratio of moment of inertia about x-axis passing through its centroid to the moment of inertia about y-axis passing through its centroid?', null, 'Ix/Iy = (bd³/12)/(db³/12) = (d/b)² = (20/10)² = 4.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4', true, 1), ('B', '6', false, 2), ('C', '2', false, 3), ('D', '8', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A simply supported beam PQ carries a u.d.l of ω throughout the span. What concentrated load should be applied at the center to cause the same bending magnitude of moment as u.d.l?', null, 'wl²/8 = Wl/4 gives W = wl/2.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ωl', false, 1), ('B', 'ωl/2', true, 2), ('C', 'ω l /8', false, 3), ('D', 'ω l /4', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Torsional formula is valid if the shearing stress are', null, 'The torsion formula assumes linear elastic behaviour: shear stress within the proportional limit.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'uniform throughout the cross-section.', false, 1), ('B', 'within the shearing proportional limit.', true, 2), ('C', 'zero throughout the cross-section.', false, 3), ('D', 'caused due to twisting moment applied only at the free end.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In case of T-Section the maximum bending stress will occur at', null, 'The neutral axis of a T-section lies near the flange, so the extreme fibre of the web is farthest from it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'extreme fiber in the flange.', false, 1), ('B', 'neutral axis.', false, 2), ('C', 'extreme fiber in the web.', true, 3), ('D', 'junction of web and flange.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The 4 h unit hydrograph of a basin can be approximated as a triangle with base period of 48 h and a peak ordinate of 200 m3/s. The area of the basin would be', null, 'Volume = ½ × 48 × 3600 × 200 = 17.28 × 10⁶ m³ = 1 cm over the area: A = 1.728 × 10⁹ m² = 1728 km².', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1728 km2', true, 1), ('B', '5184 km2', false, 2), ('C', '3456 km2', false, 3), ('D', '864 km2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For a given storm, the average depth of rainfall over an area', null, 'Average depth over an area decreases as the area increases (depth-area relation).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'increases with increase in area.', false, 1), ('B', 'None of the above.', false, 2), ('C', 'has no relation with area.', false, 3), ('D', 'decreases with increase in area.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If the resultant falls outside the middle third for reservoir full condition the gravity dam may fail due to', null, 'Outside the middle third, tension develops at the heel (upstream face) in reservoir-full condition.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'crushing', false, 1), ('B', 'tension', true, 2), ('C', 'sliding', false, 3), ('D', 'over turning', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The maximum water content at which a reduction in water content does not cause a decrease in volume of soil is known as', null, 'Below the shrinkage limit, further drying causes no volume decrease.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ductile limit', false, 1), ('B', 'Liquid limit', false, 2), ('C', 'Plastic limit', false, 3), ('D', 'Shrinkage limit', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Terzaghi''s bearing capacity factors are a function of', null, 'Nc, Nq and Nγ depend only on the angle of internal friction φ.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'friction angle between footing and soil.', false, 1), ('B', 'None of the above.', false, 2), ('C', 'internal friction angle.', true, 3), ('D', 'cohesion.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Type of shear failure that is expected for a dense sand or a stiff clay is', null, 'Dense sand and stiff clay fail in general shear.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'punching shear failure.', false, 1), ('B', 'local shear failure.', false, 2), ('C', 'general shear failure.', true, 3), ('D', 'All of the above.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If the Froude number in open channel flow is equal to 1, the flow is called', null, 'Froude number 1 = critical flow.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Critical', true, 1), ('B', 'Streaming flow', false, 2), ('C', 'Sub critical', false, 3), ('D', 'Super critical', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Water hammer in penstock is caused by', null, 'Water hammer is the pressure surge from a sudden change in discharge (valve closure).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'sudden change in the temperature.', false, 1), ('B', 'very gradual change in the discharge.', false, 2), ('C', 'sudden change in the water level in the reservoir.', false, 3), ('D', 'sudden change in discharge.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A saturated undisturbed sample from a clay stratum has a moisture content of 22.22% and a specific gravity of solids of 2.70 (printed as ''specific weight''). Assuming γw = 10 kN/m³, calculate:

a) The void ratio (e) (2.5 marks)', 'a) For a saturated soil S = 1, so Se = wG gives e = wG = 0.2222 × 2.70 = 0.60.', null, '[{"point": "Saturated, so S = 1 and e = wG = 0.2222 × 2.70 = 0.60", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Calculations and model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2016-s1', 1, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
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
  values ('ME', 'short_answer', 'A saturated undisturbed sample from a clay stratum has a moisture content of 22.22% and a specific gravity of solids of 2.70 (printed as ''specific weight''). Assuming γw = 10 kN/m³, calculate:

b) The saturated unit weight of the clay (γsat) (2.5 marks)', 'b) γsat = (G + e)γw/(1 + e) = (2.70 + 0.60) × 10/(1 + 0.60) = 33/1.6 = 20.6 kN/m³ (20.63 kN/m³).', null, '[{"point": "γsat = (G + e)γw/(1 + e) = (2.70 + 0.60) × 10/1.60 = 20.6 kN/m³", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Calculations and model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2016-s1', 2, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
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
  values ('ME', 'short_answer', 'Design a plain concrete footing for a 450 mm wall carrying 300 kN per metre length. Assume grade M20 concrete and a safe bearing capacity of the soil of 200 kN/m². (5 marks)', 'Load per metre = 300 kN; allow about 10% for the footing self-weight: 330 kN. Width B = 330/200 = 1.65 m; adopt B = 1.70 m.
Upward soil pressure from the wall load q0 = 300/1.70 = 176.5 kN/m² = 0.1765 N/mm². Projection beyond the wall face = (1.70 − 0.45)/2 = 0.625 m.
For plain concrete footings, IS 456 cl. 34.1.3 limits the dispersion angle: tan α ≥ 0.9 √(100 q0/fck + 1) = 0.9 √(100 × 0.1765/20 + 1) = 0.9 × 1.372 = 1.235.
Depth D ≥ 0.625 × 1.235 = 0.77 m; adopt D = 800 mm (it may be built as two steps of 400 mm).
Check: self-weight = 1.70 × 0.80 × 24 = 32.6 kN/m; pressure = (300 + 32.6)/1.70 = 196 kN/m² < 200 kN/m² - safe. No reinforcement is needed because the dispersion keeps tension in the concrete within limits; a 75-100 mm lean concrete levelling course is laid below.', null, '[{"point": "Self-weight about 10% (30 kN/m): width = 330/200 = 1.65 m; adopt B = 1.70 m", "marks": 1.5}, {"point": "Soil pressure q0 = 300/1.7 = 176.5 kN/m² = 0.1765 N/mm²; projection = (1.70 − 0.45)/2 = 0.625 m", "marks": 1}, {"point": "IS 456 cl. 34.1.3: tan α ≥ 0.9√(100q0/fck + 1) = 1.235; depth ≥ 0.625 × 1.235 = 0.77 m; adopt 0.80 m", "marks": 1.5}, {"point": "Check with actual self-weight (1.7 × 0.8 × 24 = 32.6 kN): (300 + 32.6)/1.7 = 196 < 200 kN/m²; sketch (plain or stepped section, no reinforcement)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Calculations and model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A developer is considering two projects. Give each answer to the nearest dollar.

a) Project A has a capital cost of $1,490,000 and a life of 20 years. Income will be $430,000 per year and at the end of 20 years the project can be sold for $500,000. The discount rate is 20%. What is the Net Present Value of Project A? (2.5 marks)', 'a) Project A: annuity factor (20%, 20 years) = (1 − 1.2⁻²⁰)/0.2 = 4.8696; PV of income = 430,000 × 4.8696 = 2,093,919. PV of sale = 500,000/1.2²⁰ = 500,000/38.338 = 13,042. NPV = 2,093,919 + 13,042 − 1,490,000 = $616,961.', null, '[{"point": "PV factor (20%, 20 yr) = 4.8696; PV income = 2,093,919; PV sale = 500,000/1.2²⁰ = 13,042; NPV = 2,106,961 − 1,490,000 = $616,961", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Calculations and model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2016-s3', 1, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A developer is considering two projects. Give each answer to the nearest dollar.

b) Project B has a capital cost of $960,000 and a life of 10 years. Income will be $195,000 per year and at the end of 10 years the project can be sold for $500,000. The discount rate is 11%. What is the Net Present Value of Project B? (2.5 marks)', 'b) Project B: annuity factor (11%, 10 years) = (1 − 1.11⁻¹⁰)/0.11 = 5.8892; PV of income = 195,000 × 5.8892 = 1,148,400. PV of sale = 500,000/1.11¹⁰ = 500,000/2.8394 = 176,092. NPV = 1,148,400 + 176,092 − 960,000 = $364,492.
Both NPVs are positive, so both projects are acceptable; Project A adds more value.', null, '[{"point": "PV factor (11%, 10 yr) = 5.8892; PV income = 1,148,400; PV sale = 500,000/1.11¹⁰ = 176,092; NPV = 1,324,492 − 960,000 = $364,492", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Calculations and model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2016-s3', 2, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Study the cantilever in the figure: fixed at A; a uniformly distributed load of 8 kN/m acts on BC and a point load of 4 kN acts at the free end D (AB = 1 m, BC = 2 m, CD = 1 m). Answer a and b.

a) Draw the free body diagram and determine the support reactions. (2 marks)', 'a) FBD: the UDL on BC is replaced by a resultant 8 × 2 = 16 kN acting 2 m from A; the 4 kN load acts 4 m from A; at the fixed end A act a vertical reaction VA, a horizontal reaction HA and a fixing moment MA.
ΣH = 0: HA = 0. ΣV = 0: VA = 16 + 4 = 20 kN (upward). ΣM about A: MA = 16 × 2 + 4 × 4 = 48 kNm (anticlockwise reaction; the beam hogs).', null, '[{"point": "FBD with the 16 kN resultant at 2 m from A; VA = 20 kN upward, HA = 0, MA = 16 × 2 + 4 × 4 = 48 kNm (anticlockwise, hogging)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Calculations and model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2016-s4', 1, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2016-cantilever.png')
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Study the cantilever in the figure: fixed at A; a uniformly distributed load of 8 kN/m acts on BC and a point load of 4 kN acts at the free end D (AB = 1 m, BC = 2 m, CD = 1 m). Answer a and b.

b) Determine the values and draw the diagrams for shear force and bending moment due to the imposed load on the cantilever. (3 marks)', 'b) Shear force (taking sections from the free end D): DC: 4 kN (constant); CB: 4 + 8x, rising linearly from 4 kN at C to 20 kN at B; BA: 20 kN (constant).
Bending moment (hogging, negative): at D = 0; at C = −4 × 1 = −4 kNm; at B = −(4 × 3 + 16 × 1) = −28 kNm; at A = −(4 × 4 + 16 × 2) = −48 kNm.
BMD: straight line from 0 at D to −4 kNm at C, a parabola from −4 kNm at C to −28 kNm at B, then a straight line to −48 kNm at A (maximum at the support). SFD: rectangle 4 kN on DC, sloping line 4 → 20 kN on CB, rectangle 20 kN on BA.', null, '[{"point": "SF: 4 kN on DC, rising linearly to 20 kN over CB, 20 kN on BA; BM: 0 at D, −4 kNm at C, −28 kNm at B, −48 kNm at A (parabolic over BC, linear elsewhere); diagrams drawn", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Calculations and model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2016-s4', 2, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2016-cantilever.png')
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A private construction firm in Bhutan has recruited you as a project engineer. As part of your first assignment, answer the following questions.

A road embankment is 12 m wide at the formation level with side slopes of 2:1. The average height of the embankment is 4.0 m with an average gradient of 1 in 30 from the 210 m contour to the 330 m contour. Find the length of the road and the quantity of earthwork. (5 marks)', 'Rise between the contours = 330 − 210 = 120 m. With a gradient of 1 in 30, length of road = 120 × 30 = 3,600 m.
Cross-sectional area of the embankment (formation width b = 12 m, side slope s = 2 horizontal : 1 vertical, height h = 4 m): A = bh + sh² = 12 × 4 + 2 × 16 = 80 m².
Quantity of earthwork (filling) = 80 × 3,600 = 288,000 m³ (average-height method; a prismoidal correction would need the end heights).', null, '[{"point": "Rise = 330 − 210 = 120 m; length = 120 × 30 = 3,600 m", "marks": 2}, {"point": "Area = bh + sh² = 12 × 4 + 2 × 4² = 80 m²", "marks": 2}, {"point": "Earthwork = 80 × 3,600 = 288,000 m³ (filling)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Calculations and model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2016-case1', 1, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A private construction firm in Bhutan has recruited you as a project engineer. As part of your first assignment, answer the following questions.

Use the half-hour unit hydrograph for a 170 km² catchment, together with the excess rainfall hyetograph, to calculate the resulting surface runoff hydrograph. Unit hydrograph ordinates (m³/s) at t = 0, 0.5, 1.0 … 8.0 h: 0, 2.0, 5.0, 8.0, 12.0, 15.0, 14.0, 12.0, 8.4, 5.9, 4.1, 2.9, 2.0, 1.4, 1.0, 0.6, 0. Excess rainfall intensity in successive half-hours starting at t = 0: 4, 12, 0, 4 mm/hour. (15 marks)', '1) Unit depth of the given UH: volume = Σ ordinates × Δt = 94.3 × 1,800 = 169,740 m³; depth = 169,740/(170 × 10⁶) = 0.001 m = 1 mm. So the UH is the response to 1 mm of excess rain in half an hour.
2) Excess rainfall depths per half hour = intensity × 0.5 h: 2 mm, 6 mm, 0 mm, 2 mm (total 10 mm).
3) Convolution: Q(t) = 2 U(t) + 6 U(t − 0.5) + 0 × U(t − 1.0) + 2 U(t − 1.5).
t (h): 2U | 6U lag 0.5 | 2U lag 1.5 | Q (m³/s)
0: 0 | - | - | 0
0.5: 4 | 0 | - | 4
1.0: 10 | 12 | - | 22
1.5: 16 | 30 | 0 | 46
2.0: 24 | 48 | 4 | 76
2.5: 30 | 72 | 10 | 112
3.0: 28 | 90 | 16 | 134 (peak)
3.5: 24 | 84 | 24 | 132
4.0: 16.8 | 72 | 30 | 118.8
4.5: 11.8 | 50.4 | 28 | 90.2
5.0: 8.2 | 35.4 | 24 | 67.6
5.5: 5.8 | 24.6 | 16.8 | 47.2
6.0: 4.0 | 17.4 | 11.8 | 33.2
6.5: 2.8 | 12.0 | 8.2 | 23.0
7.0: 2.0 | 8.4 | 5.8 | 16.2
7.5: 1.2 | 6.0 | 4.0 | 11.2
8.0: 0 | 3.6 | 2.8 | 6.4
8.5: - | 0 | 2.0 | 2.0
9.0: - | - | 1.2 | 1.2
9.5: - | - | 0 | 0
4) Check: Σ Q = 943 m³/s × 1,800 s = 1.697 × 10⁶ m³ = 10 mm over 170 km² - equals the total excess rain. Peak runoff 134 m³/s at 3.0 h; runoff ends at 9.5 h.', null, '[{"point": "Unit depth of the UH: Σ ordinates 94.3 × 1,800 s/170 km² ≈ 1 mm", "marks": 3}, {"point": "Excess rainfall depths per half hour: 2, 6, 0, 2 mm (total 10 mm)", "marks": 3}, {"point": "Convolution table: Q(t) = 2U(t) + 6U(t − 0.5) + 0 + 2U(t − 1.5)", "marks": 5}, {"point": "Runoff ordinates: 0, 4, 22, 46, 76, 112, 134 (peak at 3.0 h), 132, 118.8 … 1.2, 0 m³/s ending at 9.5 h; check volume = 10 mm", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Calculations and model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2016-case1', 2, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A private construction firm in Bhutan has recruited you as a project engineer. As part of your first assignment, answer the following questions.

The optimistic, most likely and pessimistic times for a group of activities are given below. Activity times (optimistic, most likely, pessimistic): A 7, 15, 22; B 8, 13, 21; C 3, 7, 13; D 18, 29, 41; E 5, 10, 14; F 10, 15, 22; G 6, 14, 21. Find the mean and variance of the duration of each activity, assuming they fit a beta probability distribution. (5 marks)', 'Beta (PERT) estimates: mean te = (a + 4m + b)/6; variance σ² = ((b − a)/6)².
Activity | mean | variance
A | (7 + 60 + 22)/6 = 14.83 | (15/6)² = 6.25
B | (8 + 52 + 21)/6 = 13.50 | (13/6)² = 4.69
C | (3 + 28 + 13)/6 = 7.33 | (10/6)² = 2.78
D | (18 + 116 + 41)/6 = 29.17 | (23/6)² = 14.69
E | (5 + 40 + 14)/6 = 9.83 | (9/6)² = 2.25
F | (10 + 60 + 22)/6 = 15.33 | (12/6)² = 4.00
G | (6 + 56 + 21)/6 = 13.83 | (15/6)² = 6.25', null, '[{"point": "te = (a + 4m + b)/6 and σ² = ((b − a)/6)²", "marks": 1}, {"point": "Means: A 14.83, B 13.50, C 7.33, D 29.17, E 9.83, F 15.33, G 13.83", "marks": 2}, {"point": "Variances: A 6.25, B 4.69, C 2.78, D 14.69, E 2.25, F 4.00, G 6.25", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Calculations and model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2016-case1', 3, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A private construction firm in Bhutan has recruited you as a project engineer. As part of your first assignment, answer the following questions.

The network relating all of these activities is given in the diagram: A (1-2), B (1-3), C (2-3), D (2-4), E (3-4), F (3-5), G (4-5). Activity times (optimistic, most likely, pessimistic): A 7, 15, 22; B 8, 13, 21; C 3, 7, 13; D 18, 29, 41; E 5, 10, 14; F 10, 15, 22; G 6, 14, 21. Using the beta means and variances, find for each event 1 to 5 the earliest event time, the latest event time and the float (each as mean and variance), and show all values on the network diagram. (10 marks)', 'Forward pass (earliest event times, variance along the longest path):
TE1 = 0 (var 0). TE2 = 14.83 (var 6.25). TE3 = max(B = 13.50; A + C = 22.17) = 22.17 (var 6.25 + 2.78 = 9.03). TE4 = max(TE2 + D = 44.00; TE3 + E = 32.00) = 44.00 (var 6.25 + 14.69 = 20.94). TE5 = max(TE4 + G = 57.83; TE3 + F = 37.50) = 57.83 (var 20.94 + 6.25 = 27.19).
Backward pass (latest event times; the project end is fixed at 57.83, so variances are summed backward along the governing path):
TL5 = 57.83 (var 0). TL4 = 57.83 − 13.83 = 44.00 (var 6.25). TL3 = min(44.00 − 9.83 = 34.17; 57.83 − 15.33 = 42.50) = 34.17 (var 6.25 + 2.25 = 8.50). TL2 = min(44.00 − 29.17 = 14.83; 34.17 − 7.33 = 26.83) = 14.83 (var 6.25 + 14.69 = 20.94). TL1 = min(14.83 − 14.83 = 0; 34.17 − 13.50 = 20.67) = 0 (var 27.19).
Event | TE mean | TE var | TL mean | TL var | float mean | float var (TE var + TL var)
1 | 0 | 0 | 0 | 27.19 | 0 | 27.19
2 | 14.83 | 6.25 | 14.83 | 20.94 | 0 | 27.19
3 | 22.17 | 9.03 | 34.17 | 8.50 | 12.00 | 17.53
4 | 44.00 | 20.94 | 44.00 | 6.25 | 0 | 27.19
5 | 57.83 | 27.19 | 57.83 | 0 | 0 | 27.19
Critical path A-D-G (events 1-2-4-5): expected duration 57.83, variance 27.19, standard deviation 5.21. Event 3 has a float of 12.0. On the diagram write TE/TL (and variances) beside each node and mark the critical path.', null, '[{"point": "Forward pass: TE1 = 0; TE2 = 14.83 (var 6.25); TE3 = 22.17 (via A-C, var 9.03); TE4 = 44.00 (via A-D, var 20.94); TE5 = 57.83 (via G, var 27.19)", "marks": 4}, {"point": "Backward pass from TL5 = 57.83: TL4 = 44.00; TL3 = 34.17 (via E); TL2 = 14.83 (via D); TL1 = 0; variances summed backward along the governing path (0, 6.25, 8.50, 20.94, 27.19)", "marks": 3}, {"point": "Float (slack) = TL − TE: events 1, 2, 4, 5 = 0 (critical path A-D-G, 57.83, σ ≈ 5.2); event 3 = 12.0; values shown on the network", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["FLAGGED: variance of latest event times and of float follows one textbook convention (backward pass from a fixed project end; float variance = TE variance + TL variance) - an engineer should confirm the expected convention.", "Calculations and model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2016-case1', 4, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2016-network.png')
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A private construction firm in Bhutan has recruited you as a project engineer. As part of your first assignment, answer the following questions.

Design a concrete masonry dam (consider unit length) with the following data: total height of the dam 7 m; top width 1.8 m; bottom width 6 m; height of water stored 7 m; unit weight of concrete masonry 24 kN/m³; unit weight of water 10 kN/m³; coefficient of friction between masonry and soil 0.6; allowable factor of safety against sliding 1.50; permissible tensile and compressive stresses of the masonry 20 kg/cm² and 400 kg/cm²; neglect earthquake force. Hint: water is stored on the vertical side of the dam. (10 marks)', 'Section (unit length): vertical upstream (water) face; top width 1.8 m; downstream face sloping from 1.8 m to the 6 m base, i.e. a rectangle 1.8 × 7 m plus a triangle 4.2 × 7 m.
Weights: W1 = 1.8 × 7 × 24 = 302.4 kN, 0.9 m from the heel (5.1 m from the toe); W2 = ½ × 4.2 × 7 × 24 = 352.8 kN, 1.8 + 4.2/3 = 3.2 m from the heel (2.8 m from the toe). ΣV = 655.2 kN.
Water pressure: P = ½ γw H² = ½ × 10 × 7² = 245 kN, acting at 7/3 = 2.33 m above the base.
Sliding: FOS = μΣV/P = 0.6 × 655.2/245 = 1.60 > 1.50 - safe.
Overturning about the toe: resisting moment = 302.4 × 5.1 + 352.8 × 2.8 = 1,542.2 + 987.8 = 2,530.1 kNm; overturning moment = 245 × 2.333 = 571.7 kNm; FOS = 4.4 > 1.5 - safe.
Position of resultant from the toe: x = (2,530.1 − 571.7)/655.2 = 2.99 m; eccentricity from the centre e = 3.00 − 2.99 ≈ 0.01 m < B/6 = 1.0 m, so the resultant lies in the middle third and there is no tension.
Base stresses: p = (ΣV/B)(1 ± 6e/B) = 109.2 × (1 ± 0.01) ≈ 110 kN/m² (toe) and 108 kN/m² (heel). Permissible compression 400 kg/cm² ≈ 3,924 kN/m² and tension 20 kg/cm² ≈ 196 kN/m² - the section is safe in crushing and tension.
The given section (top 1.8 m, base 6 m) is therefore adequate. Note: uplift is not given and has been neglected; with full uplift (½ × 10 × 7 × 6 = 210 kN) the sliding FOS would drop to about 1.09, so in practice drainage holes or a shear key would be provided.', null, '[{"point": "Section: vertical upstream face; W1 = 1.8 × 7 × 24 = 302.4 kN, W2 = ½ × 4.2 × 7 × 24 = 352.8 kN; ΣV = 655.2 kN", "marks": 2}, {"point": "Water thrust P = ½ × 10 × 7² = 245 kN at 2.33 m above the base", "marks": 2}, {"point": "Sliding FOS = 0.6 × 655.2/245 = 1.60 > 1.5 - safe; overturning FOS = 2,530/571.7 = 4.4 - safe", "marks": 3}, {"point": "Resultant 2.99 m from the toe, e ≈ 0.01 m < B/6 = 1.0 m (middle third); stresses ≈ 110 and 108 kN/m², far below 3,924 kN/m² (400 kg/cm²); no tension. Note uplift neglected", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Uplift not given in the data and neglected; with full uplift the sliding check fails (noted in the model answer).", "Calculations and model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2016-case1', 5, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A private construction firm in Bhutan has recruited you as a project engineer. As part of your first assignment, answer the following questions.

Design a simple beam for a clear span of 5.10 m with the following data: length of bearing at each end 150 mm; superimposed dead load 18 kN/m; live load 12 kN/m; concrete grade M15 and steel grade Fe 415. Calculate the sectional dimensions of the beam and the reinforcement area, keeping b/d = 0.5. (5 marks)', 'Limit state method, IS 456:2000.
Effective span: c/c of bearings = 5.10 + 0.15 = 5.25 m; clear span + d = 5.10 + 0.60 = 5.70 m; adopt 5.25 m.
Loads: trial section b = 300 mm, D = 650 mm: self-weight = 0.30 × 0.65 × 25 = 4.9 kN/m. Total w = 18 + 12 + 4.9 = 34.9 kN/m; factored wu = 1.5 × 34.9 = 52.3 kN/m.
Mu = 52.3 × 5.25²/8 = 180 kNm; Vu = 52.3 × 5.25/2 = 137 kN.
Depth: Mu,lim = 0.138 fck b d² with b = 0.5d: d³ = 180 × 10⁶/(0.138 × 15 × 0.5) → d = 558 mm. Adopt d = 600 mm, b = 300 mm (b/d = 0.5), D = 650 mm with 50 mm effective cover (Mu,lim = 0.138 × 15 × 300 × 600² = 224 kNm > 180 kNm: under-reinforced).
Steel: 180 × 10⁶ = 0.87 × 415 × Ast × 600 × (1 − 415 Ast/(300 × 600 × 15)) → Ast ≈ 980 mm² (> minimum 0.85bd/fy = 369 mm²). Provide 2 nos 25 mm bars (982 mm²) at the bottom, with 2 nos 12 mm hanger bars at the top.
Shear: τv = 137 × 10³/(300 × 600) = 0.76 N/mm²; pt = 0.55%, τc (M15) ≈ 0.48 N/mm² < τv, so provide 2-legged 8 mm stirrups; spacing limited by the minimum shear steel rule to about 300 mm c/c (≤ 0.75d).', null, '[{"point": "Effective span = least of clear span + d and c/c of bearings = 5.25 m; trial b = 300, D = 650: self-weight 4.9 kN/m, w = 34.9 kN/m, wu = 52.3 kN/m", "marks": 1.5}, {"point": "Mu = wu l²/8 = 180 kNm; d required = (Mu/(0.138 fck × 0.5))^(1/3) ≈ 558 mm; adopt b = 300, d = 600 (b/d = 0.5), D = 650 mm", "marks": 1.5}, {"point": "Ast from Mu = 0.87 fy Ast d (1 − Ast fy/(b d fck)): ≈ 980 mm²; provide 2 nos 25 mm (982 mm²) or 3 nos 22 mm (1,140 mm²)", "marks": 1.5}, {"point": "Shear: Vu ≈ 137 kN, τv ≈ 0.76 N/mm² > τc ≈ 0.48: 2-legged 8 mm stirrups at 300 mm c/c", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Calculations and model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2016-case1', 6, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Suppose you are working as a civil engineer for a consulting firm. You have been assigned to come up with the design for the following works.

The floor of a hall 12 m by 6 m to the centres of the supporting walls consists of 3 beams spaced 3 m apart, the thickness of the slab being 130 mm. Design an intermediate beam. Allow a live load of 3,500 N/m². The dead load of the floor finish may be taken as 500 N/m². Use M15 concrete and Fe 250 steel. (25 marks)', 'Layout: the 12 m length is divided into four bays by three beams at 3 m centres; each beam spans 6 m between the walls (effective span 6 m, c/c of supports). The 130 mm slab acts with the beam, so the intermediate beam is designed as a simply supported T-beam (limit state method, IS 456:2000; M15, Fe 250).
Loads: slab self-weight 0.13 × 25 = 3.25 kN/m²; floor finish 0.5 kN/m²; live load 3.5 kN/m²; total 7.25 kN/m² × 3 m = 21.75 kN/m. Rib below the slab, trial bw = 300 mm, D = 500 mm: 0.30 × 0.37 × 25 = 2.78 kN/m. w = 24.5 kN/m; wu = 1.5 × 24.5 = 36.8 kN/m.
Design forces: Mu = 36.8 × 6²/8 = 165.5 kNm; Vu = 36.8 × 6/2 = 110.4 kN.
Effective flange width (cl. 23.1.2): bf = l0/6 + bw + 6Df = 6,000/6 + 300 + 6 × 130 = 2,080 mm, less than the 3,000 mm spacing - adopt 2,080 mm. d = 460 mm (50 mm cover to bar centre).
Neutral axis: moment capacity with xu = Df = 0.36 × 15 × 2,080 × 130 × (460 − 0.42 × 130) ≈ 592 kNm > 165.5 kNm, so the neutral axis lies in the flange and the beam is designed as rectangular with b = 2,080 mm.
Steel: 165.5 × 10⁶ = 0.87 × 250 × Ast × 460 × (1 − 250 Ast/(2,080 × 460 × 15)) → Ast ≈ 1,705 mm². Provide 4 nos 25 mm bars (1,963 mm²). Check xu = 0.87 × 250 × 1,963/(0.36 × 15 × 2,080) ≈ 38 mm < Df and < xu,max = 0.53d - under-reinforced.
Shear: τv = 110.4 × 10³/(300 × 460) = 0.80 N/mm² < τc,max (M15) = 2.5 N/mm². pt = 100 × 1,963/(300 × 460) = 1.42%, τc ≈ 0.67 N/mm²; Vus = (0.80 − 0.67) × 300 × 460 ≈ 18 kN (small). Minimum shear reinforcement governs: 2-legged 8 mm stirrups (Asv = 100 mm²), sv ≤ 0.87 fy Asv/(0.4 bw) = 182 mm - provide 8 mm 2-legged stirrups at 180 mm c/c, closer near the supports if desired. Two of the bottom bars may be curtailed beyond 0.15l from the supports only after checking; 2 nos 12 mm hanger bars at the top.
Deflection: l/d = 6,000/460 = 13, well within the basic value of 20 for simply supported beams modified for Fe 250 steel and flanged action - safe.
Detailing sketch: cross-section showing the 2,080 mm effective flange, 300 × 500 rib, 4-25 mm bottom bars, 2-12 mm top bars and 8 mm stirrups @ 180 mm; longitudinal section with stirrup spacing and bar anchorage at the wall supports.', null, '[{"point": "Layout: beams span 6 m (c/c of walls) at 3 m spacing; designed as a T-beam with the 130 mm slab as flange", "marks": 3}, {"point": "Loads per m: slab 3.25 + finish 0.5 + live 3.5 = 7.25 kN/m² × 3 m = 21.75; rib (300 × 370) 2.78; w = 24.5 kN/m; wu = 36.8 kN/m", "marks": 5}, {"point": "Mu = 36.8 × 6²/8 = 165.5 kNm; Vu = 110.4 kN; trial D = 500, d = 460 mm", "marks": 3}, {"point": "Flange width bf = l0/6 + bw + 6Df = 1,000 + 300 + 780 = 2,080 mm (< 3 m); capacity with xu = Df ≈ 592 kNm > Mu, so the neutral axis is in the flange", "marks": 4}, {"point": "Ast ≈ 1,705 mm²; provide 4 nos 25 mm Fe 250 bars (1,963 mm²); xu ≈ 38 mm < Df", "marks": 5}, {"point": "Shear: τv = 0.80 N/mm² > τc ≈ 0.67 (pt 1.42%) < τc,max 2.5; 2-legged 8 mm stirrups at 180 mm c/c; deflection check l/d = 13 within limits; detailing sketch", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Calculations and model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2016-case2', 1, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Suppose you are working as a civil engineer for a consulting firm. You have been assigned to come up with the design for the following works.

Design a cantilever retaining wall with the following requirements: overall height of wall 5 m; unit weight of soil 16,000 N/m³; top surface of the backing is level; angle of repose of soil 30°; the foundation shall not project on the retained side; safe bearing capacity of the soil 200 kN/m²; coefficient of friction µ = 0.45. Use M20 concrete and Fe 250 steel. (15 marks)', 'Interpretation: the base must not project on the retained (earth) side, so the wall is an L-shaped cantilever with the stem at the back edge and a toe only (for example a wall on a property line). Limit state method, IS 456:2000.
Earth pressure: Ka = (1 − sin 30°)/(1 + sin 30°) = 1/3. Pa = ½ × 1/3 × 16 × 5² = 66.7 kN/m at 5/3 = 1.67 m; overturning moment = 111.1 kNm/m.
Depth of foundation (Rankine): (200/16) × (1/3)² = 1.39 m - adopt 1.4 m below the front ground level (so the stem retains about 3.6 m above front ground; overall height 5.0 m).
Proportions: base 4.0 m long and 0.45 m thick; stem 0.40 m thick at the base, 0.20 m at the top, earth face vertical at the back edge; stem height 4.55 m.
Loads (per m, moments about the toe): stem rectangle 0.20 × 4.55 × 25 = 22.8 kN at 3.90 m; stem taper ½ × 0.20 × 4.55 × 25 = 11.4 kN at 3.73 m; base 4.0 × 0.45 × 25 = 45.0 kN at 2.0 m; soil on the toe 3.6 × 0.95 × 16 = 54.7 kN at 1.8 m. ΣV = 133.8 kN; resisting moment = 319.7 kNm.
Overturning: FOS = 319.7/111.1 = 2.9 > 1.55 - safe.
Pressure: x = (319.7 − 111.1)/133.8 = 1.56 m from the toe; e = 2.0 − 1.56 = 0.44 m < B/6 = 0.67 m. p = (133.8/4)(1 ± 6 × 0.44/4) = 55.6 kN/m² (toe) and 11.3 kN/m² (heel) - both positive and < 200 kN/m².
Sliding: friction = 0.45 × 133.8 = 60.2 kN < 1.5 × 66.7 = 100 kN, so provide a shear key 0.5 m deep under the base. Passive resistance in front over 1.9 m: Pp = ½ × 3 × 16 × 1.9² = 86.6 kN; using half of it (movement needed to mobilise full passive), FOS = (60.2 + 43.3)/66.7 = 1.55 > 1.5 - safe.
Stem: cantilever height 4.55 m; Mu = 1.5 × (1/3) × 16 × 4.55³/6 = 125.6 kNm/m. d required = √(125.6 × 10⁶/(0.148 × 20 × 1,000)) = 206 mm; provide d = 350 mm (D = 400 mm at the base). Ast ≈ 1,760 mm²/m: 20 mm bars @ 170 mm c/c on the earth face (1,848 mm²), half curtailed at mid-height. Shear τv = 82.8 × 10³/(1,000 × 350) = 0.24 N/mm² < τc - safe.
Toe slab (cantilever 3.6 m from the stem face): net upward moment at the stem face ≈ 274 − 171 = 103 kNm (service), Mu ≈ 154 kNm/m; d = 390 mm; Ast ≈ 1,940 mm²/m: 16 mm @ 100 mm c/c at the bottom (2,010 mm²), anchored into the stem; shear τv ≈ 0.14 N/mm² - safe.
Distribution and temperature steel: 0.15% of the gross section for mild steel, e.g. 10 mm @ 170 mm c/c horizontally in the stem and across the base; weep holes with a filter layer behind the stem.
Sketch: section showing the 5.0 m overall height, 4.0 m toe-only base, 0.45 m base, tapered stem, 0.5 m shear key, bar positions and weep holes.', null, '[{"point": "Ka = 1/3; Pa = ½ Ka γ H² = 66.7 kN/m at 1.67 m; Rankine minimum foundation depth (q/γ)((1 − sin φ)/(1 + sin φ))² = 1.39 m - adopt 1.4 m", "marks": 3}, {"point": "Proportions (L-wall, toe only): base 4.0 m × 0.45 m, stem 0.4 m at base tapering to 0.2 m at the back edge; ΣV ≈ 134 kN (with soil on the toe)", "marks": 3}, {"point": "Overturning FOS ≈ 2.9; resultant 1.56 m from the toe, e = 0.44 m < B/6; pressures 55.6 and 11.3 kN/m² < 200", "marks": 3}, {"point": "Sliding: friction 0.45 × 134 = 60 kN < 1.5 × 66.7 = 100 kN, so a 0.5 m shear key with passive resistance (half of Kp value used) gives FOS ≈ 1.55", "marks": 2}, {"point": "Stem: Mu = 1.5 Ka γ h³/6 = 126 kNm; d = 350 mm; Ast ≈ 1,760 mm²/m - 20 mm @ 170 c/c on the earth face; toe: Mu ≈ 154 kNm, Ast ≈ 1,940 mm²/m - 16 mm @ 100 c/c at the bottom; distribution 0.15%; sketch", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["FLAGGED: ''foundation shall not project on the retained side'' read as an L-wall with a toe only; foundation depth 1.4 m and shear key are assumptions - a structural engineer should check the design.", "Calculations and model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2016-case2', 2, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Suppose you are working as a civil engineer for a consulting firm. You have been assigned to come up with the design for the following works.

A rectangular channel is to carry 1.30 m³/s at a slope of 0.009. If the channel is lined with galvanised iron, n = 0.011 (printed as 0.0011), what is the minimum number of square metres of metal needed for each 100 m of channel? Neglect free board. (5 marks)', 'The metal lining covers the wetted perimeter, so the least metal is used by the most efficient (best hydraulic) rectangular section: b = 2y, A = 2y², P = 4y, R = A/P = y/2.
Manning: Q = (1/n) A R^(2/3) S^(1/2) → 1.30 = (1/0.011) × 2y² × (y/2)^(2/3) × 0.009^(1/2).
2y² × 0.630 y^(2/3) = 1.30 × 0.011/0.0949 = 0.1508 → y^(8/3) = 0.1197 → y = 0.451 m; b = 0.902 m.
Wetted perimeter P = 0.902 + 2 × 0.451 = 1.80 m. Metal needed for 100 m = 1.80 × 100 ≈ 180 m².
(With n read as 0.0011 as printed, y would be 0.19 m and about 76 m², but n = 0.0011 is not a realistic roughness for galvanised iron.)', null, '[{"point": "Least metal = least wetted perimeter = most efficient rectangular section: b = 2y, A = 2y², P = 4y, R = y/2", "marks": 2}, {"point": "Manning: 1.30 = (1/0.011)(2y²)(y/2)^(2/3)(0.009)^(1/2) → y ≈ 0.451 m, b ≈ 0.902 m", "marks": 2}, {"point": "P = 4y ≈ 1.80 m; metal per 100 m ≈ 180 m²", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Manning''s n printed as 0.0011; read as 0.011 for galvanised iron.", "Calculations and model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2016-case2', 3, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Suppose you are working as a civil engineer for a consulting firm. You have been assigned to come up with the design for the following works.

A short column of square section is to be designed to carry an axial load of 1,023 kN. Design the column as per the IS code. The permissible stresses in concrete and steel are 4 N/mm² and 130 N/mm². (5 marks)', 'Working stress method: P = σcc Ac + σsc Asc, with σcc = 4 N/mm², σsc = 130 N/mm².
Assume 1% steel: 1,023 × 10³ = Ag (0.99 × 4 + 0.01 × 130) = 5.26 Ag → Ag = 194,490 mm² → side 441 mm. Adopt 450 mm × 450 mm (Ag = 202,500 mm²). (Short column: le/D < 12 assumed.)
Steel: 1,023,000 = 4 (202,500 − Asc) + 130 Asc → Asc = (1,023,000 − 810,000)/126 = 1,690 mm², more than the minimum 0.8% (1,620 mm²) and less than 6%.
Provide 4 nos 25 mm bars (1,963 mm²), one in each corner (or 4 nos 20 mm + 4 nos 16 mm = 2,061 mm²).
Lateral ties: diameter ≥ ¼ × 25 = 6.25 mm and ≥ 6 mm → 8 mm; pitch ≤ least lateral dimension (450 mm), 16 × 25 = 400 mm and 300 mm → 8 mm ties @ 300 mm c/c. Clear cover 40 mm. Sketch the cross-section with the bars and ties.', null, '[{"point": "P = σcc Ac + σsc Asc (working stress); with 1% steel Ag = 1,023 × 10³/(0.99 × 4 + 0.01 × 130) = 194,500 mm² → 441 mm side; adopt 450 × 450 mm", "marks": 2}, {"point": "Asc = (1,023,000 − 4 × 202,500)/(130 − 4) ≈ 1,690 mm² (> 0.8% = 1,620 mm²)", "marks": 1.5}, {"point": "Provide 4 nos 25 mm (1,963 mm²) or 8 nos 16 mm + check; lateral ties 8 mm @ 300 mm c/c (≤ least dimension, 16φ, 300 mm); sketch", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Calculations and model answers written by Claude: please check before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Civil Engineering", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2016-case2', 4, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following increases the workability of a concrete mix without changing its water-cement ratio?', null, 'Superplasticisers disperse cement particles and raise workability at the same w/c; angular, flaky aggregate and less paste reduce it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Adding a superplasticiser', true, 1), ('B', 'Reducing the cement paste content', false, 2), ('C', 'Using a finer, more flaky aggregate', false, 3), ('D', 'Using angular crushed aggregate instead of rounded', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
commit;

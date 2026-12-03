-- ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'civil-engineering', 'Civil Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'civil-engineering') is null then raise exception 'unknown specialisation civil-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For the laminar flow through a pipe, the shear stress over the cross section', null, 'In laminar pipe flow τ = (−dp/dx)·r/2: zero at the centre, rising linearly to a maximum at the wall.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'varies directly as the distance from the center of the pipe', true, 1), ('B', 'varies inversely as the distance from the center of the pipe', false, 2), ('C', 'remains constant over the cross section', false, 3), ('D', 'varies directly as the distance from the surface of the pipe', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A frame, which has got more number of members than given by the formula n = (2j − 3), is called a', null, 'More members than 2j − 3 makes the frame redundant (statically indeterminate).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'deficient frame', false, 1), ('B', 'perfect frame', false, 2), ('C', 'redundant frame', true, 3), ('D', 'RCC frame', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Cause for the secondary consolidation is:', null, 'Secondary consolidation is creep - plastic readjustment of the soil skeleton after excess pore pressure is gone.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hydrostatic pressure', false, 1), ('B', 'Hydrodynamic pressure', false, 2), ('C', 'Expulsion of absorbed water', false, 3), ('D', 'Creep', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'SPT number is generally corrected for:', null, 'Field N is corrected for overburden pressure and for dilatancy (fine/silty sand below water, N > 15).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Both a and b', true, 1), ('B', 'Dilatancy only', false, 2), ('C', 'None of the above', false, 3), ('D', 'Overburden pressure only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A simply supported beam is subjected to a uniformly distributed load of intensity w/m throughout the length of the span. The Bending Moment diagram will be:', null, 'A UDL gives a parabolic BMD with maximum wl²/8 at mid-span.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Parabola with wl²/8 max. ordinate', true, 1), ('B', 'Rectangle with uniform ordinate of wl²/8', false, 2), ('C', 'Parabola with wl²/4 max. ordinate', false, 3), ('D', 'Triangle with wl²/8 max. ordinate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Super elevation + lateral friction should not be greater than (V in km/h, R in m)', null, 'e + f = V²/(127R) with V in km/h and R in m.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'V²/(225R)', false, 1), ('B', 'V²/(127R)', true, 2), ('C', 'V²/(14.28R)', false, 3), ('D', 'V²/(7.4R)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What type of Piles are used in the construction of coffer dams:', null, 'Cofferdams are commonly built of interlocking sheet piles.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Compaction piles', false, 1), ('B', 'Sheet piles', true, 2), ('C', 'friction piles', false, 3), ('D', 'Bearing piles', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 50 kg bag of cement will have a Volume of?', null, '50 kg ÷ about 1,440 kg/m³ ≈ 0.0347 m³ (about 34.7 litres).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.0345 m³', true, 1), ('B', '0.0255 m³', false, 2), ('C', '0.0500 m³', false, 3), ('D', '0.0455 m³', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is NOT TRUE about Critical Path Method:', null, 'CPM is deterministic; the probabilistic (three-time-estimate) model is PERT.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Probabilistic model concept is used', true, 1), ('B', 'Uses activity oriented network', false, 2), ('C', 'Used extensively in construction projects', false, 3), ('D', 'Duration of activity may be estimated with fair degree of accuracy', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main factor responsible for sedimentation of a particle is', null, 'Settling velocity (Stokes'' law) depends on the difference between the specific gravities of particle and liquid.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Specific gravity of the particle', false, 1), ('B', 'Difference of specific gravity of medium and particle', true, 2), ('C', 'Sum of specific gravity of medium and particle', false, 3), ('D', 'Specific gravity of the medium', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The tool used by the masons to check the verticality of walls/ columns is', null, 'A plumb bob checks verticality.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nicker', false, 1), ('B', 'Spirit level', false, 2), ('C', 'Plumb bob', true, 3), ('D', 'Square', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The minimum percentage of tension reinforcement in RCC beams is', null, 'IS 456: As/bd = 0.85/fy, i.e. 85/fy per cent.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '85/fy', true, 1), ('B', '4', false, 2), ('C', '40Sv/fyd', false, 3), ('D', '0.4', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When the staff is held on a B.M of RL 1000.000, the staff reading was 2.000 m. When the staff is held on station Q, the reading was 3.000. Hence what would be the height of the instrument?', null, 'HI = RL of BM + back sight = 1000.000 + 2.000 = 1002.000.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1003.00', false, 1), ('B', '999.000', false, 2), ('C', '1000.000', false, 3), ('D', '1002.00', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The factors which influence the bond strength are:', null, 'Deformed bars, higher concrete grade and smaller bar diameters all raise bond strength.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Smaller bar diameter', false, 1), ('B', 'High grade of concrete', false, 2), ('C', 'All of the above', true, 3), ('D', 'Deformed bars', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The disadvantage of steel as structural material is:', null, 'Steel loses strength at high temperature, so it needs fire protection (it also corrodes).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'high strength', false, 1), ('B', 'less construction time', false, 2), ('C', 'less corrosive when exposed to environmental condition', false, 3), ('D', 'Need of fire proof treatment', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following element improves the tensile strength of the steel and decrease ductility?', null, 'Carbon raises strength and hardness but lowers ductility.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chromium', false, 1), ('B', 'Vanadium', false, 2), ('C', 'Carbon', true, 3), ('D', 'Nickel', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The fundamental period of a building is dependent on:', null, 'T = 2π√(m/k): the natural period depends on mass and stiffness.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Weight of the building', false, 1), ('B', 'Mass and stiffness', true, 2), ('C', 'Type of structure', false, 3), ('D', 'Building configuration', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The road damage is mainly caused by', null, 'Water from poor drainage weakens the subgrade and layers - the main cause of road damage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Natural calamities', false, 1), ('B', 'Improper drainage', true, 2), ('C', 'Excessive use of it', false, 3), ('D', 'Faulty construction', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main assumption in reinforced concrete structure is', null, 'Plane sections remain plane after bending (strain varies linearly with depth).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'At any cross section plane sections before bending remains plane even after bending', true, 1), ('B', 'None of the above', false, 2), ('C', 'Concrete is poor in tensile strength', false, 3), ('D', 'Neutral axis remains constant', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The deformation of a structural component increases without increase in load and even collapse under constant load. Such failure is known as:', null, 'Creep: deformation increasing with time under constant load.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fatigue', false, 1), ('B', 'Creep', true, 2), ('C', 'Shrinkage', false, 3), ('D', 'All of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All structural components of the buildings must be designed as:', null, 'Under-reinforced sections let steel yield first, giving a ductile failure with warning.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Balanced section', false, 1), ('B', 'None of the above', false, 2), ('C', 'Under-reinforced section', true, 3), ('D', 'Over reinforced section', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If Ix and Iy are the moment of inertia of a hollow circle section along x and y axis, their values are:', null, 'A hollow circle is symmetrical about every diameter, so Ix = Iy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ix > Iy', false, 1), ('B', 'Ix < Iy', false, 2), ('C', 'None of the above', false, 3), ('D', 'Ix = Iy', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If the springs with stiffness K1 and K2 are connected in series then the resultant stiffness (K) is equal to:', null, 'Springs in series: 1/K = 1/K1 + 1/K2.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'K = 1/K1 + 1/K2', false, 2), ('C', 'K = K1 + K2', false, 3), ('D', '1/K = 1/K1 + 1/K2', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The process of determining the positions, both in plan and elevation, of the natural and man-made (artificial) features of a locality for the purpose of delineating them by means of conventional signs is called:', null, 'Topographic surveying maps natural and man-made features in plan and elevation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mine Surveying', false, 1), ('B', 'All of the above', false, 2), ('C', 'Topographic Surveying', true, 3), ('D', 'Route Surveying', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following two questions on beams (see the sketches).

a) Sketch the influence line for the reaction at A for the cantilever AB shown (fixed at A, free at B, span l). (2.5 marks)', 'a) For a cantilever fixed at A, a unit load placed at any distance x from A (0 ≤ x ≤ l) is carried entirely by the fixed support, so R_A = 1 for every position of the load. The influence line for R_A is therefore a rectangle: a horizontal line at ordinate +1 from A to B (the ILD for the fixing moment, by contrast, is a triangle from 0 at A to −l at B).', null, '[{"point": "Unit load anywhere on AB gives R_A = 1, so the ILD is a rectangle of ordinate 1 over the whole span A to B", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2013-s1', 1, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2013-beams.png')
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following two questions on beams (see the sketches).

b) Draw the shear force diagram for the udl of W/m acting on the beam shown (fixed at the left end, roller support at the right end, span l). (2.5 marks)', 'b) The beam is a propped cantilever (fixed at A, prop at B) with a UDL W per metre. Compatibility (deflection at B = 0): R_B·l³/3EI = Wl⁴/8EI, so R_B = 3Wl/8 and R_A = Wl − 3Wl/8 = 5Wl/8; fixing moment M_A = Wl²/8 (hogging).
SFD: shear at A = +5Wl/8, decreasing linearly at slope W to −3Wl/8 at B; it is zero at x = 5l/8 from A (3l/8 from B), where the maximum sagging moment 9Wl²/128 occurs. Sketch: a sloping straight line crossing the axis at 5l/8, with values +5Wl/8 and −3Wl/8 marked.', null, '[{"point": "Propped cantilever: R_B = 3Wl/8, R_A = 5Wl/8 (M_A = Wl²/8); SFD a straight line from +5Wl/8 at A to −3Wl/8 at B, zero at 5l/8 from A", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2013-s1', 2, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2013-beams.png')
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following two questions on roads.

a) In the design of highways/roads, what are the five different layers (of the pavement)? Name and sketch the layers in order. (2.5 marks)', 'a) A flexible road pavement is built in layers, from the top down: (1) surface or wearing course (bituminous concrete/ premix carpet with seal coat), (2) binder course (dense bituminous macadam), (3) base course (WBM/WMM), (4) sub-base course (granular sub-base, also a drainage layer) and (5) subgrade (compacted natural soil or embankment). Sketch: a cross-section showing the five layers stacked in this order, thicknesses decreasing in quality requirement downwards, with the camber and side drain.', null, '[{"point": "From top: surface (wearing) course, binder course, base course, sub-base course, subgrade - with a labelled sketch", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2013-s2', 1, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following two questions on roads.

b) Why are cambers provided in roads? Give three reasons. (2.5 marks)', 'b) Camber (cross slope) is provided to: (1) drain rain water off the carriageway quickly to the side drains; (2) prevent water from seeping into the pavement layers and subgrade, which would weaken them and cause potholes; (3) keep the surface dry so it is less slippery and skidding is reduced; (4) help separate the traffic lanes (crown at the centre line). Typical values 2-2.5% for bituminous surfaces, more for gravel and earth roads.', null, '[{"point": "Any three: drain rain water off the surface quickly; stop water entering the pavement and subgrade (keeps them strong); keep the surface dry and less slippery (skidding); help separate traffic lanes", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2013-s2', 2, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain why concrete material has gained the status of the most widely used construction material in Bhutan. (5 marks)', 'Concrete (plain and reinforced) is the most used material in Bhutan because:
1. Materials are available: cement is produced in Bhutan (e.g. Penden Cement at Gomtu, Dungsam Cement at Nganglam) and sand and aggregates come from local rivers and quarries, so it is cheaper and easier to obtain than imported materials.
2. Versatility: fresh concrete can be moulded into any shape and size, so the same material serves buildings, bridges, retaining walls, drains, water tanks and the dams, tunnels and powerhouses of the hydropower projects.
3. Strength and durability: high compressive strength, and with steel reinforcement it carries tension as well; it resists fire, weather and decay and needs little maintenance.
4. Earthquake safety: Bhutan lies in a high seismic zone; RCC frames designed and detailed to the codes (IS 1893, IS 13920) perform better than unreinforced stone masonry and rammed-earth walls.
5. Economy and practice: contractors, engineers and masons are familiar with it, designs follow Indian Standard codes, construction is fast for multi-storey town buildings, and it reduces the demand for timber, helping forest conservation.', null, '[{"point": "Materials available: cement made in Bhutan and sand/aggregates from local rivers and quarries", "marks": 1}, {"point": "Versatility: can be moulded to any shape; RCC frame buildings, bridges, retaining walls, dams and tunnels for hydropower", "marks": 1}, {"point": "Strength and durability: high compressive strength (with steel for tension), fire resistant, weather resistant, low maintenance", "marks": 1}, {"point": "Seismic zone: properly designed and detailed RCC frames resist earthquakes better than unreinforced stone or rammed earth", "marks": 1}, {"point": "Economy and practice: skilled labour, equipment, IS codes and designs familiar; less timber use (forest conservation); fast construction in towns", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is meant by bulking of sand? Explain it with a graphical representation and its implication on engineering practice. (5 marks)', 'Bulking of sand is the increase in the volume of a given mass of sand when it contains a little moisture. Thin films of water form around the grains; surface tension holds the grains apart, so moist sand occupies more volume than the same sand when dry.
Graph (percentage bulking on the y-axis, moisture content on the x-axis): bulking rises quickly from zero, reaches a maximum of about 20-40% at about 4-6% moisture (fine sand bulks more than coarse sand), then falls as more water is added; when the sand is fully saturated (inundated) the films join and the volume is about the same as dry sand.
Implications: (1) in volume batching, a box of bulked sand holds less actual sand, so the concrete or mortar is under-sanded - harsh, poorly workable, prone to segregation and honeycombing, and weaker; (2) the sand volume must be increased by the bulking factor found by a simple site test (IS 2386 Part III), or the sand measured inundated; (3) weigh batching avoids the problem and is recommended; (4) the free water in the moist sand must also be deducted from the mixing water to keep the water-cement ratio.', null, '[{"point": "Definition: increase in volume of moist sand compared with dry sand, because thin water films around the grains hold them apart", "marks": 1.5}, {"point": "Graph: % bulking vs moisture content - rises to a peak (about 20-40%) at about 4-6% moisture, then falls to almost zero when the sand is saturated/inundated; fine sand bulks more", "marks": 2}, {"point": "Implications: in volume batching less sand goes into the mix (under-sanded, harsh, honeycombed concrete); allow for bulking (increase sand volume, test at site) or use weigh batching; adjust mixing water", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
Hydropower Sector is the backbone of Bhutan''s economy. Currently (2013), Punatshangchhu I & II and Mangdechhu Hydropower Projects are under construction. Assume that you work for one of the Hydropower Projects. As a part of your Report to be submitted to the Project Management, answer the following questions.

Answer the following.
(i) What are PFR, DPR and CDM? (3)
(ii) What is a concrete gravity dam? (2)
(iii) What kind of technology is used for tunnelling in Bhutan? (1)
(iv) What two methods are usually used for estimating design floods? (2)
(v) What are some common modes of failure of a gravity dam? (2) (10 marks)', '(i) PFR - Pre-Feasibility Report: an early study of a project''s technical, economic and environmental viability from available data, to decide whether detailed studies are worth doing. DPR - Detailed Project Report: the full report after detailed surveys and investigations (hydrology, geology, designs, cost estimates, financial and economic analysis, environmental and social plans) on which approval, financing and construction are based. CDM - Clean Development Mechanism: the Kyoto Protocol mechanism under which a project in a developing country that reduces greenhouse-gas emissions (e.g. a run-of-river hydropower plant replacing fossil power) earns certified emission reduction credits that can be sold.
(ii) A concrete gravity dam is a solid concrete dam, roughly triangular in section, that resists the horizontal water thrust and other forces mainly by its own weight; it is designed so that the resultant stays within the middle third of the base and needs a sound rock foundation.
(iii) Tunnels (headrace and tailrace tunnels) in Bhutan''s projects are excavated mainly by the conventional drill-and-blast method, with support by the New Austrian Tunnelling Method approach (shotcrete, rock bolts, steel ribs, then concrete lining).
(iv) Design flood estimation: (1) the unit hydrograph method using the design storm; (2) flood frequency analysis of recorded peak floods (Gumbel or log-Pearson type III); for large dams the probable maximum flood from the probable maximum precipitation; empirical/rational formulae for small catchments.
(v) Modes of failure: overturning about the toe; sliding along the base or a weak foundation plane; crushing (compressive failure) of the concrete or foundation at the toe; development of tension and cracking at the heel.', null, '[{"point": "(i) PFR - Pre-Feasibility Report; DPR - Detailed Project Report; CDM - Clean Development Mechanism (Kyoto Protocol carbon credits), each briefly explained", "marks": 3}, {"point": "(ii) A dam that resists the water thrust mainly by its own weight; roughly triangular section, usually concrete or masonry on a rock foundation", "marks": 2}, {"point": "(iii) Conventional drill-and-blast excavation with NATM-type support (shotcrete, rock bolts, steel ribs)", "marks": 1}, {"point": "(iv) Any two: unit hydrograph method; flood frequency analysis (e.g. Gumbel); probable maximum precipitation/flood (PMP/PMF); empirical or rational formulae", "marks": 2}, {"point": "(v) Overturning about the toe; sliding (shear) on the base or a weak plane; crushing (compression) of concrete or foundation; tension cracking at the heel", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2013-case1', 1, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
Hydropower Sector is the backbone of Bhutan''s economy. Currently (2013), Punatshangchhu I & II and Mangdechhu Hydropower Projects are under construction. Assume that you work for one of the Hydropower Projects. As a part of your Report to be submitted to the Project Management, answer the following questions.

Answer the following.
(i) What is the major cause of cracks in mass concrete gravity dams? Name 4 measures employed to minimise such cracks. (4)
(ii) What are the most suitable foundation conditions for concrete gravity dams? What kind of geological investigations are performed for ascertaining the foundation conditions? (3) (7 marks)', '(i) The main cause is temperature: the heat of hydration of cement raises the temperature inside the large concrete mass; as it later cools and shrinks while restrained by the foundation and older concrete, tensile stresses develop and cracks form. Measures: (1) use low-heat or pozzolanic (fly ash) cement and a low cement content (lean mixes, large aggregate); (2) pre-cool the concrete - chilled mixing water, ice, cooled aggregates, placing at night or in cool seasons; (3) post-cool with water circulated through embedded cooling pipes; (4) place concrete in small blocks and thin lifts with time between lifts, and provide transverse contraction joints with water stops; (5) good curing and insulation of surfaces.
(ii) Best foundation: sound, hard, unweathered rock of high strength and low permeability, without faults, shear zones, open joints or soluble layers, able to carry the high toe stresses and resist sliding. Investigations: surface geological mapping; core drilling with core recovery and RQD logging; exploratory drifts, adits and trial pits; geophysical surveys (seismic refraction, resistivity); water pressure (Lugeon) permeability tests; in-situ shear and plate-load/deformation tests and laboratory tests on cores.', null, '[{"point": "(i) Cause: heat of hydration - temperature rise then cooling and shrinkage of the large mass (thermal stresses)", "marks": 1}, {"point": "(i) Four measures: low-heat/ pozzolanic cement and low cement content; pre-cooling of materials (chilled water, ice, cooled aggregates); post-cooling with embedded pipes; placing in small lifts and blocks with contraction joints; proper curing/insulation", "marks": 3}, {"point": "(ii) Sound, strong, unweathered, impervious rock, free from faults, shear zones and open joints", "marks": 1.5}, {"point": "(ii) Investigations: geological mapping, core drilling/ drill holes with core logging, exploratory drifts and pits, geophysical (seismic refraction) surveys, permeability (Lugeon/water pressure) tests, in-situ shear and deformation tests", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2013-case1', 2, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
Hydropower Sector is the backbone of Bhutan''s economy. Currently (2013), Punatshangchhu I & II and Mangdechhu Hydropower Projects are under construction. Assume that you work for one of the Hydropower Projects. As a part of your Report to be submitted to the Project Management, answer the following questions.

In your report, assume that you are proposing a concrete gravity dam (non-overflow section, see the figure) for construction: crest RL 289.0 with a top width of 6 m; upstream face vertical; downstream face vertical down to RL 280.0 and then sloping at 2 (horizontal) : 3 (vertical) to the toe; base at RL 205.0 with a base width of 56 m; maximum water level RL 285.0; tail water RL 211.0; axis of the drainage gallery 8 m from the heel; α is the angle of the sloping downstream face with the vertical. Neglect earthquake effects and assume γw = 9.81 kN/m³.
(i) Draw the various forces acting on the dam (per metre length), giving their values and points of action. (10 marks)', 'Heights: dam 289 − 205 = 84 m; upstream water depth h = 285 − 205 = 80 m; tail water h'' = 211 − 205 = 6 m. Per metre length, γc = 24 kN/m³ (assumed).
Weight: W1 (rectangle 6 m × 84 m) = 504 × 24 = 12,096 kN, acting 3 m from the heel (53 m from the toe). W2 (triangle, 50 m base × 75 m height) = 1,875 × 24 = 45,000 kN, acting 6 + 50/3 = 22.67 m from the heel (33.33 m from the toe).
Upstream water pressure: P1 = ½ γw h² = ½ × 9.81 × 80² = 31,392 kN, horizontal towards downstream, at h/3 = 26.67 m above the base.
Tail water: P2 = ½ × 9.81 × 6² = 176.6 kN horizontal towards upstream at 2 m above the base; weight of tail water over the sloping face (triangle 4 m × 6 m) W3 = 9.81 × 12 = 117.7 kN at 1.33 m from the toe.
Uplift (drainage gallery, IS 6512): intensity at heel = 9.81 × 80 = 784.8 kN/m²; at the gallery line = 9.81 × (6 + (80 − 6)/3) = 9.81 × 30.67 = 300.8 kN/m²; at the toe = 9.81 × 6 = 58.9 kN/m². Total U = 3,296 (uniform 58.9 × 56) + 1,936 + 1,936 (over the first 8 m) + 5,808 (triangle over the remaining 48 m) ≈ 12,975 kN, acting upwards.
The diagram shows the dam section, W1 and W2 acting down at their centroids, P1 as a triangular pressure diagram on the upstream face, P2 and W3 at the toe, and the uplift diagram under the base; wave pressure, silt, ice and earthquake forces are neglected as instructed.', null, '[{"point": "Self-weight: rectangle 6 × 84 m = 12,096 kN at 3 m from heel; triangle ½ × 50 × 75 = 45,000 kN at 22.67 m from heel (γc = 24 kN/m³ assumed)", "marks": 3}, {"point": "Upstream water: P1 = ½ × 9.81 × 80² = 31,392 kN acting 26.67 m above the base", "marks": 2}, {"point": "Tail water: P2 = ½ × 9.81 × 6² = 176.6 kN at 2 m (towards upstream); weight of tail water on the slope 117.7 kN", "marks": 2}, {"point": "Uplift (IS 6512 with drainage gallery): 784.8 kN/m² at heel, 300.8 kN/m² at the gallery (6 + 74/3 m), 58.9 kN/m² at toe; total ≈ 12,975 kN", "marks": 2}, {"point": "Neat force diagram with directions; wave, silt and earthquake forces noted as neglected", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2013-case1', 3, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2013-gravity-dam.png')
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
Hydropower Sector is the backbone of Bhutan''s economy. Currently (2013), Punatshangchhu I & II and Mangdechhu Hydropower Projects are under construction. Assume that you work for one of the Hydropower Projects. As a part of your Report to be submitted to the Project Management, answer the following questions.

In your report, assume that you are proposing a concrete gravity dam (non-overflow section, see the figure) for construction: crest RL 289.0 with a top width of 6 m; upstream face vertical; downstream face vertical down to RL 280.0 and then sloping at 2 (horizontal) : 3 (vertical) to the toe; base at RL 205.0 with a base width of 56 m; maximum water level RL 285.0; tail water RL 211.0; axis of the drainage gallery 8 m from the heel; α is the angle of the sloping downstream face with the vertical. Neglect earthquake effects and assume γw = 9.81 kN/m³.
(ii) Calculate the maximum vertical stresses at the heel and the toe of the dam respectively. (10 marks)', 'Vertical forces: ΣV = W1 + W2 + W3 − U = 12,096 + 45,000 + 117.7 − 12,975 = 44,238 kN.
Moments about the toe - resisting: W1 × 53 = 641,088; W2 × 33.33 = 1,500,000; W3 × 1.33 = 157; P2 × 2 = 353; total ≈ 2,141,598 kNm. Overturning: P1 × 26.67 = 837,120; uplift: 3,296 × 28 = 92,292, 1,936 × 52 = 100,665, 1,936 × 53.33 = 103,244, 5,808 × 32 = 185,843; total ≈ 1,319,165 kNm. (Factor of safety against overturning ≈ 1.62.)
Position of the resultant from the toe: x̄ = (2,141,598 − 1,319,165)/44,238 = 18.59 m. Eccentricity e = B/2 − x̄ = 28 − 18.59 = 9.41 m, towards the toe (B/6 = 9.33 m).
Vertical stress pv = (ΣV/B)(1 ± 6e/B) = (44,238/56)(1 ± 6 × 9.41/56) = 790.0 × (1 ± 1.008).
At the toe: pv ≈ 790.0 × 2.008 ≈ 1,586 kN/m² (about 1.59 N/mm², compression).
At the heel: pv ≈ 790.0 × (−0.008) ≈ −6 kN/m², i.e. practically zero; the resultant is just outside the middle third, so the section is at the limit of no tension (a slightly wider base or a heavier concrete would remove it).', null, '[{"point": "ΣV = 12,096 + 45,000 + 117.7 − 12,975 ≈ 44,238 kN", "marks": 2}, {"point": "Moments about toe: resisting ≈ 2,141,600 kNm; overturning ≈ 1,319,165 kNm (P1 837,120 + uplift 482,045)", "marks": 3}, {"point": "x̄ = (2,141,600 − 1,319,165)/44,238 ≈ 18.59 m from toe; e = 28 − 18.59 = 9.41 m (≈ B/6 = 9.33 m)", "marks": 2}, {"point": "pv = (ΣV/B)(1 ± 6e/B): toe ≈ 1,586 kN/m² (1.59 N/mm²); heel ≈ −6 kN/m² - practically zero (a very small tension)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2013-case1', 4, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2013-gravity-dam.png')
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
Hydropower Sector is the backbone of Bhutan''s economy. Currently (2013), Punatshangchhu I & II and Mangdechhu Hydropower Projects are under construction. Assume that you work for one of the Hydropower Projects. As a part of your Report to be submitted to the Project Management, answer the following questions.

In your report, assume that you are proposing a concrete gravity dam (non-overflow section, see the figure) for construction: crest RL 289.0 with a top width of 6 m; upstream face vertical; downstream face vertical down to RL 280.0 and then sloping at 2 (horizontal) : 3 (vertical) to the toe; base at RL 205.0 with a base width of 56 m; maximum water level RL 285.0; tail water RL 211.0; axis of the drainage gallery 8 m from the heel; α is the angle of the sloping downstream face with the vertical. Neglect earthquake effects and assume γw = 9.81 kN/m³.
(iii) Find the major principal stress at the toe of the dam (note: sec²α = 1 + tan²α). (8 marks)', 'α is the angle of the downstream face with the vertical: tan α = 2/3, so sec²α = 1 + tan²α = 1 + 4/9 = 13/9 = 1.444.
With tail water, the major principal stress at the toe is σ1 = pv sec²α − p'' tan²α, where pv = 1,586 kN/m² (vertical stress at the toe) and p'' = γw h'' = 9.81 × 6 = 58.9 kN/m² (tail-water pressure at the toe).
σ1 = 1,586 × 1.444 − 58.9 × 0.444 = 2,291 − 26 ≈ 2,265 kN/m² (about 2.27 N/mm²), which is well within the allowable compressive stress of dam concrete. (Without tail water σ1 = pv sec²α ≈ 2,291 kN/m².)', null, '[{"point": "tan α = 2/3 (downstream slope 2 H : 3 V); sec²α = 1 + 4/9 = 13/9", "marks": 2}, {"point": "σ1 = pv sec²α − p'' tan²α, with p'' = tail water pressure at toe = 58.9 kN/m²", "marks": 3}, {"point": "σ1 = 1,586 × 13/9 − 58.9 × 4/9 ≈ 2,291 − 26 ≈ 2,265 kN/m² (about 2.27 N/mm²)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2013-case1', 5, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2013-gravity-dam.png')
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
Hydropower Sector is the backbone of Bhutan''s economy. Currently (2013), Punatshangchhu I & II and Mangdechhu Hydropower Projects are under construction. Assume that you work for one of the Hydropower Projects. As a part of your Report to be submitted to the Project Management, answer the following questions.

In your report, assume that you are proposing a concrete gravity dam (non-overflow section, see the figure) for construction: crest RL 289.0 with a top width of 6 m; upstream face vertical; downstream face vertical down to RL 280.0 and then sloping at 2 (horizontal) : 3 (vertical) to the toe; base at RL 205.0 with a base width of 56 m; maximum water level RL 285.0; tail water RL 211.0; axis of the drainage gallery 8 m from the heel; α is the angle of the sloping downstream face with the vertical. Neglect earthquake effects and assume γw = 9.81 kN/m³.
(iv) Find the intensity of shear stress on a horizontal plane near the toe. (5 marks)', 'On a horizontal plane near the toe the shear stress is τ = (pv − p'') tan α, where p'' is the tail-water pressure at the toe.
τ = (1,586 − 58.9) × 2/3 = 1,527 × 0.667 ≈ 1,018 kN/m² (about 1.02 N/mm²). (With no tail water τ = pv tan α ≈ 1,057 kN/m².)', null, '[{"point": "τ = (pv − p'') tan α", "marks": 2}, {"point": "τ = (1,586 − 58.9) × 2/3 ≈ 1,018 kN/m² (about 1.02 N/mm²)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2013-case1', 6, null, null, (select id from public.specialisations where code = 'civil-engineering'), '/papers/me/tech3-civil-2013-gravity-dam.png')
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
As a part of your building design works, design a combined footing connecting columns A and B, 4 m centre to centre, carrying ultimate axial loads of 1,000 kN and 1,400 kN respectively. The boundary line of the property is 400 mm from the outer face of column A. Column A is 360 mm × 360 mm and column B is 420 mm × 420 mm. The bearing capacity of the soil obtained from a plate load test is 106 kN/m². Use M20 mix and Fe 415 grade steel. Assume an effective cover equal to 60 mm.

Answer the following.
(i) Find the minimum depth of footing and state why it is required. (3)
(ii) Determine an appropriate size of footing pad using the above data and show it in a sketch. (5)
(iii) When do we design a combined footing? (2) (10 marks)', '(i) The minimum depth of foundation is needed so that the footing rests on firm, undisturbed soil below the topsoil and the zone affected by weathering, seasonal moisture change, frost, scour and burrowing, and so that the soil above gives enough surcharge to prevent bearing (shear) failure and heave. IS 1904 asks for at least 0.5 m below natural ground. When the soil''s unit weight γ and angle of friction φ are known, Rankine''s formula gives Dmin = (q/γ)((1 − sin φ)/(1 + sin φ))²; for example with γ = 18 kN/m³ and φ = 30°, Dmin = (106/18)(1/3)² ≈ 0.65 m. The structural thickness at the edge of a footing on soil must be at least 150 mm (IS 456 cl 34.1.2); the actual thickness is fixed by bending and shear (650 mm below).
(ii) Service loads = (1,000 + 1,400)/1.5 = 1,600 kN; adding 10% for self-weight and backfill gives 1,760 kN; area required = 1,760/106 = 16.6 m².
Resultant of the column loads from the centre of A: x̄ = 1,400 × 4/2,400 = 2.333 m. Centre of A from the property line = 0.40 + 0.18 = 0.58 m, so the resultant is 0.58 + 2.333 = 2.913 m from the line. For uniform pressure the centroid of the footing must coincide with the resultant: L = 2 × 2.913 = 5.83 m (the footing starts at the property line and projects 1.25 m beyond the centre of B). Width B = 16.6/5.83 = 2.85 m, adopt 2.9 m. Footing 5.83 m × 2.9 m.
Factored net upward pressure qu = 2,400/(5.83 × 2.9) ≈ 142 kN/m², i.e. about 412 kN per metre run along the length.
Sketch: plan showing the property line, the 5.83 m × 2.9 m pad, column A (360 mm) with its centre 0.58 m from the line, column B (420 mm) 4 m from A, 1.25 m projection beyond B.
(iii) A combined footing is designed when two (or more) columns are so close that their isolated footings would overlap; when an exterior column is at or near the property line so its own footing would be eccentric; when the soil bearing capacity is low and large areas are needed; or to reduce differential settlement between heavily and lightly loaded columns.', null, '[{"point": "(i) Minimum depth of foundation: at least 0.5 m below natural ground (IS 1904) or by Rankine Dmin = (q/γ)((1 − sin φ)/(1 + sin φ))² when γ, φ are known; footing edge thickness ≥ 150 mm (IS 456 cl 34.1.2)", "marks": 1.5}, {"point": "(i) Why: reach firm soil below topsoil and the zone of weathering, seasonal moisture change, frost and erosion; give lateral stability and prevent shear failure/ heave; enough thickness for bending, shear and anchorage", "marks": 1.5}, {"point": "(ii) Service load 2,400/1.5 = 1,600 kN; + 10% self-weight = 1,760 kN; area = 1,760/106 ≈ 16.6 m²", "marks": 1.5}, {"point": "(ii) Resultant 2.333 m from A; A centre 0.58 m from the boundary; L = 2 × 2.913 ≈ 5.83 m (uniform pressure); B = 16.6/5.83 ≈ 2.85, adopt 2.9 m; sketch with dimensions", "marks": 3.5}, {"point": "(iii) Columns close together so isolated footings overlap, or an exterior column at the property line (eccentric footing avoided), or unequal loads/ weak soil", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2013-case2', 1, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
As a part of your building design works, design a combined footing connecting columns A and B, 4 m centre to centre, carrying ultimate axial loads of 1,000 kN and 1,400 kN respectively. The boundary line of the property is 400 mm from the outer face of column A. Column A is 360 mm × 360 mm and column B is 420 mm × 420 mm. The bearing capacity of the soil obtained from a plate load test is 106 kN/m². Use M20 mix and Fe 415 grade steel. Assume an effective cover equal to 60 mm.

(i) Draw the shear force diagram and (ii) the bending moment diagram for the footing in the long direction, marking all key values. (20 marks)', 'Take x from the left (property-line) end, L = 5.827 m, net upward load w = 2,400/5.827 = 411.9 kN/m; column loads PA = 1,000 kN at x = 0.58 m and PB = 1,400 kN at x = 4.58 m.
(i) Shear force (V = w·x minus column loads to the left):
x = 0: 0. Just left of A (x = 0.58): 411.9 × 0.58 = +238.9 kN. Just right of A: 238.9 − 1,000 = −761.1 kN.
Zero shear: 411.9x = 1,000 → x = 2.428 m (1.85 m right of A).
Just left of B (x = 4.58): 411.9 × 4.58 − 1,000 = +886.5 kN. Just right of B: 886.5 − 1,400 = −513.5 kN. At the right end (x = 5.827): −513.5 + 411.9 × 1.247 = 0 ✓.
SFD: straight sloping lines between these values with vertical drops of 1,000 kN at A and 1,400 kN at B.
(ii) Bending moment (M = w·x²/2 − loads × lever; positive = sagging, tension at the bottom):
At A: 411.9 × 0.58²/2 = +69.3 kNm.
Maximum hogging at zero shear, x = 2.428 m: 411.9 × 2.428²/2 − 1,000 × (2.428 − 0.58) = 1,214.0 − 1,848.0 = −633.9 kNm (tension at the top, between the columns).
At B: 411.9 × 4.58²/2 − 1,000 × 4.0 = +320.1 kNm (also = 411.9 × 1.247²/2 from the right, cantilever beyond B).
Zero at both ends. Points of contraflexure (M = 0): about x = 0.67 m and x = 4.18 m.
BMD: small sagging hump under A, a large hogging parabola between the columns peaking at −634 kNm at 2.43 m, and a sagging region under B (+320 kNm) falling to zero at the right end.', null, '[{"point": "Loading: upward pressure w = 2,400/5.827 ≈ 412 kN/m over the length; column loads 1,000 kN at 0.58 m and 1,400 kN at 4.58 m (as point loads)", "marks": 3}, {"point": "(i) SF: +239 kN just left of A, −761 kN just right of A; zero at 2.43 m from the left end; +886 kN just left of B, −514 kN just right of B; zero at the right end", "marks": 7}, {"point": "(ii) BM: +69 kNm (sagging, bottom tension) at A; maximum hogging −634 kNm at 2.43 m (top tension between columns); +320 kNm at B (bottom tension); zero at both ends", "marks": 7}, {"point": "Points of contraflexure about 0.67 m and 4.18 m from the left end; neat SFD and BMD sketches", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2013-case2', 2, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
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
As a part of your building design works, design a combined footing connecting columns A and B, 4 m centre to centre, carrying ultimate axial loads of 1,000 kN and 1,400 kN respectively. The boundary line of the property is 400 mm from the outer face of column A. Column A is 360 mm × 360 mm and column B is 420 mm × 420 mm. The bearing capacity of the soil obtained from a plate load test is 106 kN/m². Use M20 mix and Fe 415 grade steel. Assume an effective cover equal to 60 mm.

Find the reinforcement required (longitudinal and transverse), check the depth for shear, and show the detail drawings. (20 marks)', 'Design values: qu = 142 kN/m², M20 (fck = 20), Fe 415 (fy = 415), effective cover 60 mm.
Depth: for the maximum hogging moment Mu = 634 kNm with b = 2,900 mm, d = √(Mu/(0.138 fck b)) = √(634 × 10⁶/(0.138 × 20 × 2,900)) ≈ 281 mm. Shear governs, so adopt D = 650 mm, d = 590 mm.
Punching shear at column B (critical perimeter at d/2): side = 420 + 590 = 1,010 mm, perimeter 4,040 mm; Vu = 1,400 − 142 × 1.01² = 1,255 kN; τv = 1,255 × 10³/(4,040 × 590) = 0.53 N/mm² < ks × 0.25√fck = 1.12 N/mm² - safe. Column A (side 950 mm, full perimeter since 400 mm > d/2): Vu = 1,000 − 142 × 0.95² = 872 kN; τv = 0.39 N/mm² - safe.
Longitudinal top steel (hogging 634 kNm): 634 × 10⁶ = 0.87 × 415 × Ast × 590 × (1 − 415 Ast/(2,900 × 590 × 20)) → Ast ≈ 3,090 mm². Provide 12 bars of 20 mm (3,770 mm²) at the top over the length between the columns (extended past the points of contraflexure by the development length 47φ ≈ 940 mm), pt = 100 × 3,770/(2,900 × 590) = 0.22%.
One-way shear: critical section at d from the face of B on the span side, x = 4.58 − 0.21 − 0.59 = 3.78 m: Vu = 411.9 × 3.78 − 1,000 = 557 kN; τv = 557 × 10³/(2,900 × 590) = 0.33 N/mm². τc for pt = 0.22% (M20, IS 456 Table 19) ≈ 0.34 N/mm² > τv - safe without shear reinforcement (near A the shear is smaller).
Longitudinal bottom steel: sagging moment under B = 320 kNm → Ast ≈ 1,530 mm²; minimum 0.12% × 2,900 × 650 = 2,262 mm² governs. Provide 12 bars of 16 mm (2,413 mm²) along the full length at the bottom.
Transverse steel: cantilever from the column face = (2.9 − 0.36)/2 = 1.27 m at A (1.24 m at B); Mu = 142 × 1.27²/2 ≈ 115 kNm per metre; with d ≈ 575 mm, Ast ≈ 570 mm²/m; minimum 0.12% × 1,000 × 650 = 780 mm²/m governs. Provide 16 mm bars at 250 mm c/c (804 mm²/m) across the width in the bottom layer over the whole length, with bars at closer spacing in the bands under the columns.
Detail drawings: plan of the 5.83 m × 2.9 m footing with the property line; longitudinal section showing 12-20 mm top bars between the columns, 12-16 mm bottom bars full length, 16 mm @ 250 transverse bars, 650 mm depth, 50 mm clear cover, PCC levelling course, column starter bars with L-bends tied to the bottom mat; cross-section through each column.', null, '[{"point": "Depth: d for Mu = 634 kNm, b = 2,900: √(634 × 10⁶/(0.138 × 20 × 2,900)) ≈ 281 mm; shear governs - adopt D = 650 mm, d = 590 mm", "marks": 3}, {"point": "Punching shear at B: Vu = 1,400 − 142 × 1.01² ≈ 1,255 kN, τv ≈ 0.53 < 0.25√fck = 1.12 N/mm² - OK (A: τv ≈ 0.39 OK)", "marks": 3}, {"point": "Top steel (hogging 634 kNm): Ast ≈ 3,090 mm²; provide 12 bars of 20 mm (3,770 mm², pt ≈ 0.22%) at the top", "marks": 4}, {"point": "One-way shear at d from face of B: Vu ≈ 557 kN, τv ≈ 0.33 N/mm² < τc ≈ 0.34 (pt 0.22%) - OK", "marks": 3}, {"point": "Bottom longitudinal (320 kNm): Ast ≈ 1,530 < min 0.12% bD = 2,262 mm²; provide 12 bars of 16 mm (2,413 mm²)", "marks": 2}, {"point": "Transverse: cantilever 1.27 m, Mu ≈ 115 kNm/m; Ast ≈ 570 mm²/m < min 780; provide 16 mm @ 250 c/c (804 mm²/m) at the bottom, concentrated under the columns", "marks": 3}, {"point": "Detail drawing: plan and long/cross sections, top and bottom mats, 50 mm clear cover, column starter bars, development length about 47φ", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Civil Engineering", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2013-case2', 3, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As per IS 456:2000, the maximum free water-cement ratio for reinforced concrete in ''moderate'' exposure is', null, 'IS 456 Table 5: RCC in moderate exposure - maximum w/c 0.50 with minimum grade M25.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.50', true, 1), ('B', '0.40', false, 2), ('C', '0.45', false, 3), ('D', '0.55', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The maximum deflection of a simply supported beam of span L carrying a central point load W is', null, 'Central point load on a simply supported beam: δmax = WL³/48EI at mid-span.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5WL³/384EI', false, 1), ('B', 'WL³/3EI', false, 2), ('C', 'WL³/48EI', true, 3), ('D', 'WL³/8EI', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In highway design, the gradient that the designer tries not to exceed over most of the length of a road is called the', null, 'The ruling (design) gradient is the normal maximum; limiting and exceptional gradients are steeper and used only over short lengths.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'minimum gradient', false, 1), ('B', 'exceptional gradient', false, 2), ('C', 'limiting gradient', false, 3), ('D', 'ruling gradient', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As per IS 875 (Part 2), the minimum imposed (live) load for floors of residential dwellings is', null, 'IS 875 Part 2: residential floors (dwelling units) 2.0 kN/m².', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3.0 kN/m²', false, 1), ('B', '4.0 kN/m²', false, 2), ('C', '1.5 kN/m²', false, 3), ('D', '2.0 kN/m²', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In ductile detailing of RC frames to IS 13920, the hooks of stirrups and column ties are bent through', null, 'IS 13920 requires 135° hooks (with an extension of 6 bar diameters, at least 65 mm) so ties do not open in an earthquake.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '90°', false, 1), ('B', '135°', true, 2), ('C', '120°', false, 3), ('D', '180°', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
commit;

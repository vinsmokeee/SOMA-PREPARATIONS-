-- ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'medical-laboratory-technology', 'Medical Laboratory Technology' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'medical-laboratory-technology') is null then raise exception 'unknown specialisation medical-laboratory-technology'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When a chemical splashes in the eye, rinse for', null, 'Chemical splashes to the eye are rinsed at an eyewash for at least 15 minutes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5 minutes', false, 1), ('B', '10 seconds', false, 2), ('C', '30 seconds', false, 3), ('D', '15 minutes', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following type(s) of Personal Protective Equipment (PPE) is the least important while performing test in virology laboratory?', null, 'In a virology laboratory, eye/ face and respiratory protection, gloves and gowns are essential; boots are the least important.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Safety goggles and N95 Mask', false, 1), ('B', 'Boots', true, 2), ('C', 'Gloves and gowns', false, 3), ('D', 'Face Shields', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the name of the procedure performed under sterile conditions to eliminate contamination in hope to obtain a pure culture of one type of microorganism?', null, 'Aseptic technique prevents contamination so that a pure culture is obtained.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Aseptic technique', true, 1), ('B', 'Sterilization technique', false, 2), ('C', 'Pathogen technique', false, 3), ('D', 'Disinfectant technique', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Vitamin K antagonist is', null, 'Warfarin blocks vitamin K epoxide reductase: a vitamin K antagonist.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Antithrombin III', false, 1), ('B', 'Heparin', false, 2), ('C', 'Protein C', false, 3), ('D', 'Warfarin', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One of the factors of the intrinsic pathway in the coagulation cascade is', null, 'Factor XI belongs to the intrinsic pathway; VII is extrinsic, I and XIII are in the common pathway.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Factor XIII', false, 1), ('B', 'Factor VII', false, 2), ('C', 'Factor XI', true, 3), ('D', 'Factor I', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Para hemophilia is the deficiency of', null, 'Parahaemophilia (Owren''s disease) is factor V deficiency.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Factor V', true, 1), ('B', 'Factor VIII', false, 2), ('C', 'Factor IX', false, 3), ('D', 'Factor VII', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Eosinophilia is commonly seen in', null, 'Eosinophilia occurs in allergic states: food and drug sensitivity and atopic dermatitis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Food sensitivity', false, 1), ('B', 'All of the above', true, 2), ('C', 'Atopic dermatitis', false, 3), ('D', 'Drug sensitivity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Multiple myeloma is a neoplastic proliferation of', null, 'Multiple myeloma is a malignant proliferation of plasma cells.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Monocytes', false, 1), ('B', 'Granulocytes', false, 2), ('C', 'Plasma cells', true, 3), ('D', 'Lymphocytes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Test for intrinsic pathway:', null, 'The (activated) partial thromboplastin time tests the intrinsic and common pathways.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Prothrombin time', false, 1), ('B', 'Partial thromboplastin time', true, 2), ('C', 'Bleeding time', false, 3), ('D', 'Thrombin time', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All the following are fat soluble vitamins EXCEPT', null, 'Vitamins A, D, E and K are fat-soluble; vitamin C is water-soluble.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin A', false, 1), ('B', 'Vitamin C', true, 2), ('C', 'Vitamin D', false, 3), ('D', 'Vitamin E', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The molality of a solution is defined as', null, 'Molality = moles of solute per kilogram of solvent (molarity is per litre of solution).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the number of moles of solute per kilogram of solvent.', true, 1), ('B', 'number of grams of substance per liter of solution.', false, 2), ('C', 'the number of moles of a substance per liter of solution.', false, 3), ('D', 'number of grams of solute per kilogram of solvent.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ability of the test to identify individual correctly as not affected is', null, 'Specificity = ability to identify correctly those without the condition (true negatives).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Positive predictive value', false, 1), ('B', 'Sensitivity of the test', false, 2), ('C', 'Negative predictive value', false, 3), ('D', 'Specificity of the test', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A measure of the deviation of the mean from the target value or reference value is', null, 'Bias is the difference between the measured mean and the target (true) value.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bias', true, 1), ('B', 'Variance', false, 2), ('C', 'Coefficient of variation(CV)', false, 3), ('D', 'Standard deviation(SD)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are Performance characteristics of equipment EXCEPT', null, 'Accuracy, precision, carry-over and detection limit are analyser performance characteristics; the QC range is set by the laboratory for control material.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Carry over and Detection limit', false, 1), ('B', 'Precision', false, 2), ('C', 'Accuracy and precision', false, 3), ('D', 'QC Reference Range', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are immunological reactions of Blood transfusion EXCEPT', null, 'Circulatory overload (TACO) is a non-immunological reaction; allergic, anaphylactic and leucoagglutinin reactions are immune.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Circulatory overload', true, 1), ('B', 'Leucoagglutinin (febrile non-haemolytic)', false, 2), ('C', 'Anaphylactic', false, 3), ('D', 'Allergic', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe in detail the role of the kidneys in acid-base regulation. (5 marks)', 'The kidneys regulate acid-base balance by controlling plasma bicarbonate and excreting the non-volatile (fixed) acids produced by metabolism (about 50-100 mmol H⁺ a day). They act slowly (hours to days) but can correct pH almost completely.
1. Reabsorption of filtered bicarbonate: about 4000 mmol of HCO₃⁻ is filtered daily; 80-90% is reabsorbed in the proximal tubule and the rest in the loop of Henle and distal nephron. In tubular cells CO₂ + H₂O → H₂CO₃ → H⁺ + HCO₃⁻ (carbonic anhydrase). H⁺ is secreted into the lumen (Na⁺/H⁺ exchanger), combines with filtered HCO₃⁻ to form H₂CO₃, which (brush-border carbonic anhydrase) becomes CO₂ + H₂O; CO₂ diffuses back into the cell. The HCO₃⁻ formed in the cell returns to the blood with Na⁺. Net effect: filtered bicarbonate is reclaimed.
2. Secretion of H⁺ and generation of new bicarbonate: in the distal tubule and collecting duct, intercalated cells secrete H⁺ by H⁺-ATPase and H⁺/K⁺-ATPase; for each H⁺ excreted with a urinary buffer, a new HCO₃⁻ is added to the blood.
3. Titratable acid: secreted H⁺ is buffered by filtered phosphate (HPO₄²⁻ + H⁺ → H₂PO₄⁻) and other buffers (creatinine, urate) and excreted (about 10-30 mmol/day).
4. Ammonia/ ammonium excretion: proximal tubule cells metabolise glutamine to NH₄⁺ and HCO₃⁻; NH₃ diffuses into the lumen and traps H⁺ as NH₄⁺, which cannot diffuse back and is excreted. This is the main adaptive mechanism: in chronic acidosis ammonium excretion can increase several-fold.
5. Response to disturbances: in acidosis (metabolic or respiratory) the kidneys increase H⁺ secretion, bicarbonate reabsorption and ammonium excretion, giving acid urine (pH down to about 4.5); in alkalosis they reduce H⁺ secretion and excrete bicarbonate (alkaline urine, up to pH 8). Factors that affect this: arterial pCO₂, potassium (hypokalaemia increases H⁺ secretion), aldosterone and volume status. Kidney failure therefore causes metabolic acidosis.', null, '[{"point": "Reabsorption of filtered bicarbonate (about 80-90% in the proximal tubule) via H⁺ secretion and carbonic anhydrase", "marks": 1.5}, {"point": "Secretion of H⁺ (Na⁺/H⁺ exchanger, H⁺-ATPase in intercalated cells) and generation of new bicarbonate", "marks": 1}, {"point": "Excretion of H⁺ as titratable acid (phosphate buffer HPO₄²⁻ → H₂PO₄⁻) and as ammonium (glutamine → NH₃ + H⁺ → NH₄⁺)", "marks": 1.5}, {"point": "Slow but powerful compensation: more H⁺ excretion/ HCO₃⁻ retention in acidosis, HCO₃⁻ excretion in alkalosis; factors - pCO₂, K⁺, aldosterone; urine pH 4.5-8", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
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
  values ('ME', 'short_answer', 'Name the laboratory tests available in Bhutan for SARS-CoV-2 and describe the principle of the tests. (5 marks)', 'Tests used for SARS-CoV-2 (Bhutan used them at the Royal Centre for Disease Control and hospital laboratories; the exact list should be checked with current national guidelines):
1. Real-time reverse transcription PCR (RT-PCR) - the gold standard. Principle: viral RNA is extracted from a nasopharyngeal/ oropharyngeal swab in viral transport medium; reverse transcriptase converts RNA to cDNA; specific primers and fluorescent-labelled probes amplify target genes (e.g. E, N, RdRp or ORF1ab) in repeated cycles of denaturation, annealing and extension. The fluorescence is read each cycle; the cycle threshold (Ct) is the cycle at which it crosses the threshold - a positive result if within the cut-off (e.g. Ct < 35-40), with internal, positive and negative controls.
2. Cartridge-based nucleic acid amplification tests (e.g. GeneXpert Xpert Xpress SARS-CoV-2, Truenat): the same RT-PCR principle, but extraction, amplification and detection happen automatically in a closed cartridge - rapid (under 1 hour), suitable for district hospitals.
3. Rapid antigen test (Ag-RDT): lateral flow immunochromatography. The extracted swab sample flows along a nitrocellulose strip; viral nucleocapsid antigen binds antibodies labelled with colloidal gold, and the complex is captured by fixed antibodies at the test (T) line, giving a visible line; excess labelled antibody is captured at the control (C) line. Result in 15-30 minutes; best in the first 5-7 days of symptoms; less sensitive than RT-PCR.
4. Antibody (serology) tests: rapid lateral flow, ELISA or chemiluminescence assays detect IgM/ IgG against spike or nucleocapsid proteins in serum or blood - antigen coated on the solid phase captures patient antibody, detected by labelled anti-human immunoglobulin. They show past infection or vaccine response and are not used to diagnose acute infection.', null, '[{"point": "Tests named: real-time RT-PCR (gold standard), rapid antigen test, cartridge-based NAAT (e.g. GeneXpert), antibody (serology) tests - rapid/ ELISA", "marks": 1}, {"point": "RT-PCR: RNA extraction, reverse transcription to cDNA, amplification of target genes (E, N, RdRp/ ORF1ab) with primers and fluorescent probes; Ct value; positive when Ct below cut-off", "marks": 1.5}, {"point": "Rapid antigen test: lateral flow immunochromatography; nucleocapsid antigen binds gold-labelled antibody, captured at the test line; control line validates", "marks": 1.5}, {"point": "Antibody tests: detect IgM/ IgG against spike/ nucleocapsid (lateral flow or ELISA/ CLIA) - past infection or immune response, not acute diagnosis; cartridge NAAT - automated extraction and real-time PCR in a closed cartridge", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 35-year-old man visited the flu clinic at one of the district hospitals with a history of fever and dry cough for three days. All the vital signs were normal. He had visited Siliguri about 7 days ago. The doctor at the flu clinic found that he met the case definition for Covid-19 and sent a requisition for the Rapid Antigen and RT-PCR tests. However, the hospital does not have a testing facility for Covid-19. The doctor asks the technicians to take samples from the patient and send them to the nearby referral hospital.
Answer the following questions.

1. Describe the types of specimen to be used and the prerequisites for a patient before taking the sample. (15 marks)', 'Types of specimen: for Covid-19 diagnosis upper respiratory specimens are collected: (1) nasopharyngeal (NP) swab - the preferred specimen for RT-PCR and for many rapid antigen tests; (2) oropharyngeal (throat) swab - often combined with the NP swab in the same tube of viral transport medium (VTM) to increase yield; (3) nasal (anterior or mid-turbinate) swab - acceptable for some rapid antigen tests; (4) nasopharyngeal wash/ aspirate. For hospitalised or severe patients lower respiratory specimens give a higher yield: sputum (if produced), endotracheal aspirate or bronchoalveolar lavage. Serum (acute and convalescent) is collected only for antibody studies, not for diagnosis. In this case: an NP swab for the rapid antigen test (in the kit''s extraction buffer, tested within the kit''s time limit, ideally at the point of collection or immediately on arrival) and NP + OP swabs in VTM for RT-PCR.
Prerequisites: (1) the patient meets the suspected case definition and there is a signed requisition with a completed case investigation/ specimen referral form (name, age, CID, contact number, symptoms, date of onset, travel history to Siliguri, contacts); (2) explain the procedure and obtain verbal consent; (3) identify the patient with two identifiers and pre-label tubes; (4) collect as early as possible in the illness (here day 3 of symptoms - good yield); (5) the patient should not eat, drink, smoke, brush teeth or use mouthwash for about 30 minutes before a throat swab, and should blow the nose before the NP swab; (6) the patient waits in the flu clinic/ isolation area, wearing a mask; (7) sampling is done in a well-ventilated separate area by trained staff in full PPE (N95 respirator, face shield/ goggles, gown, gloves); (8) materials ready - sterile synthetic (nylon flocked or Dacron) swabs with plastic shafts, VTM tubes, biohazard bags, triple packaging, ice packs; (9) the referral laboratory is informed and transport arranged so the sample arrives within 72 hours at 2-8 °C.', null, '[{"point": "Upper respiratory specimens: nasopharyngeal swab (preferred), oropharyngeal/ throat swab, combined NP + OP swab in one VTM tube, nasal (mid-turbinate) swab or NP for rapid antigen; nasopharyngeal wash/ aspirate", "marks": 5}, {"point": "Lower respiratory specimens for severe/ ventilated patients: sputum, endotracheal aspirate, bronchoalveolar lavage; serum (paired) only for serology", "marks": 3}, {"point": "Prerequisites: meets case definition, clinician''s requisition and case investigation form (onset, travel history - Siliguri), explain and consent, correct ID and labelling, collect early (first days), patient not to eat/ drink/ brush teeth or use mouthwash about 30 min before throat swab, blow nose, isolation/ flu-clinic sampling area, staff in full PPE, VTM and sterile synthetic flocked swabs ready, cold chain arranged, referral lab informed", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2020-case1', 1, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 35-year-old man visited the flu clinic at one of the district hospitals with a history of fever and dry cough for three days. All the vital signs were normal. He had visited Siliguri about 7 days ago. The doctor at the flu clinic found that he met the case definition for Covid-19 and sent a requisition for the Rapid Antigen and RT-PCR tests. However, the hospital does not have a testing facility for Covid-19. The doctor asks the technicians to take samples from the patient and send them to the nearby referral hospital.
Answer the following questions.

2. Explain the steps of the procedures for collection of a nasopharyngeal swab and a throat swab. (20 marks)', 'Preparation: perform hand hygiene and put on PPE in the correct order (gown, N95 respirator, goggles/ face shield, gloves). Confirm the patient''s identity against the request form; label the VTM tube (name, ID, specimen type, date and time). Explain the procedure (it is uncomfortable but brief). Seat the patient with the head against a support (wall or headrest), tilted back about 70°. Stand to the side of the patient, not directly in front, to avoid exposure to coughs and sneezes.
Nasopharyngeal swab: (1) ask the patient to blow the nose (remove excess secretions); (2) take a sterile, flexible, thin-shafted flocked swab; (3) insert it gently through one nostril straight back, parallel to the palate (floor of the nose) - not upwards - until resistance is felt at the posterior nasopharynx, a depth about equal to the distance from the nostril to the earlobe; (4) rotate the swab gently several times and leave it in place for 5-10 seconds to absorb secretions; (5) withdraw it slowly while rotating; (6) if the first nostril is blocked, use the other (some protocols swab both nostrils with the same swab); (7) place the swab immediately in the VTM tube, break the shaft at the breakpoint and close the cap tightly.
Throat (oropharyngeal) swab: (1) ask the patient to open the mouth wide and say "ah"; (2) depress the tongue with a tongue depressor; (3) with a sterile swab, rub firmly the posterior pharyngeal wall and both tonsillar areas/ pillars, avoiding the tongue, teeth, gums and cheeks; (4) withdraw without touching the mouth; (5) place it in the same VTM tube as the NP swab (combined NP/OP) or a separate labelled tube, break the shaft and cap tightly.
After collection: seal the cap with parafilm, wipe the tube with disinfectant (e.g. 70% alcohol or 0.5% hypochlorite), place it upright in a sealed biohazard bag with absorbent material, complete the specimen referral form; the swab for the rapid antigen test is processed according to the kit instructions within the stated time; remove PPE safely and perform hand hygiene; dispose of waste as infectious; keep the VTM specimen at 2-8 °C until it is packed and sent.', null, '[{"point": "Preparation: hand hygiene, don PPE (N95, eye protection, gown, gloves), check ID, label VTM, explain; patient seated, head tilted back ~70°", "marks": 5}, {"point": "Nasopharyngeal swab: remove mucus (blow nose), insert flexible flocked swab through the nostril parallel to the palate (not upwards) until resistance - about the distance nostril to ear (~ halfway), rotate gently several times and leave 5-10 seconds to absorb, withdraw rotating; may repeat other nostril with same swab", "marks": 6}, {"point": "Throat (oropharyngeal) swab: tongue depressed, swab the posterior pharyngeal wall and both tonsillar pillars, avoid tongue, teeth, gums and cheeks", "marks": 4}, {"point": "After: place swab(s) in VTM, break shaft at the breakpoint, close cap tightly, seal with parafilm, disinfect tube, complete form, doff PPE safely, dispose waste as infectious, store at 2-8 °C", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2020-case1', 2, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 35-year-old man visited the flu clinic at one of the district hospitals with a history of fever and dry cough for three days. All the vital signs were normal. He had visited Siliguri about 7 days ago. The doctor at the flu clinic found that he met the case definition for Covid-19 and sent a requisition for the Rapid Antigen and RT-PCR tests. However, the hospital does not have a testing facility for Covid-19. The doctor asks the technicians to take samples from the patient and send them to the nearby referral hospital.
Answer the following questions.

3. Describe the procedure for packing the specimen meant for the Covid-19 test. (15 marks)', 'Covid-19 clinical specimens are transported as "Biological Substance, Category B" (UN 3373) using the WHO/ IATA triple packaging system:
1. Primary container: the VTM tube with the swab, tightly capped, the cap sealed with parafilm, the outside disinfected and labelled with the patient''s identifiers. It is wrapped in enough absorbent material (cotton or absorbent pads) to absorb the whole contents if it leaks.
2. Secondary container: a leak-proof, watertight container or sealed zip-lock biohazard bag (or plastic canister) holding the primary tube(s) upright; several tubes are separated so they do not touch.
3. Outer packaging: a rigid, strong cool box with cushioning. Frozen ice packs are placed around the secondary container to keep the specimen at 2-8 °C (specimens reaching the laboratory within 72 hours); if a longer delay is expected the specimen is frozen at -70 °C and shipped on dry ice (with the UN 1845 dry-ice label and a box that allows gas to escape).
4. Documents: the specimen referral/ case investigation form and requisition are put in a separate sealed plastic bag placed between the secondary container and the outer packaging (never inside with the specimen).
5. Labelling of the outer box: UN 3373 diamond mark with "Biological Substance, Category B"; names, addresses and telephone numbers of the sender and the receiving laboratory and of the responsible person; orientation ("this way up") arrows.
6. Transport: send by a dedicated vehicle or trained courier as soon as possible; inform the referral hospital laboratory in advance (number of samples, expected arrival); keep a dispatch log and chain-of-custody record; the carrier has a spill kit. The receiving laboratory checks temperature and integrity and opens the package in a biosafety cabinet.', null, '[{"point": "Triple packaging (WHO/ IATA): leak-proof primary tube (cap sealed with parafilm) wrapped in enough absorbent material; leak-proof secondary container/ sealed bag; rigid outer box with cushioning", "marks": 6}, {"point": "Labels: UN 3373 ''Biological Substance, Category B''; sender and receiver names, addresses and phone numbers; orientation arrows; responsible person", "marks": 3}, {"point": "Forms in a separate sealed plastic bag between secondary and outer packaging; cold chain with frozen ice packs (2-8 °C) - if delay > 72 h, freeze at -70 °C and ship on dry ice (UN 1845 label)", "marks": 4}, {"point": "Transport by trained person/ dedicated vehicle, inform receiving laboratory, keep transport log; disinfect outer surfaces; spill kit; check tube upright and tightly closed", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2020-case1', 3, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
In the JDWNRH, the laboratory in-charge runs internal quality control (IQC) with a level I control material. Daily IQC results are plotted on a Levey-Jennings (LJ) chart and Westgard''s multi-QC rules are used for detection of errors. The chart below shows level I control results for haemoglobin (Hb, g/dl) for days 1-28 (mean 11.7, ±1SD 12.4 and 11.0, ±2SD 13.0 and 10.4, ±3SD 13.7 and 9.7 g/dl).

In the control chart shown, answer the following.
(i) What control rule violations are seen in the graph? Name each rule and the days on which it is violated, and state whether it shows random or systematic error. (20 marks)
(ii) For each rule violation, state the possible causes. (15 marks)
(iii) For each rule violation, suggest corrective actions to be taken. (15 marks) (50 marks)', '(i) Rule violations (mean 11.7 g/dl, SD about 0.7 g/dl):
- Day 3: one result (about 13.9-14.0 g/dl) above +3SD (13.7) - 1-3s violation, a random (possibly gross) error. Days 1-10 otherwise scatter on both sides of the mean within ±2SD.
- From day 11 to day 28 every result lies below the mean: ten consecutive results on one side of the mean (days 11-20) - 10x violation at day 20, showing a systematic shift (bias) that continues to day 28.
- Days 21, 22, 23 and 24 are all beyond -1SD (11.0), and the run continues to day 28 - 4-1s violation (systematic error).
- Days 25 and 26 (about 10.2 and 10.0) are both below -2SD (10.4) - 2-2s violation (systematic error); day 27 (about 9.8) is also below -2SD.
- Day 28 (about 9.6) is below -3SD (9.7) - 1-3s violation.
- Days 20 to 28 fall steadily (about nine points in a row) - a downward trend (drift), a systematic error that is getting worse.
(ii) Possible causes:
- Random error (day 3, 1-3s): pipetting or sampling error, air bubbles, a clot or fibrin in the sample probe, control not mixed properly or reconstituted wrongly, wrong control vial, mislabelling or transcription error, electrical/ power fluctuation, analyser malfunction for one run.
- Systematic shift (10x, 4-1s from day 11): change of reagent lot or control lot without verification, recalibration with a wrong or deteriorated calibrator, change in operator or technique, change in instrument settings, gradual change in reagent (e.g. Drabkin''s/ lysing reagent) or diluent.
- Systematic trend (days 20-28, 2-2s and 1-3s): gradual deterioration of reagent or control material (improper storage temperature, evaporation, past stability after opening, expiry), ageing photometer lamp, dirty or blocked flow cell, aperture or tubing, incubator/ room temperature drift, overdue maintenance, calibration drift.
(iii) Corrective actions:
- For each rejection rule (1-3s, 2-2s, 4-1s, 10x): stop the run and hold patient results - do not report results from a run that violates a rejection rule.
- Day 3 (random error): repeat the control with a freshly mixed vial; check pipettes, the sample probe (clots, bubbles) and labelling; if the repeat is within limits, accept and run patients; record the event.
- Days 11-28 (systematic error): investigate before the error grows - check reagent and control lot numbers, expiry dates and storage; prepare fresh reagents and a new control vial; recalibrate the analyser with a fresh calibrator; carry out maintenance (clean the flow cell/ aperture, check tubing, replace the lamp, check temperature); verify with controls (both levels) that results return to the target range.
- Re-test patient samples analysed since the problem began (from day 11, and especially days 24-28) and issue corrected reports if results change; inform clinicians when results changed significantly.
- Document every violation, the cause found and the action taken in the QC log; review LJ charts daily so that shifts and trends are acted on early (4-1s and 10x are warning signs before 2-2s and 1-3s); retrain staff if needed; confirm performance through EQA and, if the control mean has truly changed (new lot), establish a new mean and SD from at least 20 results.', null, '[{"point": "(i) Day 3: 1-3s (above +3SD) - random error; days 1-10 otherwise within limits but scattered (1-2s warning not reached except day 3)", "marks": 5}, {"point": "(i) Days 11-28: every result below the mean - 10x rule violated from day 20 (10 consecutive on one side) - systematic shift", "marks": 5}, {"point": "(i) Days 21-24 (and on to 28) beyond -1SD - 4-1s; days 25-26 below -2SD - 2-2s; day 28 below -3SD - 1-3s; days 20-28 steadily falling - trend/ drift (systematic)", "marks": 10}, {"point": "(ii) Causes of random error (day 3): pipetting/ sampling error, air bubble or clot in probe, wrong or wrongly reconstituted/ mixed control, mislabelling, transcription error, electrical fluctuation", "marks": 5}, {"point": "(ii) Causes of systematic shift/ trend (days 11-28): change of reagent or control lot, calibration drift or wrong calibrator, deteriorating reagent (e.g. Drabkin''s/ lyse) or control material (improper storage, expired), ageing lamp, dirty flow cell/ aperture, temperature change, analyser maintenance not done, change in technique or personnel", "marks": 10}, {"point": "(iii) Actions: reject the run on rejection rules (1-3s, 2-2s, 4-1s, 10x), do not report patient results; repeat with fresh control; check and correct cause - recalibrate, new reagent/ control lot, maintenance (clean, change lamp), check storage temperature; verify with controls within limits; re-test patient samples since the error began; document corrective action; review trend daily; EQA/ comparison", "marks": 15}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 50,
    5400, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2020-case2', 1, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), '/papers/me/tech3-mlt-2020-hb-lj-chart.png')
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 30.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 12.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 7.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the hierarchy of controls for laboratory hazards, which order runs from the most to the least effective?', null, 'Removing or substituting the hazard is most effective, then engineering controls (e.g. biosafety cabinets), then administrative controls (SOPs, training); PPE is the last line of defence.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Elimination/ substitution, engineering controls, administrative controls, PPE', true, 1), ('B', 'Engineering controls, PPE, elimination, administrative controls', false, 2), ('C', 'Administrative controls, PPE, elimination, engineering controls', false, 3), ('D', 'PPE, administrative controls, engineering controls, elimination', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mouth pipetting of specimens, reagents or cultures in the laboratory is', null, 'Mouth pipetting is prohibited in all laboratories; pipette fillers, bulbs or micropipettes are used.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'allowed for non-infectious reagents', false, 1), ('B', 'strictly prohibited; mechanical pipetting aids must be used', true, 2), ('C', 'allowed for water only after training', false, 3), ('D', 'allowed if a cotton plug is used', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When a new bottle of reagent is opened, the laboratory technician should label it with', null, 'Good laboratory practice: record the date opened, initials and in-use expiry so expired reagents are not used.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'nothing, as the manufacturer''s label is enough', false, 1), ('B', 'the purchase price', false, 2), ('C', 'the date opened and initials (and the new expiry date if it changes on opening)', true, 3), ('D', 'the patient''s name', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The disinfectant most commonly used to decontaminate a blood spill in the laboratory is', null, 'Freshly prepared sodium hypochlorite (e.g. 0.5-1% available chlorine for blood spills) inactivates blood-borne viruses.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Normal saline', false, 1), ('B', 'Glycerol', false, 2), ('C', 'Sodium hypochlorite (bleach) solution', true, 3), ('D', 'Distilled water', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A low serum ionised calcium (hypocalcaemia) typically causes', null, 'Low ionised calcium increases neuromuscular excitability: tetany, carpopedal spasm, paraesthesia. Stones, polyuria and constipation go with hypercalcaemia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Kidney stones', false, 1), ('B', 'Tetany (neuromuscular irritability)', true, 2), ('C', 'Polyuria', false, 3), ('D', 'Constipation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ion needed at several steps of the coagulation cascade (coagulation factor IV) is', null, 'Factor IV is calcium; citrate, oxalate and EDTA prevent clotting by binding it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Potassium (K⁺)', false, 1), ('B', 'Sodium (Na⁺)', false, 2), ('C', 'Calcium (Ca²⁺)', true, 3), ('D', 'Iron (Fe²⁺)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In an external quality assessment (proficiency testing) scheme, the laboratory', null, 'EQA/ PT: unknown samples from an external provider are tested routinely and results are compared with peers or target values. Daily controls are internal QC.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'repeats selected patient samples the next day', false, 1), ('B', 'calibrates the analyser with its own standards', false, 2), ('C', 'runs its own control material every day', false, 3), ('D', 'tests samples sent by an outside provider like patient samples, and its results are compared with the target or with other laboratories', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Random error in a laboratory measurement mainly affects the', null, 'Random errors scatter results around the mean (imprecision); systematic errors shift the mean (bias).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'calibration curve slope', false, 1), ('B', 'bias only', false, 2), ('C', 'precision (reproducibility) of results', true, 3), ('D', 'specificity of the test', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The biological safety cabinet that is totally enclosed and gas-tight, with work done through attached rubber gloves, used for Risk Group 4 agents, is', null, 'The Class III cabinet (glove box) gives maximum protection and is used for Risk Group 4 agents.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Class II A2', false, 1), ('B', 'Class II B2', false, 2), ('C', 'Class III', true, 3), ('D', 'Class I', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A malignant tumour arising from epithelial tissue is called a', null, 'Malignant epithelial tumours are carcinomas; sarcomas arise from connective tissue; an adenoma is benign.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sarcoma', false, 1), ('B', 'Adenoma', false, 2), ('C', 'Lymphoma', false, 3), ('D', 'Carcinoma', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The usual thickness of paraffin sections cut on a rotary microtome for routine H&E staining is about', null, 'Routine paraffin sections are cut at about 3-5 micrometres.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '50-100 µm', false, 1), ('B', '20-30 µm', false, 2), ('C', '1 mm', false, 3), ('D', '3-5 µm', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The examination of body fluids, smears and fine-needle aspirates for malignant cells is called', null, 'Cytopathology studies individual cells; histopathology studies tissue sections.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cytopathology', true, 1), ('B', 'Histopathology', false, 2), ('C', 'Serology', false, 3), ('D', 'Haematology', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Plasma makes up approximately what proportion of the total blood volume?', null, 'Plasma is about 55% of blood volume; cells (mainly red cells, haematocrit) make up about 45%.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '55%', true, 1), ('B', '90%', false, 2), ('C', '10%', false, 3), ('D', '25%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The prothrombin time with INR is mainly used to monitor', null, 'PT/ INR monitors vitamin K antagonists such as warfarin; APTT monitors unfractionated heparin.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Platelet count', false, 1), ('B', 'Warfarin (oral anticoagulant) therapy', true, 2), ('C', 'Aspirin therapy', false, 3), ('D', 'Unfractionated heparin therapy', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N14';
commit;

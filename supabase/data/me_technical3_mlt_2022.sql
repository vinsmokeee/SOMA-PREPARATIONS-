-- ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'medical-laboratory-technology', 'Medical Laboratory Technology' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'medical-laboratory-technology') is null then raise exception 'unknown specialisation medical-laboratory-technology'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Nairobi Fly, also commonly called a ‘Kenyan fly or dragon bug’ recently reported from few places in the southern parts of Bhutan causes infection due to', null, 'Paederus (Nairobi fly) beetles do not bite or sting: crushing them on the skin releases the toxin pederin, causing blistering dermatitis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'transmission of parasites.', false, 1), ('B', 'chemical called pederin.', true, 2), ('C', 'toxin present in their saliva.', false, 3), ('D', 'bites of the insects.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '7.0 is the normal PH value for the:', null, 'Intracellular fluid is about pH 7.0 (urine is usually acidic, about 6; arterial and venous blood about 7.35-7.45).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fluid within a typical cell', true, 1), ('B', 'Blood in the renal artery', false, 2), ('C', 'Urine', false, 3), ('D', 'Blood in the portal vein', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following organisms is an acid-fast bacilli?', null, 'Mycobacterium leprae is acid-fast; the others are not.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Corynebacterium diphtheriae', false, 1), ('B', 'Salmonella', false, 2), ('C', 'Bacillus pertussis', false, 3), ('D', 'Mycobacterium leprae', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All the following are part of GLP required to be performed by laboratory staff EXCEPT', null, 'Good laboratory practice covers quality control, calibration and maintenance of equipment; punctuality and dress code are general staff conduct.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Calibration of the equipments', false, 1), ('B', 'Maintenance of the equipments', false, 2), ('C', 'Punctuality and dress code in the laboratory', true, 3), ('D', 'Performance of the quality control', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The best and safest method of sterilization is:', null, 'Autoclaving (moist heat under pressure, 121 °C) is the most reliable and safest method, killing spores.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Immersion in the chemicals', false, 1), ('B', 'Autoclaving', true, 2), ('C', 'Boiling', false, 3), ('D', 'Flaming', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Sample used for platelet counting is:', null, 'Platelet counts are done on EDTA anticoagulated whole blood.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Serum', false, 1), ('B', 'EDTA blood', true, 2), ('C', 'Fluoride anti-coagulated sample', false, 3), ('D', 'Plasma', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Abnormal proliferation of hematopoietic cells is called:', null, 'Leukaemia is the malignant (abnormal) proliferation of haematopoietic cells.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pancytopenia', false, 1), ('B', 'Anemia', false, 2), ('C', 'Malignancy', false, 3), ('D', 'Leukemia', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not an arthropod borne disease?', null, 'Hookworm infection is acquired by larvae penetrating the skin from soil; malaria, plague and filaria are spread by arthropods.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hookworm', true, 1), ('B', 'Malaria', false, 2), ('C', 'Filaria', false, 3), ('D', 'Plague', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is transmitted by rodents?', null, 'Monkeypox (mpox) is a zoonosis with rodents (e.g. rope squirrels, Gambian pouched rats) as the main animal reservoir.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Monkeypox virus', true, 1), ('B', 'Norwalk virus', false, 2), ('C', 'Polio virus', false, 3), ('D', 'Hepatitis A & E virus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following vitamin is essential for Calcium absorption?', null, 'Vitamin D (calcitriol) increases intestinal calcium absorption.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin A', false, 1), ('B', 'Vitamin C', false, 2), ('C', 'Vitamin D', true, 3), ('D', 'Vitamin E', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following pairs of ion is most important for maintenance of body homeostasis?', null, 'Na⁺ (main extracellular cation) and K⁺ (main intracellular cation) maintain osmotic balance, fluid volume and membrane potential.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'K⁺ + Mg⁺', false, 1), ('B', 'K⁺ + Cu⁺', false, 2), ('C', 'Na⁺ + Fe⁺', false, 3), ('D', 'K⁺ + Na⁺', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The purpose of citrate vial in the laboratory sample collection is', null, 'Sodium citrate binds calcium and prevents clotting (used for coagulation tests and ESR).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'to prevent chemical reaction in the sample.', false, 1), ('B', 'to inhibit glycolytic enzyme to reduce glucose degradation.', false, 2), ('C', 'to prevent clotting of blood in the vial.', true, 3), ('D', 'to prevent bacterial growth in the sample.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The proportion of samples that are genuinely positive that give a positive result using the test in question is known as:', null, 'Sensitivity = true positives / all who truly have the condition.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Positive predictive value', false, 1), ('B', 'Specificity of the test', false, 2), ('C', 'Negative predictive value', false, 3), ('D', 'Sensitivity of the test', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Standard deviation expressed in percentage is termed as:', null, 'CV = SD/mean x 100, the SD expressed as a percentage of the mean.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Precision', false, 1), ('B', 'Bias', false, 2), ('C', 'Variance', false, 3), ('D', 'Coefficient of variation (CV)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Assessment of laboratory performance by external agencies focusing on correction and education is termed as:', null, 'External quality assessment schemes compare a laboratory''s results with others and emphasise education and corrective action.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Internal Audit', false, 1), ('B', 'Proficiency testing', false, 2), ('C', 'External quality assessment scheme', true, 3), ('D', 'Performance survey', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The group of agents or organisms for which the Biosafety Level 3 is used for protection is:', null, 'BSL-3 is for indigenous or exotic agents that may be transmitted by aerosol and cause serious or lethal disease (a describes BSL-4, c BSL-2, d BSL-1).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Aerosol-transmitted laboratory infections and life-threatening disease-causing organisms.', false, 1), ('B', 'Infectious agents or toxins that may be transmitted through the air and cause lethal infection.', true, 2), ('C', 'Infectious agents or toxins not known to cause disease in healthy adult.', false, 3), ('D', 'Infectious agents or toxins that pose a moderate danger if accidentally inhaled/swallowed.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Tissue processing in histopathology involves at least six important steps prior to the staining process. Choose the correct tissue processing steps in order from the following:', null, 'After fixation: dehydration (alcohols), clearing (xylene), infiltration (paraffin wax), embedding, sectioning (microtome) and mounting on slides.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Clearing-Dehydration-Infiltration-Embedding-Sectioning-Mounting', false, 1), ('B', 'Clearing-Dehydration-Embedding-Infiltration-Sectioning-Mounting', false, 2), ('C', 'Dehydration-Clearing-Infiltration-Embedding-Sectioning-Mounting', true, 3), ('D', 'Dehydration-Infiltration-Clearing-Embedding-Sectioning-Mounting', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What temperature is maintained in a bacterial incubator?', null, 'Most human pathogens grow best at body temperature, 37 °C.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20 degrees Celsius', false, 1), ('B', '28 degrees Celsius', false, 2), ('C', '45 degrees Celsius', false, 3), ('D', '37 degrees Celsius', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Anti-immunoglobulin is also known as:', null, 'Anti-human globulin (AHG) reagent is Coombs serum.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Buffered serum', false, 1), ('B', 'Local serum', false, 2), ('C', 'Cryo-serum', false, 3), ('D', 'Coomb’s serum', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All special types of investigation use:', null, 'Type I (clinical laboratory reagent water) is used for special tests such as trace metals, enzymes, HPLC and atomic absorption.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Type 1 reagents grade water', true, 1), ('B', 'Type 3 reagent grade water', false, 2), ('C', 'Distilled water', false, 3), ('D', 'Type 2 reagent grade water', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are Different Sterilization Methods used in Laboratory? (5 marks)', 'Sterilisation is the killing or removal of all microorganisms, including spores. Methods used in the laboratory:
1. Moist heat - autoclave: steam under pressure at 121 °C (15 psi) for 15-20 minutes (or 134 °C for 3-4 minutes); the most reliable method, used for culture media, discarded cultures, glassware, linen and instruments. Boiling at 100 °C and tyndallisation (intermittent steaming) are less reliable; pasteurisation only disinfects.
2. Dry heat - hot air oven at 160 °C for 2 hours (or 170-180 °C for 1 hour) for glassware (pipettes, Petri dishes, test tubes), metal instruments, oils and powders; flaming/ red heat for inoculating loops, needles and forceps; incineration for contaminated waste and carcasses.
3. Filtration - membrane filters (0.22 µm) for heat-sensitive fluids such as sera, antibiotic and sugar solutions; HEPA filters for air in biosafety cabinets.
4. Radiation - ionising (gamma rays) for disposable plastics such as syringes and Petri dishes; non-ionising ultraviolet light for surfaces and the air of biosafety cabinets and rooms.
5. Chemical (gaseous/ liquid) sterilants - ethylene oxide, formaldehyde vapour, glutaraldehyde (2%), hydrogen peroxide plasma - for heat-sensitive equipment.
The effectiveness of sterilisation is checked with chemical indicators (autoclave tape) and biological indicators (spores of Geobacillus stearothermophilus for the autoclave).', null, '[{"point": "Moist heat: autoclave (121 °C, 15 psi, 15-20 min - most reliable, kills spores; media, discarded cultures, instruments), boiling, tyndallisation; pasteurisation is only disinfection", "marks": 1.5}, {"point": "Dry heat: hot air oven (160 °C for 2 h or 170-180 °C for 1 h - glassware, metal instruments, powders), flaming (loops, forceps), incineration (waste, carcasses)", "marks": 1.5}, {"point": "Filtration (membrane filters 0.22 µm - heat-sensitive sera, antibiotics, media; HEPA air filters) and radiation (gamma - disposable plastics; UV - surfaces and biosafety cabinets)", "marks": 1}, {"point": "Chemical/ gas: ethylene oxide, formaldehyde, glutaraldehyde, hydrogen peroxide plasma - heat-sensitive items; monitor with biological/ chemical indicators", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the principle, procedure and interpretation of Rapid COVID-19 tests. (5 marks)', 'Principle: rapid COVID-19 tests are lateral flow immunochromatographic assays. In the rapid antigen test (Ag-RDT) the extracted sample moves along a nitrocellulose strip; SARS-CoV-2 nucleocapsid antigen, if present, binds antibodies labelled with colloidal gold (or coloured particles) on the conjugate pad, and the complex is captured by antibodies fixed at the test (T) line, giving a coloured line. Unbound labelled antibody is captured at the control (C) line, showing that the test has run correctly. Rapid antibody tests use the same principle with SARS-CoV-2 antigens on the strip to detect IgM/ IgG in blood (past infection or immune response, not acute diagnosis).
Procedure (antigen test): wear PPE; check the kit expiry and label the device and tube with the patient ID; collect a nasopharyngeal (or anterior nasal) swab by inserting it and rotating several times; place the swab in the extraction buffer tube, rotate and squeeze the swab against the tube for about 10 seconds, remove it and fix the nozzle; add the stated number of drops (usually 3-4) to the sample well; start the timer and read at the time given by the manufacturer (usually 15-30 minutes), not after the maximum time; dispose of waste as infectious.
Interpretation: only the C line = negative; both C and T lines, even a faint T line = positive for SARS-CoV-2 antigen; no C line (with or without T) = invalid - repeat with a new device. A negative result in a symptomatic or high-risk person should be confirmed by RT-PCR, since antigen tests are less sensitive; positive results are reported and the patient managed according to the national protocol.', null, '[{"point": "Principle: lateral flow immunochromatography - antigen RDT detects SARS-CoV-2 nucleocapsid antigen with labelled (colloidal gold) antibodies captured at the test line; antibody RDT detects IgM/ IgG with antigen-coated lines; control line confirms flow", "marks": 2}, {"point": "Procedure: PPE, label device; nasopharyngeal/ nasal swab rotated, placed in extraction buffer and squeezed; add stated drops to sample well; read at the stated time (about 15-30 min), not later", "marks": 1.5}, {"point": "Interpretation: C line only = negative; C and T lines (even faint) = positive; no C line = invalid, repeat; negative in a symptomatic/ high-risk person - confirm by RT-PCR; follow reporting/ isolation protocol", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write normal reference range with correct conventional unit for the following tests parameters. Provide at least one indication each for increase in the test parameters: (a) Blood Glucose; (b) Creatinine; (c) Bilirubin; (d) Total protein; (e) CK-MB; (f) Total White Blood cells; (g) TSH; (h) Blood clotting time; (i) Occult blood in stool; (j) WBCs in Urine. (5 marks)', 'Reference ranges vary slightly with the method and laboratory; typical adult values in conventional units:
(a) Blood glucose: fasting 70-100 mg/dL (random below 140 mg/dL). Increased in diabetes mellitus (also stress, Cushing''s syndrome, steroid therapy).
(b) Creatinine: about 0.6-1.2 mg/dL (men 0.7-1.3, women 0.6-1.1). Increased in acute or chronic kidney failure, dehydration.
(c) Bilirubin: total 0.2-1.2 mg/dL (direct up to 0.3 mg/dL). Increased in hepatitis, haemolytic anaemia, obstructive jaundice (gallstones).
(d) Total protein: 6.0-8.3 g/dL. Increased in dehydration, multiple myeloma, chronic inflammation.
(e) CK-MB: below about 25 U/L (activity) or below about 5 ng/mL (mass). Increased in acute myocardial infarction, myocarditis.
(f) Total white blood cells: 4,000-11,000 cells/µL (4-11 x 10⁹/L). Increased in bacterial infection, leukaemia.
(g) TSH: about 0.4-4.0 µIU/mL (mIU/L). Increased in primary hypothyroidism.
(h) Blood clotting time: 5-10 minutes (Lee-White tube method; 2-8 minutes by capillary method). Prolonged in haemophilia and other clotting factor deficiencies, anticoagulant (heparin) therapy.
(i) Occult blood in stool: negative. Positive in gastrointestinal bleeding - peptic ulcer, colorectal cancer, hookworm infection.
(j) WBCs in urine: 0-5 cells/hpf. Increased (pyuria) in urinary tract infection, pyelonephritis.', null, '[{"point": "(a)-(e) with range, unit and one cause of increase (0.5 each): glucose fasting 70-100 mg/dL - diabetes; creatinine about 0.6-1.2 mg/dL - kidney failure; total bilirubin 0.2-1.2 mg/dL - hepatitis/ haemolysis/ obstruction; total protein 6.0-8.3 g/dL - dehydration/ multiple myeloma; CK-MB below about 25 U/L (or 5 ng/mL) - myocardial infarction", "marks": 2.5}, {"point": "(f)-(j) (0.5 each): WBC 4,000-11,000/µL - bacterial infection/ leukaemia; TSH about 0.4-4.0 µIU/mL - primary hypothyroidism; clotting time 5-10 min (Lee-White) - haemophilia/ anticoagulants; occult blood negative - GI bleeding (ulcer, colorectal cancer, hookworm); urine WBC 0-5/hpf - urinary tract infection. Ranges vary slightly by method/ laboratory", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe application, principle, procedure and interpretation of the direct Coomb''s test. (5 marks)', 'Application: the direct antiglobulin (direct Coombs) test detects red cells coated with antibody or complement inside the body. It is used to investigate haemolytic disease of the foetus and newborn (on cord or baby''s blood), autoimmune haemolytic anaemia, suspected haemolytic transfusion reactions and drug-induced haemolytic anaemia.
Principle: IgG antibodies attached to red cells are too small to bridge cells and cause agglutination by themselves. Anti-human globulin (Coombs reagent), produced against human IgG and complement (C3d), binds to the antibodies or complement on neighbouring cells and links them, producing visible agglutination.
Procedure: collect blood in EDTA (prevents in-vitro complement binding); wash the red cells 3-4 times with large volumes of normal saline to remove unbound globulins (which would neutralise the reagent); prepare a 3-5% cell suspension; put one drop in a labelled tube and add two drops of polyspecific AHG; mix and centrifuge (about 1000 g for 15-20 seconds); gently resuspend and read for agglutination macroscopically and, if negative, microscopically. To every negative tube add one drop of IgG-sensitised (Coombs control) cells, centrifuge and read: they must agglutinate, confirming that the AHG was active and the washing adequate. Positive tests can be repeated with monospecific anti-IgG and anti-C3d.
Interpretation: agglutination = DAT positive, i.e. the red cells were coated with antibody/ complement in vivo; grade the strength (1+ to 4+). No agglutination with positive control cells = DAT negative. No agglutination with negative control cells = invalid test - repeat. A positive result must be interpreted with clinical findings (haemolysis markers, history of transfusion, drugs, pregnancy).', null, '[{"point": "Application: haemolytic disease of the foetus and newborn (cord blood), autoimmune haemolytic anaemia, haemolytic transfusion reaction, drug-induced haemolysis", "marks": 1}, {"point": "Principle: detects red cells sensitised in vivo with IgG and/ or complement (C3d); anti-human globulin (Coombs reagent) bridges antibody-coated cells and causes visible agglutination", "marks": 1.5}, {"point": "Procedure: EDTA blood; wash red cells 3-4 times in saline (remove free globulin); 3-5% suspension; one drop + 2 drops AHG; centrifuge; read for agglutination (macroscopic/ microscopic); validate negatives with IgG-coated (Coombs control) cells", "marks": 1.5}, {"point": "Interpretation: agglutination = DAT positive (cells coated in vivo); no agglutination = negative (valid only if control cells then agglutinate); grade the reaction; correlate clinically", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
32-year-old man visited Phuentsholing with complaints of fever, headache, muscle aches, back pain and fatigue. On close examination by the doctor, he had swollen lymph nodes and blister like rash on the face, hands, feet, chest and he complaints of having same rashes around genitals and anus. Other vital signs were found normal. He denied drinking alcohol, use of drugs and smoking. He travelled to Kerala in India to attend his College Convocation and returned back home two days ago.
Answer the following questions.

1. What will be the clinical diagnosis of this patient by the doctor on duty based on the symptoms, vital signs and travel history? (5 marks)', 'The likely clinical diagnosis is suspected monkeypox (mpox). The prodrome of fever, headache, muscle aches, back pain and fatigue, followed by swollen lymph nodes (a key feature that distinguishes it from chickenpox) and a vesicular (blister-like) rash on the face, hands and feet (including palms and soles), chest and the genital and perianal area, together with recent travel to Kerala, where mpox cases were reported in 2022, fits the WHO definition of a suspected case. Differential diagnoses to be excluded by laboratory testing include chickenpox (varicella), herpes simplex, secondary syphilis and hand-foot-and-mouth disease. The patient should be isolated and notified as a suspected case.', null, '[{"point": "Suspected (probable) monkeypox/ mpox - fever, headache, myalgia, back pain, lymphadenopathy, vesiculo-pustular rash on face, palms/ soles, trunk and genital/ anal area, travel to Kerala (mpox cases reported there in July 2022)", "marks": 3}, {"point": "Differentials to exclude: chickenpox (no marked lymphadenopathy, rash concentrated on trunk), herpes, secondary syphilis, hand-foot-mouth disease; notify as suspected case and isolate", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2022-case1', 1, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
32-year-old man visited Phuentsholing with complaints of fever, headache, muscle aches, back pain and fatigue. On close examination by the doctor, he had swollen lymph nodes and blister like rash on the face, hands, feet, chest and he complaints of having same rashes around genitals and anus. Other vital signs were found normal. He denied drinking alcohol, use of drugs and smoking. He travelled to Kerala in India to attend his College Convocation and returned back home two days ago.
Answer the following questions.

2. Write down the laboratory tests that doctor would order based on the clinical diagnosis. (5 marks)', 'Confirmatory test: nucleic acid amplification - real-time PCR for monkeypox virus DNA (generic orthopoxvirus PCR and/ or MPXV-specific PCR), done on lesion material; positive samples may be sequenced for the clade at a reference laboratory. Tests for differential diagnosis and co-infection: PCR for varicella-zoster virus and herpes simplex virus, syphilis serology (RPR/ VDRL and TPHA), HIV testing and other sexually transmitted infections. Supportive tests for clinical management: complete blood count, liver and renal function tests. Antibody serology, virus culture and electron microscopy are not routine and are done only at reference or high-containment laboratories.', null, '[{"point": "Confirmatory: real-time PCR for monkeypox virus/ orthopoxvirus DNA on lesion material (generic orthopox and MPXV-specific; clade typing/ sequencing at reference laboratory)", "marks": 3}, {"point": "Supporting/ differential: varicella-zoster and herpes simplex PCR, syphilis serology (RPR/ TPHA), HIV test; CBC, LFT/ RFT for clinical care; serology/ EM/ culture only at reference level", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2022-case1', 2, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
32-year-old man visited Phuentsholing with complaints of fever, headache, muscle aches, back pain and fatigue. On close examination by the doctor, he had swollen lymph nodes and blister like rash on the face, hands, feet, chest and he complaints of having same rashes around genitals and anus. Other vital signs were found normal. He denied drinking alcohol, use of drugs and smoking. He travelled to Kerala in India to attend his College Convocation and returned back home two days ago.
Answer the following questions.

3. Describe the type of specimen to be used and prerequisite for a patient to take sample. (20 marks)', 'Type of specimen: the recommended specimen for laboratory confirmation of mpox is skin lesion material, because it contains the most virus: (1) vigorous swabs of the surface and/ or exudate of lesions (vesicles, pustules), (2) roofs of more than one lesion, or (3) lesion crusts. Two or more lesions, preferably from different sites or of different appearance, are sampled; swabs are placed dry in sterile tubes or in viral transport medium according to the testing laboratory''s instructions. Additional specimens: an oropharyngeal or nasopharyngeal swab (useful early or when there are no skin lesions, and for contacts), and EDTA blood during the febrile prodrome (lower virus levels, so not used alone). Paired sera for serology, semen or rectal/ genital swabs are collected only for specific indications.
Prerequisites before taking the sample: (1) a request from the clinician with a completed case investigation/ specimen referral form - patient details, symptoms, date of onset of fever and rash, travel and contact history and that he meets the suspected case definition; (2) correct identification of the patient and labelling of every tube with two identifiers, specimen type, site and date; (3) explaining the procedure and obtaining consent; (4) the patient is isolated and the sample is collected in a separate, well-ventilated room by trained staff wearing full PPE - gown, gloves, N95 respirator, eye protection; (5) the right materials are ready - sterile synthetic (Dacron, polyester or nylon flocked) swabs with plastic shafts (not cotton or wooden), sterile screw-capped tubes or VTM, triple packaging, ice packs; (6) do not clean the lesions with alcohol or apply anaesthetic before swabbing; (7) collect while lesions are present (active rash), and (8) inform and coordinate with the national reference laboratory (Royal Centre for Disease Control) before sending the sample.', null, '[{"point": "Recommended specimen: lesion material - vigorous swabs of the surface/ exudate of lesions, lesion roofs, or crusts; from more than one lesion (2-3), preferably different sites; dry swabs (or in viral transport medium) per lab guidance", "marks": 8}, {"point": "Additional specimens: oropharyngeal/ nasopharyngeal swab (especially if no lesions or early), blood (EDTA) in prodrome - lower yield; serum pairs for serology only in special cases; semen/ rectal swabs for research or specific indication", "marks": 4}, {"point": "Prerequisites: clinician''s request and completed case investigation form (suspected case definition, symptoms, date of onset, travel/ contact history), patient identification and labelling, informed consent and explanation, isolation of patient, collection in a separate room by trained staff with PPE (gown, gloves, N95, eye protection), sterile synthetic (Dacron/ nylon flocked) swabs and sterile containers, no anaesthetic/ antiseptic before swabbing, timing (when lesions are present), coordination with the reference laboratory (RCDC)", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2022-case1', 3, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
32-year-old man visited Phuentsholing with complaints of fever, headache, muscle aches, back pain and fatigue. On close examination by the doctor, he had swollen lymph nodes and blister like rash on the face, hands, feet, chest and he complaints of having same rashes around genitals and anus. Other vital signs were found normal. He denied drinking alcohol, use of drugs and smoking. He travelled to Kerala in India to attend his College Convocation and returned back home two days ago.
Answer the following questions.

4. Explain the steps of procedures for collection of samples, methods of testing and procedure for packing the samples. (20 marks)', 'Collection procedure: (1) perform hand hygiene and put on PPE (gown, gloves, N95 respirator, eye protection); (2) explain the procedure to the patient, check identity and label the tubes; (3) choose two or three active lesions, preferably from different parts of the body; (4) rub each lesion vigorously with a sterile synthetic swab to collect cells and fluid - or, if the laboratory advises, open the roof of a vesicle or pustule with a sterile needle and swab the base and fluid; collect crusts with sterile forceps into a sterile tube; (5) use a separate swab for each lesion and place it in a separate dry sterile tube or VTM, break off the shaft and close the cap tightly; (6) take an oropharyngeal swab if indicated; (7) seal caps with parafilm, disinfect the outside of the tubes, complete the request form; (8) remove PPE safely and dispose of waste as infectious; (9) keep specimens at 2-8 °C and send to the laboratory as soon as possible (freeze at -20 °C or below if delay of more than a week).
Methods of testing: the confirmatory test is real-time PCR. In the reference laboratory, the specimen is processed in a biological safety cabinet (BSL-2 with enhanced BSL-3 practices); DNA is extracted manually or with an automated extractor and amplified with real-time PCR assays targeting generic orthopoxvirus genes and monkeypox virus-specific genes, with positive, negative and internal (extraction) controls. A positive MPXV PCR confirms the case; positive samples can be sequenced to identify the clade. Serology (IgM/ IgG), electron microscopy and virus isolation are supporting methods done only in specialised high-containment laboratories.
Packing and transport: samples are transported by the triple packaging system (WHO/ IATA): (1) a leak-proof primary container (tightly closed tube) wrapped with enough absorbent material to absorb all the liquid; (2) a leak-proof secondary container (sealed plastic bag or canister); (3) a rigid outer packaging with cushioning. Clinical specimens of mpox are shipped as ''Biological Substance, Category B'' with the UN 3373 label (virus cultures are Category A, UN 2814). The request/ case investigation forms are placed in a separate plastic bag between the secondary and outer packaging; ice packs keep the cold chain; the box carries sender and receiver names and telephone numbers, orientation arrows and the UN 3373 mark. The receiving laboratory is informed in advance and the shipment is tracked until it arrives.', null, '[{"point": "Collection steps: hand hygiene and PPE; label tubes; select 2-3 lesions; swab the lesion vigorously (or unroof vesicle with sterile needle and swab base/ fluid; lift crusts with sterile forceps); separate swab per lesion into sterile dry tube/ VTM, break shaft, close tightly; oropharyngeal swab; seal with parafilm; disinfect outer tube; doff PPE; store 2-8 °C (or -20 °C if >7 days) and send quickly", "marks": 8}, {"point": "Methods of testing: real-time PCR - DNA extraction in a biosafety cabinet (BSL-2 with BSL-3 practices), generic orthopoxvirus and MPXV-specific targets with internal controls; positive = confirmed case; sequencing for clade; serology, EM and culture only in reference/ BSL-3 labs", "marks": 5}, {"point": "Packing: triple packaging (WHO/ IATA) - leak-proof primary tube, absorbent material, leak-proof secondary container, rigid outer box; UN 3373 ''Biological Substance, Category B'' label (cultures - Category A, UN 2814); specimen form in a separate bag outside secondary container; cold chain with ice packs; shipper and receiver details, orientation arrows; inform the receiving laboratory", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2022-case1', 4, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
In JDWNRH, laboratory In-charge establishes his Internal Quality control for glucose Level 1 using the control results for 15 consecutive days as shown in the table. Daily IQC results are plotted on LJ chart and Westgard''s Multi-QC rules are used for detection of the errors.
Glucose control results (mg/dL), days 1-15: 97, 98, 98, 96, 98, 98, 95, 98, 98, 95, 92, 93, 99, 96, 96.

1. Complete the table (Days, Xi, Xi - X̄, (Xi - X̄)²) for the 15 control results and calculate: (i) Mean (ii) Standard Deviation (SD) (iii) Coefficient of variation (CV) (iv) Mean ± 2SD (v) Mean ± 3SD. Show your working. (50 marks)', 'Sum of the 15 results ΣXi = 1447; n = 15.
(i) Mean X̄ = 1447/15 = 96.47 mg/dL.
Table (day: Xi, Xi - X̄, (Xi - X̄)²): 1: 97, 0.53, 0.28; 2: 98, 1.53, 2.35; 3: 98, 1.53, 2.35; 4: 96, -0.47, 0.22; 5: 98, 1.53, 2.35; 6: 98, 1.53, 2.35; 7: 95, -1.47, 2.15; 8: 98, 1.53, 2.35; 9: 98, 1.53, 2.35; 10: 95, -1.47, 2.15; 11: 92, -4.47, 19.95; 12: 93, -3.47, 12.02; 13: 99, 2.53, 6.42; 14: 96, -0.47, 0.22; 15: 96, -0.47, 0.22. Σ(Xi - X̄) = 0; Σ(Xi - X̄)² = 57.73.
(ii) Variance = Σ(Xi - X̄)²/(n - 1) = 57.73/14 = 4.124; SD = √4.124 = 2.03 mg/dL.
(iii) CV = SD/X̄ x 100 = 2.03/96.47 x 100 = 2.10%.
(iv) Mean ± 2SD = 96.47 ± 4.06, i.e. 92.41 to 100.53 mg/dL (warning limits).
(v) Mean ± 3SD = 96.47 ± 6.09, i.e. 90.37 to 102.56 mg/dL (rejection limits).
(± 1SD = 94.44 to 98.50 mg/dL.) Day 11 (92 mg/dL) lies just below -2SD, but since these 15 results establish the limits it is kept; in routine use the mean and SD are usually established from at least 20 results and the limits drawn on the Levey-Jennings chart, where Westgard rules are applied. A CV of about 2% shows good precision for glucose.', null, '[{"point": "Table completed: deviations (Xi - X̄) and squared deviations for all 15 days; Σ(Xi - X̄)² = 57.73", "marks": 15}, {"point": "(i) Mean X̄ = ΣXi/n = 1447/15 = 96.47 mg/dL", "marks": 8}, {"point": "(ii) SD = √[Σ(Xi - X̄)²/(n - 1)] = √(57.73/14) = √4.124 = 2.03 mg/dL", "marks": 10}, {"point": "(iii) CV = SD/mean x 100 = 2.03/96.47 x 100 = 2.10%", "marks": 7}, {"point": "(iv) Mean ± 2SD = 96.47 ± 4.06 = 92.41 to 100.53 mg/dL", "marks": 5}, {"point": "(v) Mean ± 3SD = 96.47 ± 6.09 = 90.37 to 102.56 mg/dL", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 50,
    5400, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Medical Laboratory Technology", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mlt2022-case2', 1, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 30.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 12.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 7.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which pipette delivers a single fixed volume with the highest accuracy and is used to prepare standard solutions?', null, 'A volumetric pipette is calibrated to deliver one fixed volume very accurately; graduated pipettes are less accurate and Pasteur pipettes are not calibrated.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Volumetric (bulb) pipette', true, 1), ('B', 'Dropping pipette', false, 2), ('C', 'Pasteur pipette', false, 3), ('D', 'Graduated (Mohr) pipette', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Automated haematology analysers using the Coulter principle detect each cell passing through a small aperture by', null, 'Cells are poor conductors: each cell passing through the aperture increases the electrical impedance, giving a pulse proportional to its volume.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the weight of the cells', false, 1), ('B', 'the absorbance of light by haemoglobin', false, 2), ('C', 'a change in electrical impedance (resistance)', true, 3), ('D', 'magnetic attraction of the cells', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which white blood cell is the main phagocyte that arrives first at the site of an acute bacterial infection?', null, 'Neutrophils are the first and most numerous phagocytes in acute bacterial infection; monocytes/ macrophages follow later.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Plasma cell', false, 1), ('B', 'Neutrophil', true, 2), ('C', 'Basophil', false, 3), ('D', 'Lymphocyte', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'By convention, monoclonal anti-A blood grouping reagent is coloured', null, 'Anti-A is coloured blue (patent blue) and anti-B yellow (tartrazine/ acriflavine); anti-A,B and anti-D are usually colourless.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'green', false, 1), ('B', 'blue', true, 2), ('C', 'red', false, 3), ('D', 'yellow', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Normality of a solution is defined as the number of', null, 'Normality = gram equivalents per litre; moles per litre is molarity and moles per kilogram of solvent is molality.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'moles of solute per litre of solution', false, 1), ('B', 'moles of solute per kilogram of solvent', false, 2), ('C', 'gram equivalents of solute per litre of solution', true, 3), ('D', 'grams of solute per 100 mL of solution', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Westgard multirule quality control, the 1-2s rule (one control result beyond ±2SD) is used as', null, '1-2s is a warning rule: the run is checked against the rejection rules (1-3s, 2-2s, R-4s, 4-1s, 10x) before results are accepted or rejected.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a warning rule that triggers inspection with the other rules', true, 1), ('B', 'a rule for external quality assessment only', false, 2), ('C', 'a rule that always rejects the run', false, 3), ('D', 'a rule for instrument calibration', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which feature is characteristic of malignant rather than benign tumour cells?', null, 'Invasion and metastasis are the hallmarks of malignancy; benign tumours are usually well differentiated, encapsulated and slow growing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Invasion of surrounding tissue and metastasis', true, 1), ('B', 'Slow, expansile growth', false, 2), ('C', 'A surrounding capsule', false, 3), ('D', 'Well-differentiated cells resembling normal tissue', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The routine stain used on almost all histopathology tissue sections is', null, 'H&E stains nuclei blue-purple (haematoxylin) and cytoplasm and connective tissue pink (eosin).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'medical-laboratory-technology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Medical Laboratory Technology): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'medical-laboratory-technology'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gram stain', false, 1), ('B', 'Haematoxylin and eosin (H&E)', true, 2), ('C', 'Ziehl-Neelsen stain', false, 3), ('D', 'Leishman stain', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
commit;

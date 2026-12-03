-- ME Paper III (Technical, Nursing): BCSE 2015, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'nursing', 'Nursing' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'nursing') is null then raise exception 'unknown specialisation nursing'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the priority nursing assessment in the first 24 hours after admission of a patient with a thrombotic cerebrovascular accident (CVA)?', null, 'In the first 24-48 hours after a stroke the priority is neurological status - level of consciousness (GCS), pupil size and reaction, motor function and vital signs - to detect rising intracranial pressure or extension of the stroke early.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Echocardiogram', false, 1), ('B', 'Bowel sounds', false, 2), ('C', 'Pupil size and pupillary response', true, 3), ('D', 'Cholesterol', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'After 5 days of diuretic therapy with 20 mg frusemide (Lasix) daily, a patient begins to show fatigue, muscle cramps and muscle weakness. These symptoms probably indicate that the patient is experiencing', null, 'Frusemide is a loop diuretic that causes loss of potassium in the urine; fatigue, muscle cramps and weakness (also arrhythmias) are signs of hypokalaemia. Potassium levels are monitored and supplements or potassium-rich foods given.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Anorexia', false, 1), ('B', 'Hyperkalaemia', false, 2), ('C', 'Hypokalaemia', true, 3), ('D', 'Dysphagia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Most bones in the human body are found in the', null, 'Each hand (with the wrist) has 27 bones - 54 for both hands - against 26 in each foot (52), 8 cranial and 14 facial bones.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hands', true, 1), ('B', 'Feet', false, 2), ('C', 'Cranium', false, 3), ('D', 'Face', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following white blood cell (WBC) counts clearly indicates leucocytosis?', null, 'The normal adult WBC count is about 4,000-11,000/mm³; 25,000/mm³ is clearly above this (leucocytosis). 4,500, 7,000 and 10,000 are within the normal range.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '7,000/mm³', false, 1), ('B', '25,000/mm³', true, 2), ('C', '10,000/mm³', false, 3), ('D', '4,500/mm³', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What does the Rule of Nines refer to?', null, 'The Rule of Nines (Wallace) estimates the percentage of total body surface area burned in adults: head 9%, each arm 9%, each leg 18%, front and back of trunk 18% each, perineum 1%. It guides fluid resuscitation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A chart used to assess the total body surface area burned', true, 1), ('B', 'A tool used to assess a person''s eyesight', false, 2), ('C', 'A test used to work out a person''s nutritional status', false, 3), ('D', 'An allergy test', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which division of the nervous system initiates a response known as fight or flight?', null, 'The sympathetic (thoracolumbar) division prepares the body for fight or flight: raised heart rate and BP, bronchodilation, dilated pupils, raised blood glucose. The parasympathetic division is ''rest and digest''.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The parasympathetic nervous system', false, 1), ('B', 'None of the above', false, 2), ('C', 'The sympathetic nervous system', true, 3), ('D', 'The somatic nervous system', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Thyroid hormone', null, 'Thyroid hormones (T3, T4) increase the basal metabolic rate, oxygen consumption and heat production; hyperthyroidism raises and hypothyroidism lowers the BMR.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Has an unknown effect on basal metabolic rate', false, 1), ('B', 'Has no effect on basal metabolic rate', false, 2), ('C', 'Decreases basal metabolic rate', false, 3), ('D', 'Increases basal metabolic rate', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The priority assessment for signs of circulatory impairment in a patient with a fractured femur is to determine whether the patient can', null, 'Wriggling the toes (with colour, warmth, capillary refill, pulses and sensation of the foot) checks the neurovascular status distal to the fracture, detecting circulatory impairment or compartment syndrome.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Perform biceps exercises', false, 1), ('B', 'Wriggle his toes', true, 2), ('C', 'Cough and deep breathe', false, 3), ('D', 'Turn himself in bed', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The P wave on the electrocardiogram corresponds to', null, 'The P wave is atrial depolarisation; the QRS complex is ventricular depolarisation (it hides atrial repolarisation); the T wave is ventricular repolarisation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Atrial repolarisation', false, 1), ('B', 'Ventricular repolarisation', false, 2), ('C', 'Ventricular depolarisation', false, 3), ('D', 'Atrial depolarisation', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The signs and symptoms of retinal detachment include all of the following EXCEPT', null, 'Retinal detachment is painless: patients see flashes of light, a shower of floaters and a shadow or curtain across the visual field. Sudden severe eye pain suggests another condition such as acute angle-closure glaucoma.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A curtain falling across the field of vision', false, 1), ('B', 'Sudden severe pain in the eye', true, 2), ('C', 'Flashes of light across the visual field', false, 3), ('D', 'Floaters in the field of vision', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A postpartum mother has a temperature of 101.4 °F with a large uterus that is tender on palpation and not descending as normally expected. Which of the following should the nurse assess next?', null, 'Fever with a large, tender, poorly involuting uterus suggests endometritis (puerperal infection); the nurse next assesses the lochia - amount, colour and especially foul odour - which is typically abnormal in uterine infection.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Breasts', false, 1), ('B', 'Lochia', true, 2), ('C', 'Urine', false, 3), ('D', 'Incision', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Lymph leaves the lymph node via the', null, 'Lymph enters a lymph node through several afferent vessels and leaves through the efferent lymphatic vessel at the hilum.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Efferent lymphatic vessel', true, 1), ('B', 'Aorta', false, 2), ('C', 'Superior vena cava', false, 3), ('D', 'Afferent lymphatic vessel', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following stimulates erythropoiesis?', null, 'Tissue hypoxia (increased oxygen demand or low oxygen delivery) makes the kidneys release erythropoietin, which stimulates red cell production in the bone marrow. A high red cell count reduces it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Increased red blood cell count', false, 1), ('B', 'Increased white blood cell count', false, 2), ('C', 'Decreased tissue demand for oxygen', false, 3), ('D', 'Increased tissue demand for oxygen', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which part of the digestive tract has small adaptations called microvilli?', null, 'The absorptive cells (enterocytes) of the small intestine have microvilli forming the brush border, which, with folds and villi, greatly increases the surface for absorption.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The stomach', false, 1), ('B', 'The large intestine', false, 2), ('C', 'The small intestine', true, 3), ('D', 'The oesophagus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The functional units of the kidneys are the', null, 'The nephron (glomerulus, Bowman''s capsule and tubules) is the structural and functional unit of the kidney; each kidney has about one million. The glomerulus is only part of it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nephrons', true, 1), ('B', 'Glomeruli', false, 2), ('C', 'Ureters', false, 3), ('D', 'Vasa recta', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Sperm are produced at a temperature that is', null, 'The scrotum keeps the testes about 2-3 °C below core body temperature, which is needed for normal spermatogenesis; this is why undescended testes cause infertility.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Immaterial', false, 1), ('B', 'Lower than body temperature', true, 2), ('C', 'Higher than body temperature', false, 3), ('D', 'The same as body temperature', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many chromosomes are there altogether in a normal human body cell?', null, 'A normal human body (somatic) cell has 46 chromosomes: 22 pairs of autosomes (44) and one pair of sex chromosomes. Gametes have 23.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '22', false, 1), ('B', '46', true, 2), ('C', '26', false, 3), ('D', '44', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A new nurse manager is holding her first meeting. She greets the staff and says that she has been employed to bring about performance improvement. She provides a plan that she developed and a list of tasks and activities for each staff member to perform. In addition, she instructs the staff to report any problem directly to her. What type of leadership style do the new manager''s actions suggest?', null, 'The manager decides the plan and the tasks herself and requires all problems to come directly to her - centralised decision-making and control, typical of the autocratic style. A democratic leader would involve the staff in planning.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Autocratic', true, 1), ('B', 'Laissez-faire', false, 2), ('C', 'Democratic', false, 3), ('D', 'Situational', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The first step in applying the quality improvement process to an activity in a clinical setting is to', null, 'Quality improvement models (e.g. FOCUS-PDSA) start by identifying and selecting the process or activity to improve; then a team is formed, standards/ indicators set, data collected and changes tested.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Set a measurable standard for the activity', false, 1), ('B', 'Collect data to measure the status of the activity', false, 2), ('C', 'Select an activity for improvement', true, 3), ('D', 'Assemble a team to review and revise the activity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Nursing diagnoses mostly differ from medical diagnoses in that they are', null, 'A nursing diagnosis is a clinical judgement about a person''s response to actual or potential health problems or life processes (e.g. impaired gas exchange), which nurses treat independently; a medical diagnosis names the disease or pathology.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Primarily concerned with caring, while medical diagnoses are concerned with curing', false, 1), ('B', 'Dependent upon the medical diagnosis for the direction of appropriate interventions', false, 2), ('C', 'Primarily concerned with human responses, while medical diagnoses are primarily concerned with pathology', true, 3), ('D', 'Primarily concerned with psychosocial parameters, while medical diagnoses are primarily concerned with physiological parameters', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A large number of patients present with febrile respiratory illness, many with respiratory failure. Public health monitoring suggests person-to-person spread, including spread to health workers. Which of the following strategies is most appropriate?', null, 'For a severe acute respiratory illness spreading person to person, including to health workers, with an unknown or possibly airborne route (as with SARS), WHO advises airborne and contact precautions on top of standard precautions - an airborne infection isolation (negative pressure) room and N95 respirators - until the route is known.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Droplet precautions', false, 1), ('B', 'Standard precautions', false, 2), ('C', 'Contact precautions', false, 3), ('D', 'Airborne precautions including negative pressure isolation', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 53-year-old female patient has returned to the unit after laparoscopic cholecystectomy and complains of right shoulder pain. The nurse would explain to the patient that this pain is', null, 'Shoulder-tip pain is common after laparoscopic surgery: the carbon dioxide used to inflate the abdomen irritates the diaphragm and the pain is referred to the shoulder (phrenic nerve, C3-C5). Walking and position changes help it settle in a day or two.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Common following this type of operation', true, 1), ('B', 'An indication of a need to use the incentive spirometer', false, 2), ('C', 'Unusual and will be reported to the surgeon', false, 3), ('D', 'Expected after general anaesthesia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient is admitted to the surgical ward with renal calculi and complains of moderate to severe flank pain and nausea. The patient''s temperature is 100.8 °F. The priority nursing goal for this patient is to', null, 'Renal colic is among the most severe types of pain; the priority goal is pain relief (prescribed analgesics such as NSAIDs or opioids, warmth, position), which also reduces nausea. Fluids and infection prevention come next.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Maintain fluid and electrolyte balance', false, 1), ('B', 'Prevent urinary tract infection', false, 2), ('C', 'Manage pain', true, 3), ('D', 'Control nausea', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse would expect to find an improvement in which of the following blood values as a result of dialysis treatment?', null, 'Dialysis removes waste products such as urea and creatinine (and excess potassium and fluid), so a high serum creatinine improves. Dialysis does not correct anaemia (needs erythropoietin/ iron) or hypocalcaemia directly, and it lowers rather than raises potassium.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Low haemoglobin', false, 1), ('B', 'Hypocalcaemia', false, 2), ('C', 'Hypokalaemia', false, 3), ('D', 'High serum creatinine level', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse calculates the IV flow rate for a post-operative patient. The patient is to receive 3000 ml of Ringer''s lactate solution over 24 hours. The IV infusion set delivers 20 drops/ml. The nurse should regulate the IV to deliver how many drops per minute?', null, 'Drops/min = volume (ml) x drop factor / time (min) = 3000 x 20 / (24 x 60) = 60,000 / 1440 = 41.7, about 42 drops per minute.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '18 drops', false, 1), ('B', '21 drops', false, 2), ('C', '35 drops', false, 3), ('D', '42 drops', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient on anticoagulant therapy for deep vein thrombosis is being prepared for discharge. Which of the following instructions should the nurse provide?', null, 'Bleeding is the main danger of anticoagulants; the patient must recognise and report bleeding gums, nosebleeds, blood in urine or black stools, easy bruising, and also attend INR checks, use a soft toothbrush and avoid aspirin/ NSAIDs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Continue the medication regularly', false, 1), ('B', 'Be aware of and report signs and symptoms of bleeding', true, 2), ('C', 'Have the Hb% blood test done regularly as prescribed', false, 3), ('D', 'Report to the physician if there is any pain', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT an objective of decontamination?', null, 'Decontamination (of casualties after chemical or biological exposure) aims to remove the contaminant to prevent further harm to patients, protect staff and keep the hospital functioning. Collecting criminal evidence is not its objective.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Provide evidence for criminal prosecution', true, 1), ('B', 'Protect the hospital and maintain ongoing operations', false, 2), ('C', 'Prevent injury to the staff', false, 3), ('D', 'Prevent further injury to the patients', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Colposcopy is done to determine the', null, 'Colposcopy magnifies the cervix (after acetic acid/ Lugol''s iodine) to see the extent and distribution of abnormal (atypical) squamous epithelium and the transformation zone, usually after an abnormal Pap smear, and to guide biopsy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Packing of the vagina', false, 1), ('B', 'Removal of abnormal cells', false, 2), ('C', 'Control of bleeding', false, 3), ('D', 'Distribution of abnormal squamous epithelium', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short answers on the following.

a) Define maternal mortality rate. (2 marks)', 'a) Maternal death is the death of a woman while pregnant or within 42 days of the end of the pregnancy, irrespective of the duration and site of the pregnancy, from any cause related to or aggravated by the pregnancy or its management, but not from accidental or incidental causes. The maternal mortality rate (commonly expressed as the maternal mortality ratio) is the number of maternal deaths in a given period (usually a year) per 100,000 live births in the same period. (Strictly, the maternal mortality rate uses the number of women of reproductive age, 15-49 years, as the denominator.)', null, '[{"point": "Number of maternal deaths (death while pregnant or within 42 days of the end of pregnancy, from causes related to or aggravated by pregnancy or its management, not accidental) in a year per 100,000 live births (maternal mortality ratio; strictly the rate is per women of reproductive age)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-s1', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short answers on the following.

b) List five danger signs during pregnancy. (3 marks)', 'b) Any five: 1. vaginal bleeding; 2. severe headache with blurred vision; 3. convulsions (fits) or loss of consciousness; 4. severe abdominal pain; 5. high fever; also swelling of the face and hands, reduced or absent foetal movements, leaking of fluid (rupture of membranes) before labour, and fast or difficult breathing.', null, '[{"point": "Five danger signs (0.6 each): vaginal bleeding; severe headache/ blurred vision; convulsions/ fits; severe abdominal pain; high fever; swelling of face and hands; reduced or absent foetal movements; leaking of fluid; difficulty breathing", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-s1', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the nurse''s responsibility for the following.

a) Prevention of pressure sores. (2 marks)', 'a) Prevention of pressure sores: assess every patient''s risk on admission and regularly (Braden or Norton scale) and inspect the skin over bony prominences at least daily; relieve pressure by turning and repositioning at least every 2 hours (30° tilt), using pressure-relieving mattresses, cushions and pillows and keeping heels off the bed; keep the skin clean and dry, manage incontinence and use barrier creams; avoid friction and shearing (lift, do not drag; keep the head of the bed below 30° when possible); ensure adequate nutrition (protein, calories, vitamins) and fluids; encourage mobility; teach the patient and family; document findings.', null, '[{"point": "Risk assessment (Braden/ Norton) and daily skin inspection; reposition at least every 2 hours, pressure-relieving mattress/ cushions; keep skin clean and dry (incontinence care); good nutrition and hydration; avoid friction/ shear, lift not drag; educate patient/ family", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-s2', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the nurse''s responsibility for the following.

b) Prevention of nosocomial infection. (2 marks)', 'b) Prevention of nosocomial (healthcare-associated) infection: perform hand hygiene at the WHO five moments; follow standard precautions (gloves, gowns, masks, eye protection as needed) and transmission-based isolation precautions; use strict aseptic technique for invasive procedures, wound care, IV lines and urinary catheters (and remove devices as early as possible); ensure cleaning, disinfection and sterilisation of equipment and the environment; segregate waste and handle sharps safely; take part in surveillance, staff immunisation and patient education.', null, '[{"point": "Hand hygiene (5 moments), standard and transmission-based precautions/ PPE; aseptic technique for procedures, lines and catheters (care bundles); cleaning, disinfection/ sterilisation, waste and sharps management; isolation, surveillance, staff immunisation, patient education", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-s2', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the nurse''s responsibility for the following.

c) Prevention of medical errors. (1 mark)', 'c) Prevention of medical errors: follow the ''rights'' of medication administration (right patient, drug, dose, route, time, documentation) with double checks for high-alert drugs; identify patients with two identifiers; clarify unclear orders; communicate clearly at handover (e.g. SBAR) and document accurately; follow protocols and checklists (e.g. surgical safety checklist); report errors and near misses so that systems can be improved.', null, '[{"point": "Follow the rights of medication administration and double checks; correct patient identification; clear documentation and handover; follow protocols, know high-alert drugs; report incidents/ near misses without blame", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-s2', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write the following.

a) Principles of bed making. (1 mark)', 'a) Principles of bed making: maintain asepsis - wash hands, do not shake linen, keep clean and soiled linen away from the uniform and the floor; make the bed safe, comfortable and free of wrinkles and crumbs with firm (mitred) corners to prevent pressure sores; use good body mechanics (bed at working height, work on one side then the other); save time, energy and linen; respect the patient''s privacy, comfort and safety (bed rails, brakes, call bell within reach).', null, '[{"point": "Bed making: hand hygiene/ asepsis - do not shake linen or let it touch the uniform/ floor; bed safe, comfortable, wrinkle-free, firm mitred corners; use body mechanics (bed at working height); economy of time, energy and linen; patient privacy and safety", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-s3', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write the following.

b) Principles of nursing ethics. (2 marks)', 'b) Principles of nursing ethics: 1. Autonomy - respect the patient''s right to make informed decisions (informed consent). 2. Beneficence - act for the good of the patient. 3. Non-maleficence - do no harm (safe practice). 4. Justice - treat all patients fairly and equally, and distribute care and resources fairly. Others: veracity (truthfulness), fidelity (keeping promises), confidentiality and privacy, and accountability for one''s own actions.', null, '[{"point": "Ethics: autonomy (respect choices, informed consent); beneficence (do good); non-maleficence (do no harm); justice (fair, equal care); also veracity (truth), fidelity (keep promises), confidentiality, accountability", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-s3', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write the following.

c) Principles of documentation. (2 marks)', 'c) Principles of documentation: record facts accurately and objectively (what was seen, heard, done - not opinions); be complete and concise, using only approved abbreviations; record promptly after care is given, in chronological order with date and time, never in advance; write legibly in permanent ink (or in the electronic record) and sign with name and designation; correct errors by drawing a single line through them, writing ''error'' and initialling - never erase, use correction fluid or leave blank spaces; keep the record confidential; remember that it is a legal document and a communication tool for the team (''not documented = not done'').', null, '[{"point": "Documentation: accurate, factual and objective; complete; concise and clear (approved abbreviations); timely/ contemporaneous, chronological with date and time; legible, in ink, signed with name and designation; errors corrected by a single line and initialled (no erasing); confidential; legal record", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-s3', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Mr Sonam, 26 years old, had a head injury in a road accident.

a) Define head injury. (2 marks)', 'a) A head injury is any trauma to the scalp, skull or brain caused by an external force such as a blow, fall or road accident, with or without loss of consciousness. When the brain is involved it is called traumatic brain injury - an alteration in brain function, or other evidence of brain pathology, caused by an external force. It is graded by the Glasgow Coma Scale as mild (13-15), moderate (9-12) or severe (3-8).', null, '[{"point": "Any trauma to the scalp, skull or brain (with or without loss of consciousness) caused by an external force; traumatic brain injury = alteration in brain function or other evidence of brain pathology caused by an external force; classified by GCS mild 13-15, moderate 9-12, severe 3-8", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-s4', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Mr Sonam, 26 years old, had a head injury in a road accident.

b) List three nursing diagnoses, in order of priority. (3 marks)', 'b) In order of priority:
1. Ineffective airway clearance (or risk of ineffective breathing pattern) related to decreased level of consciousness and loss of protective reflexes.
2. Ineffective cerebral tissue perfusion (decreased intracranial adaptive capacity) related to cerebral oedema, haemorrhage and raised intracranial pressure.
3. Risk for injury related to altered consciousness, restlessness or seizures (other acceptable diagnoses: acute pain related to head trauma; risk for infection related to scalp wound or CSF leak; risk for imbalanced fluid volume).', null, '[{"point": "Three diagnoses in priority (1 each): 1. Ineffective airway clearance/ risk of ineffective breathing pattern related to reduced consciousness; 2. Ineffective cerebral tissue perfusion/ decreased intracranial adaptive capacity related to cerebral oedema/ raised ICP; 3. Acute pain/ risk for injury (seizures, agitation)/ risk for infection/ deficient fluid volume", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-s4', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Newly diagnosed diabetes
Patient''s profile: Mr Dorji, 60 years old, accompanied by his wife, presents to the emergency department complaining of nausea and vomiting for two days and symptoms of confusion. His blood glucose is 795 mg/dl. Intravenous regular insulin is prescribed and he is admitted for further evaluation.
Scenario: Mr Dorji is newly diagnosed with diabetes. His haemoglobin A1c is 10.3%. He is slightly overweight; he is 5 feet 10 inches tall and weighs 70 kg. He reports no form of regular exercise. He does not follow a special diet at home; he eats whatever his wife puts in front of him. His wife says that for the past few months he has been very thirsty and has been going to the toilet several times a day, and now it is getting worse.

1. Describe the following serum glucose tests used to help confirm the diagnosis of diabetes mellitus: casual, fasting, postprandial and oral glucose tolerance test. (5 marks)', '1. Casual (random) plasma glucose: taken at any time of day without regard to the last meal. A value of 200 mg/dl or more with the classic symptoms of hyperglycaemia (polyuria, polydipsia, weight loss) or a hyperglycaemic crisis confirms diabetes - as in Mr Dorji (795 mg/dl).
2. Fasting plasma glucose: taken after no caloric intake for at least 8 hours (usually overnight). Normal is below 100 mg/dl; 100-125 mg/dl is impaired fasting glucose (prediabetes); 126 mg/dl or more, confirmed on a repeat test, is diabetes.
3. Postprandial plasma glucose: taken 2 hours after the start of a meal. Normally it returns below 140 mg/dl; a value of 200 mg/dl or more suggests diabetes. It is used mostly for screening and monitoring control.
4. Oral glucose tolerance test (OGTT): after 3 days of normal diet and an overnight fast, a fasting sample is taken, then the person drinks 75 g of anhydrous glucose dissolved in about 250-300 ml of water within 5 minutes and rests; plasma glucose is measured 2 hours later. A 2-hour value of 200 mg/dl or more = diabetes; 140-199 mg/dl = impaired glucose tolerance; below 140 = normal. (HbA1c of 6.5% or more is also a diagnostic criterion.)', null, '[{"point": "Casual (random): any time regardless of meals; ≥ 200 mg/dl with classic symptoms (polyuria, polydipsia, weight loss) = diabetes", "marks": 1.25}, {"point": "Fasting: after at least 8 hours without calories; normal < 100 mg/dl, 100-125 impaired fasting glucose, ≥ 126 mg/dl (on two occasions) = diabetes", "marks": 1.25}, {"point": "Postprandial: 2 hours after a meal; normal < 140 mg/dl; ≥ 200 mg/dl suggests diabetes (used mainly for monitoring)", "marks": 1.25}, {"point": "OGTT: after overnight fast, 75 g glucose in 250-300 ml water over 5 min, plasma glucose at 2 hours (and fasting); 2-h ≥ 200 mg/dl = diabetes, 140-199 = impaired glucose tolerance; normal diet 3 days before, rest during test", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-case1', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Newly diagnosed diabetes
Patient''s profile: Mr Dorji, 60 years old, accompanied by his wife, presents to the emergency department complaining of nausea and vomiting for two days and symptoms of confusion. His blood glucose is 795 mg/dl. Intravenous regular insulin is prescribed and he is admitted for further evaluation.
Scenario: Mr Dorji is newly diagnosed with diabetes. His haemoglobin A1c is 10.3%. He is slightly overweight; he is 5 feet 10 inches tall and weighs 70 kg. He reports no form of regular exercise. He does not follow a special diet at home; he eats whatever his wife puts in front of him. His wife says that for the past few months he has been very thirsty and has been going to the toilet several times a day, and now it is getting worse.

2. Explain what the haemoglobin A1c (HbA1c) laboratory test tells the health care provider. (5 marks)', 'Glucose in the blood attaches irreversibly to haemoglobin in red cells, forming glycated haemoglobin (HbA1c). The higher the blood glucose over time, the greater the percentage of haemoglobin that is glycated. Because red cells live about 120 days, HbA1c reflects the average blood glucose over the previous 2-3 months, rather than the level at one moment, and it does not need fasting.
Interpretation: normal below 5.7%; 5.7-6.4% prediabetes; 6.5% or more diabetes. For most people with diabetes the treatment target is below 7%.
Mr Dorji''s HbA1c of 10.3% corresponds to an average blood glucose of about 250 mg/dl. It tells the provider that his high glucose is not just a short-term rise from acute illness: he has had uncontrolled diabetes for at least the past 2-3 months (fitting his months of thirst and frequent urination), and he is at high risk of complications. HbA1c is repeated every 3 months to judge whether treatment is working. It may be misleading in anaemia, blood loss, recent transfusion or haemoglobin variants.', null, '[{"point": "HbA1c = percentage of haemoglobin with glucose attached (glycated) - proportional to blood glucose over the red cell life", "marks": 1.5}, {"point": "Shows average blood glucose over the previous 2-3 months, not a single moment; no fasting needed", "marks": 1.5}, {"point": "Values: normal < 5.7%, 5.7-6.4% prediabetes, ≥ 6.5% diabetes; target usually < 7%; Mr Dorji''s 10.3% ≈ average glucose about 250 mg/dl - poorly controlled for months, confirms long-standing diabetes", "marks": 1.5}, {"point": "Used for diagnosis, monitoring control (every 3-6 months) and risk of complications; affected by anaemia/ haemoglobinopathies", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-case1', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Newly diagnosed diabetes
Patient''s profile: Mr Dorji, 60 years old, accompanied by his wife, presents to the emergency department complaining of nausea and vomiting for two days and symptoms of confusion. His blood glucose is 795 mg/dl. Intravenous regular insulin is prescribed and he is admitted for further evaluation.
Scenario: Mr Dorji is newly diagnosed with diabetes. His haemoglobin A1c is 10.3%. He is slightly overweight; he is 5 feet 10 inches tall and weighs 70 kg. He reports no form of regular exercise. He does not follow a special diet at home; he eats whatever his wife puts in front of him. His wife says that for the past few months he has been very thirsty and has been going to the toilet several times a day, and now it is getting worse.

3. How would you explain to Mr Dorji and his wife, in lay terms, what diabetes is? (5 marks)', 'Using simple words and the local language, with the wife present: "The food we eat is broken down into sugar, called glucose, which goes into the blood. Our body uses this sugar for energy, like fuel. To get the sugar from the blood into the body''s cells, we need a hormone called insulin, made by an organ behind the stomach called the pancreas. Insulin works like a key that opens the door of the cells.
In diabetes, the body does not make enough insulin or cannot use it properly, so the sugar cannot enter the cells and builds up in the blood. That is why your blood sugar is very high. The extra sugar spills into the urine and pulls water with it, so you pass urine many times and feel very thirsty; your body also feels tired and weak because the cells are not getting their fuel. When the sugar becomes very high, as now, it can cause vomiting and confusion.
Diabetes cannot be cured, but it can be controlled very well with the right food, regular exercise, medicines or insulin, and regular blood sugar checks. Keeping the sugar under control protects your eyes, kidneys, nerves, feet and heart." Then check understanding by asking them to explain it back (teach-back), answer their questions and give simple written or picture material.', null, '[{"point": "Simple words: food is changed into sugar (glucose) that the body uses for energy; insulin, made by an organ behind the stomach (pancreas), is the ''key'' that lets sugar into the cells", "marks": 2}, {"point": "In diabetes the body makes too little insulin or cannot use it well, so sugar stays in the blood - high blood sugar; extra sugar passes into urine, taking water with it - thirst, frequent urination, tiredness", "marks": 2}, {"point": "It is lifelong but can be controlled with diet, exercise, medicines/ insulin and regular checks, preventing damage to eyes, kidneys, nerves, heart; involve the wife, check understanding (teach-back), local language", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-case1', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Newly diagnosed diabetes
Patient''s profile: Mr Dorji, 60 years old, accompanied by his wife, presents to the emergency department complaining of nausea and vomiting for two days and symptoms of confusion. His blood glucose is 795 mg/dl. Intravenous regular insulin is prescribed and he is admitted for further evaluation.
Scenario: Mr Dorji is newly diagnosed with diabetes. His haemoglobin A1c is 10.3%. He is slightly overweight; he is 5 feet 10 inches tall and weighs 70 kg. He reports no form of regular exercise. He does not follow a special diet at home; he eats whatever his wife puts in front of him. His wife says that for the past few months he has been very thirsty and has been going to the toilet several times a day, and now it is getting worse.

4. Explain the difference between type 1 diabetes and type 2 diabetes and who is at risk of getting each. Based on this understanding, which type of diabetes does Mr Dorji have? (15 marks)', 'Type 1 diabetes: an autoimmune disease in which the body''s immune system destroys the insulin-producing beta cells of the pancreas, so there is an absolute lack of insulin. It usually begins in childhood, adolescence or young adulthood (but can occur at any age), starts suddenly with marked thirst, polyuria and weight loss, and people are usually thin. Without insulin they quickly develop diabetic ketoacidosis, so insulin injections are needed for life. It is about 5-10% of all diabetes.
Who is at risk: people with a family history (parent or sibling with type 1) and genetic susceptibility (HLA types), those with other autoimmune diseases (thyroid disease, coeliac disease), and possibly after certain viral infections; it is not caused by lifestyle.
Type 2 diabetes: the body''s cells resist the action of insulin (insulin resistance) and the pancreas gradually cannot produce enough extra insulin (relative deficiency). It is the commonest type (about 90-95%), usually in adults over 40 (increasingly in younger people), develops slowly over months or years and may be found only on testing; ketoacidosis is uncommon, but very high glucose can cause the hyperosmolar hyperglycaemic state. It is managed with diet, exercise and weight control, oral medicines (e.g. metformin) and later insulin if needed.
Who is at risk: age over 45; overweight, especially abdominal (central) obesity; physical inactivity; unhealthy diet high in sugar, refined rice and fat; family history of diabetes; history of gestational diabetes or a baby over 4 kg; hypertension and high cholesterol; prediabetes; smoking and alcohol; South Asian ethnicity (risk at lower body weight).
Mr Dorji most likely has type 2 diabetes: he is 60 years old; symptoms developed gradually over several months (HbA1c 10.3% shows months of high glucose); he does no regular exercise and eats an unplanned diet. His presentation - extremely high glucose (795 mg/dl), vomiting (dehydration) and confusion - fits the hyperosmolar hyperglycaemic state typical of type 2 diabetes (to be confirmed with serum osmolality, ketones and blood gas). Note that although he is described as slightly overweight, his BMI is about 22 kg/m² (70 kg / 1.78 m²), which is normal; type 2 diabetes still occurs because of age, inactivity, diet and genetic risk. If there were ketoacidosis or doubt, C-peptide and islet autoantibodies would help exclude late-onset autoimmune (type 1/ LADA) diabetes.', null, '[{"point": "Type 1: autoimmune destruction of pancreatic beta cells - absolute insulin deficiency; usually children/ young adults (any age); rapid onset, thin, prone to DKA; insulin essential for life; about 5-10% of cases", "marks": 4}, {"point": "Type 2: insulin resistance with relative (progressive) insulin deficiency; usually adults over 40 (now younger); gradual onset, often obese, may be asymptomatic; prone to hyperosmolar state; managed with lifestyle, oral drugs, later insulin; about 90-95%", "marks": 4}, {"point": "Risk - type 1: family history/ genetic (HLA), autoimmune disease, possibly viral triggers; type 2: age > 45, overweight/ central obesity, physical inactivity, unhealthy diet, family history, gestational diabetes/ big baby, hypertension, dyslipidaemia, prediabetes, ethnicity (South Asian)", "marks": 3}, {"point": "Mr Dorji: type 2 - age 60, gradual onset over months, inactive, unhealthy diet; presenting with very high glucose (795 mg/dl) and confusion without mention of ketoacidosis suggests hyperosmolar hyperglycaemic state; note BMI ≈ 22 (normal) despite ''overweight''; confirm with ketones, C-peptide/ antibodies if doubt", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-case1', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Newly diagnosed diabetes
Patient''s profile: Mr Dorji, 60 years old, accompanied by his wife, presents to the emergency department complaining of nausea and vomiting for two days and symptoms of confusion. His blood glucose is 795 mg/dl. Intravenous regular insulin is prescribed and he is admitted for further evaluation.
Scenario: Mr Dorji is newly diagnosed with diabetes. His haemoglobin A1c is 10.3%. He is slightly overweight; he is 5 feet 10 inches tall and weighs 70 kg. He reports no form of regular exercise. He does not follow a special diet at home; he eats whatever his wife puts in front of him. His wife says that for the past few months he has been very thirsty and has been going to the toilet several times a day, and now it is getting worse.

5. What are the potential long-term complications of diabetes? (5 marks)', '1. Microvascular complications (damage to small blood vessels): diabetic retinopathy (and cataract, glaucoma) leading to loss of vision; diabetic nephropathy leading to protein in the urine, chronic kidney disease and kidney failure; diabetic neuropathy - peripheral (numbness, tingling, burning pain in the feet, loss of protective sensation) and autonomic (postural hypotension, gastroparesis, bladder problems, erectile dysfunction).
2. Macrovascular complications (atherosclerosis of large vessels): coronary heart disease and myocardial infarction, stroke, and peripheral arterial disease with leg pain, poor healing and gangrene; hypertension is common.
3. Others: diabetic foot ulcers and amputations (neuropathy + poor circulation + infection); increased infections (skin, urinary tract, tuberculosis, gum disease); skin changes; depression and reduced quality of life.', null, '[{"point": "Microvascular: retinopathy (blindness), nephropathy (chronic kidney disease), neuropathy (peripheral - numbness, foot ulcers; autonomic)", "marks": 2}, {"point": "Macrovascular: coronary heart disease/ myocardial infarction, stroke, peripheral arterial disease (gangrene, amputation); hypertension", "marks": 2}, {"point": "Others: diabetic foot, infections (skin, UTI, TB), cataract/ glaucoma, erectile dysfunction, gastroparesis, periodontal disease, depression", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-case1', 5, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Newly diagnosed diabetes
Patient''s profile: Mr Dorji, 60 years old, accompanied by his wife, presents to the emergency department complaining of nausea and vomiting for two days and symptoms of confusion. His blood glucose is 795 mg/dl. Intravenous regular insulin is prescribed and he is admitted for further evaluation.
Scenario: Mr Dorji is newly diagnosed with diabetes. His haemoglobin A1c is 10.3%. He is slightly overweight; he is 5 feet 10 inches tall and weighs 70 kg. He reports no form of regular exercise. He does not follow a special diet at home; he eats whatever his wife puts in front of him. His wife says that for the past few months he has been very thirsty and has been going to the toilet several times a day, and now it is getting worse.

6. List five nursing diagnoses appropriate to consider for Mr Dorji. (10 marks)', '1. Deficient fluid volume related to osmotic diuresis from hyperglycaemia and to vomiting, as evidenced by excessive thirst, frequent urination, nausea and vomiting, and confusion.
2. Risk for unstable blood glucose level related to newly diagnosed diabetes, insulin therapy (risk of hypoglycaemia during treatment) and lack of dietary control.
3. Acute confusion (and risk for injury) related to the hyperosmolar state and cerebral dehydration, as evidenced by confusion on admission.
4. Risk for electrolyte imbalance (especially hypokalaemia) related to osmotic diuresis, vomiting and insulin therapy shifting potassium into the cells.
5. Deficient knowledge about diabetes, diet, exercise, medication, glucose monitoring and complications, related to the new diagnosis, as evidenced by no special diet and no exercise.
Other acceptable diagnoses: sedentary lifestyle; ineffective health management; nausea; risk for infection; anxiety of patient and wife related to the new diagnosis and hospital admission.', null, '[{"point": "Deficient fluid volume related to osmotic diuresis (polyuria) and vomiting, evidenced by thirst, confusion", "marks": 2}, {"point": "Risk for unstable blood glucose level related to new diagnosis, insulin therapy and lack of knowledge/ diet", "marks": 2}, {"point": "Acute confusion/ risk for injury related to hyperosmolar state and dehydration", "marks": 2}, {"point": "Deficient knowledge regarding diabetes, diet, medication and self-care related to new diagnosis", "marks": 2}, {"point": "Imbalanced nutrition / sedentary lifestyle; ineffective health management; risk for electrolyte imbalance (potassium with insulin); nausea; risk for infection; anxiety (any one)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-case1', 6, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Newly diagnosed diabetes
Patient''s profile: Mr Dorji, 60 years old, accompanied by his wife, presents to the emergency department complaining of nausea and vomiting for two days and symptoms of confusion. His blood glucose is 795 mg/dl. Intravenous regular insulin is prescribed and he is admitted for further evaluation.
Scenario: Mr Dorji is newly diagnosed with diabetes. His haemoglobin A1c is 10.3%. He is slightly overweight; he is 5 feet 10 inches tall and weighs 70 kg. He reports no form of regular exercise. He does not follow a special diet at home; he eats whatever his wife puts in front of him. His wife says that for the past few months he has been very thirsty and has been going to the toilet several times a day, and now it is getting worse.

7. Discuss the dietary recommendations and lifestyle considerations for Mr Dorji. (5 marks)', 'Diet (teach Mr Dorji and especially his wife, who prepares the food; refer to a dietitian): eat three regular meals at fixed times and do not skip meals (to match insulin or tablets); use the plate method - half the plate non-starchy vegetables, a quarter whole grains or smaller portions of rice (red rice or mixed grains rather than large amounts of white rice), and a quarter protein (dal, beans, eggs, fish, lean meat); avoid sugar, sweets, sweetened tea and soft drinks; limit fried and fatty foods, butter and cheese-heavy dishes, and salt; take fruit in moderate portions; drink plenty of water; read labels where possible.
Lifestyle: be physically active - at least 150 minutes a week of moderate activity such as brisk walking for 30 minutes on most days, and avoid long periods of sitting (check glucose and carry a sweet in case of hypoglycaemia); maintain a healthy weight and waist size; stop smoking or chewing tobacco/ doma and limit alcohol (it can cause hypoglycaemia); take medicines or insulin exactly as prescribed and learn to check blood glucose; recognise and treat signs of low and high blood sugar; care for the feet daily; manage stress and sleep well; attend regular follow-up for HbA1c, blood pressure, cholesterol, eye, kidney and foot checks.', null, '[{"point": "Diet: regular meals at fixed times, no skipping (with insulin/ drugs); balanced plate - half vegetables, quarter whole grains (smaller portions of rice, prefer red rice/ whole grain), quarter protein (dal, beans, eggs, fish, lean meat); limit sugar, sweets, sweet drinks, fried/ fatty food, salt; fruit in moderation; plenty of water; involve wife (she cooks); refer to dietitian", "marks": 2.5}, {"point": "Lifestyle: at least 150 min/week moderate activity (30 min brisk walking 5 days), avoid long sitting; stop smoking/ doma, limit alcohol (hypoglycaemia); maintain healthy weight; take medicines as prescribed, self-monitor glucose, recognise hypo/ hyperglycaemia; foot care; regular check-ups (eyes, kidneys, BP, HbA1c), stress management", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-case1', 7, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Pulmonary tuberculosis
Patient''s profile: Mr Nado, 26 years old, from Trashigang, came to the outpatient department. He lives with his wife and one child. He complains of cough with purulent sputum, progressive fatigue, weight loss of 20 pounds in the last three months and night sweats. His PPD (purified protein derivative) test was positive 2 weeks ago. On assessment, the lungs are auscultated and reveal bronchial breath sounds and crackles, mostly in the left lung fields. In the right lung fields, the breath sounds are clear but diminished.
Scenario: Mr Nado is admitted to the medical ward with a provisional diagnosis of pulmonary tuberculosis. On admission his vital signs are: temperature 37.3 °C (99.2 °F), heart rate 89/minute in sinus rhythm, respiration 26/minute and SpO2 83%. He was given 2 litres of oxygen via nasal prongs. Sputum for culture and a chest X-ray were advised to confirm the diagnosis of tuberculosis.

1. What is tuberculosis, and what type of TB is Mr Nado suffering from? (2 marks)', 'Tuberculosis is a chronic infectious disease caused by Mycobacterium tuberculosis, an acid-fast bacillus. It spreads through the air when a person with infectious lung TB coughs or sneezes droplet nuclei that others inhale. It mainly affects the lungs (pulmonary TB) but can affect any organ (extrapulmonary TB - lymph nodes, pleura, spine, meninges).
Mr Nado has active pulmonary tuberculosis (probably a new case), mainly involving the left lung - productive cough, weight loss, night sweats and fatigue for three months, positive PPD, and bronchial breath sounds with crackles over the left lung. It is to be confirmed by sputum examination (GeneXpert/ smear) and chest X-ray.', null, '[{"point": "TB: infectious disease caused by Mycobacterium tuberculosis (acid-fast bacillus), spread through the air (droplet nuclei), mainly affecting the lungs but any organ", "marks": 1}, {"point": "Mr Nado: (active) pulmonary tuberculosis - probably a new case, mainly left lung (bronchial breath sounds, crackles); to be confirmed by sputum/ GeneXpert and X-ray", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-case2', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Pulmonary tuberculosis
Patient''s profile: Mr Nado, 26 years old, from Trashigang, came to the outpatient department. He lives with his wife and one child. He complains of cough with purulent sputum, progressive fatigue, weight loss of 20 pounds in the last three months and night sweats. His PPD (purified protein derivative) test was positive 2 weeks ago. On assessment, the lungs are auscultated and reveal bronchial breath sounds and crackles, mostly in the left lung fields. In the right lung fields, the breath sounds are clear but diminished.
Scenario: Mr Nado is admitted to the medical ward with a provisional diagnosis of pulmonary tuberculosis. On admission his vital signs are: temperature 37.3 °C (99.2 °F), heart rate 89/minute in sinus rhythm, respiration 26/minute and SpO2 83%. He was given 2 litres of oxygen via nasal prongs. Sputum for culture and a chest X-ray were advised to confirm the diagnosis of tuberculosis.

2. Sputum for AFB (acid-fast bacilli) has been ordered. When is the best time to collect the specimen? Can sputum that contains saliva be sent to the laboratory? (3 marks)', 'Best time: early morning, soon after waking and before eating or drinking, because secretions collect in the airways overnight and give the highest yield of bacilli. Usually two samples are collected: a spot sample when the patient is seen and an early-morning sample the next day (as the laboratory/ programme advises).
Saliva is not acceptable. A good specimen is thick, mucoid or purulent sputum (about 3-5 ml) coughed up from deep in the lungs. Saliva comes from the mouth, contains few or no bacilli and gives false-negative results, so the laboratory rejects it and a repeat sample is needed. The nurse should explain how to produce sputum: rinse the mouth with water (no toothpaste), take two or three deep breaths, cough strongly from the chest, and spit into a sterile, wide-mouthed, labelled, leak-proof container, in the open air or a well-ventilated area away from others; close the lid tightly and send it promptly.', null, '[{"point": "Best time: early morning on waking, before eating/ drinking (secretions pooled overnight); spot sample at the visit plus early morning sample (2 samples)", "marks": 1.5}, {"point": "Saliva is not acceptable - sputum must be thick mucopurulent material coughed up from deep in the lungs (after rinsing the mouth with water, deep breaths, strong cough); salivary specimen gives false negatives - rejected/ repeat; collect in a sterile, labelled, leak-proof container, in open air/ ventilated area", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-case2', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Pulmonary tuberculosis
Patient''s profile: Mr Nado, 26 years old, from Trashigang, came to the outpatient department. He lives with his wife and one child. He complains of cough with purulent sputum, progressive fatigue, weight loss of 20 pounds in the last three months and night sweats. His PPD (purified protein derivative) test was positive 2 weeks ago. On assessment, the lungs are auscultated and reveal bronchial breath sounds and crackles, mostly in the left lung fields. In the right lung fields, the breath sounds are clear but diminished.
Scenario: Mr Nado is admitted to the medical ward with a provisional diagnosis of pulmonary tuberculosis. On admission his vital signs are: temperature 37.3 °C (99.2 °F), heart rate 89/minute in sinus rhythm, respiration 26/minute and SpO2 83%. He was given 2 litres of oxygen via nasal prongs. Sputum for culture and a chest X-ray were advised to confirm the diagnosis of tuberculosis.

3. In what kind of isolation must this patient be placed, and why? (5 marks)', 'Mr Nado should be placed in airborne isolation (airborne precautions in addition to standard precautions).
Why: pulmonary TB spreads through the air. When he coughs, tiny droplet nuclei (1-5 µm) containing bacilli are released; they stay suspended in the air for hours, move with air currents and are inhaled deep into the alveoli of other people. With a productive cough and extensive lung signs he is likely to be infectious to other patients, staff and visitors.
How: a single room - ideally an airborne infection isolation room with negative pressure and at least 6-12 air changes per hour, or otherwise a well-ventilated single room with windows open and the door closed, away from vulnerable patients (HIV, children); staff wear fitted N95 (or FFP2) respirators when entering; the patient wears a surgical mask when outside the room or when others are present and follows cough etiquette (cover the mouth, use tissues, dispose of sputum safely); visitors and movement are limited.
Duration: until he is no longer infectious - usually after about two weeks of effective treatment with clinical improvement and smear conversion (or until TB is ruled out).', null, '[{"point": "Airborne isolation (airborne precautions) in addition to standard precautions", "marks": 1}, {"point": "Why: TB spreads by airborne droplet nuclei (1-5 µm) that stay suspended in air for long periods and reach the alveoli; he has probable infectious cavitary/ smear-positive pulmonary TB with cough", "marks": 1.5}, {"point": "How: single room (airborne infection isolation/ negative pressure, at least 6-12 air changes per hour, or well-ventilated room with windows open, door closed); staff wear fitted N95 respirators; patient wears surgical mask when outside room/ with visitors, cough etiquette; limit visitors and transport", "marks": 1.5}, {"point": "Duration: until no longer infectious - usually after about 2 weeks of effective treatment with clinical improvement and negative/ converting sputum smears, or TB excluded", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-case2', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Pulmonary tuberculosis
Patient''s profile: Mr Nado, 26 years old, from Trashigang, came to the outpatient department. He lives with his wife and one child. He complains of cough with purulent sputum, progressive fatigue, weight loss of 20 pounds in the last three months and night sweats. His PPD (purified protein derivative) test was positive 2 weeks ago. On assessment, the lungs are auscultated and reveal bronchial breath sounds and crackles, mostly in the left lung fields. In the right lung fields, the breath sounds are clear but diminished.
Scenario: Mr Nado is admitted to the medical ward with a provisional diagnosis of pulmonary tuberculosis. On admission his vital signs are: temperature 37.3 °C (99.2 °F), heart rate 89/minute in sinus rhythm, respiration 26/minute and SpO2 83%. He was given 2 litres of oxygen via nasal prongs. Sputum for culture and a chest X-ray were advised to confirm the diagnosis of tuberculosis.

4. Is pulmonary tuberculosis contagious? How can you prevent the spread of tuberculosis infection in the community? Do his child and wife require prophylaxis? (10 marks)', 'Yes. Pulmonary tuberculosis is contagious, especially when the sputum contains bacilli and the patient is coughing. It spreads through the air by droplet nuclei; an untreated infectious patient can infect about 10-15 people a year, mostly close contacts. Infectiousness falls quickly once effective treatment starts.
Preventing spread in the community:
1. Early detection: anyone with a cough of more than two weeks, fever, night sweats or weight loss should be tested (sputum, GeneXpert); trace and screen contacts.
2. Prompt, complete treatment of every case with directly observed treatment, so that patients become non-infectious and drug resistance is prevented.
3. Cough etiquette and infection control: cover the mouth when coughing, wear a mask in the early weeks, spit into a closed container and dispose of sputum safely (burn or bury, or disinfect).
4. Good ventilation and sunlight in homes, schools, buses and health facilities; avoid overcrowding.
5. BCG vaccination of newborns (protects young children against severe forms such as TB meningitis).
6. Health education to reduce stigma and encourage testing and adherence; good nutrition; HIV testing; avoiding smoking and alcohol abuse; control of diabetes.
Prophylaxis for the wife and child: both are household contacts and must first be screened (symptoms, examination, chest X-ray or other tests) to rule out active TB - anyone with active TB needs full treatment, not prophylaxis. The child, especially if under 5 years, should receive TB preventive treatment once active TB is excluded (for example isoniazid daily for 6 months, or a shorter rifamycin-based regimen such as 3HP or 3HR, according to the national guideline), and BCG status should be checked. WHO also recommends that preventive treatment may be given to adult household contacts such as his wife after active TB is excluded (it is essential if she is HIV-positive); in any case she should be followed up and taught to report symptoms early.', null, '[{"point": "Yes - pulmonary TB (especially smear-positive, with cough) is contagious through the air; one untreated patient may infect 10-15 people a year; becomes non-infectious soon after effective treatment", "marks": 2}, {"point": "Prevention in community: early case finding and diagnosis (cough > 2 weeks), prompt complete treatment with DOT; cough etiquette, masks, sputum disposal; ventilation and sunlight in homes/ public places; BCG at birth; contact tracing and screening; health education to reduce stigma; nutrition, HIV testing, avoid smoking/ alcohol", "marks": 4}, {"point": "Contacts: wife and child are household contacts - screen both (symptoms, examination, X-ray/ tests) to exclude active TB; if active TB, treat fully", "marks": 1.5}, {"point": "Child (under 5 especially): TB preventive treatment after active TB excluded (e.g. isoniazid 6 months or 3HP/ 3HR as per national guideline); wife: preventive treatment may be given after excluding active TB (WHO recommends for household contacts; essential if HIV-positive), otherwise follow-up and report symptoms", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-case2', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Pulmonary tuberculosis
Patient''s profile: Mr Nado, 26 years old, from Trashigang, came to the outpatient department. He lives with his wife and one child. He complains of cough with purulent sputum, progressive fatigue, weight loss of 20 pounds in the last three months and night sweats. His PPD (purified protein derivative) test was positive 2 weeks ago. On assessment, the lungs are auscultated and reveal bronchial breath sounds and crackles, mostly in the left lung fields. In the right lung fields, the breath sounds are clear but diminished.
Scenario: Mr Nado is admitted to the medical ward with a provisional diagnosis of pulmonary tuberculosis. On admission his vital signs are: temperature 37.3 °C (99.2 °F), heart rate 89/minute in sinus rhythm, respiration 26/minute and SpO2 83%. He was given 2 litres of oxygen via nasal prongs. Sputum for culture and a chest X-ray were advised to confirm the diagnosis of tuberculosis.

5. What category of drugs will be used to treat this patient''s tuberculosis? (5 marks)', 'Mr Nado is a new patient with pulmonary TB, so he will be treated with the first-line anti-tuberculosis drugs - the new-patient regimen (called ''Category I'' under the older WHO DOTS classification used in 2015):
- Intensive phase: 2 months of isoniazid (H), rifampicin (R), pyrazinamide (Z) and ethambutol (E) daily.
- Continuation phase: 4 months of isoniazid and rifampicin daily.
This is written 2HRZE/4HR, given as weight-based fixed-dose combination tablets under directly observed treatment. If testing (e.g. GeneXpert) shows rifampicin resistance, he would instead receive a drug-resistant (MDR/RR-TB) regimen with second-line drugs. Pyridoxine is often given with isoniazid to prevent neuropathy, and he is monitored for side effects (hepatitis, orange-red urine with rifampicin, visual problems with ethambutol, joint pain with pyrazinamide).', null, '[{"point": "First-line anti-TB drugs for a new patient (formerly ''Category I'' under DOTS): isoniazid (H), rifampicin (R), pyrazinamide (Z), ethambutol (E)", "marks": 2}, {"point": "Regimen 2HRZE/4HR: intensive phase 2 months HRZE, continuation phase 4 months HR, daily fixed-dose combinations by weight, under DOT", "marks": 2}, {"point": "If rifampicin resistance (GeneXpert) - drug-resistant TB regimen (second-line drugs); give pyridoxine with isoniazid; monitor side effects (hepatitis, red urine, vision with ethambutol)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-case2', 5, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Pulmonary tuberculosis
Patient''s profile: Mr Nado, 26 years old, from Trashigang, came to the outpatient department. He lives with his wife and one child. He complains of cough with purulent sputum, progressive fatigue, weight loss of 20 pounds in the last three months and night sweats. His PPD (purified protein derivative) test was positive 2 weeks ago. On assessment, the lungs are auscultated and reveal bronchial breath sounds and crackles, mostly in the left lung fields. In the right lung fields, the breath sounds are clear but diminished.
Scenario: Mr Nado is admitted to the medical ward with a provisional diagnosis of pulmonary tuberculosis. On admission his vital signs are: temperature 37.3 °C (99.2 °F), heart rate 89/minute in sinus rhythm, respiration 26/minute and SpO2 83%. He was given 2 litres of oxygen via nasal prongs. Sputum for culture and a chest X-ray were advised to confirm the diagnosis of tuberculosis.

6. What is DOT (directly observed therapy)? Discuss a discharge plan for Mr Nado. (10 marks)', 'DOT (directly observed therapy/ treatment): a trained health worker, or a trained treatment supporter such as a community volunteer or family member, watches the patient swallow every dose of anti-TB medicine and records it on the treatment card, for the whole course. It ensures adherence, cures the patient, prevents relapse and the development of drug-resistant TB, and is a key element of the WHO DOTS strategy. (Video-observed treatment is a newer option.)
Discharge plan for Mr Nado:
1. Medication: explain each drug, the dose and timing (daily, on an empty stomach or as advised), that treatment lasts at least 6 months and must not be stopped or skipped even when he feels well; arrange DOT at the health facility nearest his home in Trashigang and hand over the treatment card and referral; explain side effects to report at once (yellow eyes, persistent vomiting, rash, blurred vision or colour-vision change, numbness, hearing loss) and that orange-red urine is harmless.
2. Infection control at home: cover mouth and nose when coughing, wear a mask in the first weeks, sleep in a separate well-ventilated room if possible until no longer infectious, open windows, dispose of sputum safely; avoid crowded places early in treatment.
3. Contacts: bring his wife and child for screening and preventive treatment as advised.
4. Follow-up: attend clinic visits and sputum examinations (at the end of the intensive phase and later as scheduled) and weight checks; HIV testing and counselling if not done.
5. Healthy living: nutritious diet with enough protein and calories to regain weight, adequate rest with gradual return to activity and work, no smoking, alcohol or doma; manage stress.
6. Psychosocial support: counselling to reduce stigma, information for family and employer, and contact with the local health worker for support.', null, '[{"point": "DOT: a trained health worker or treatment supporter (or family/ community volunteer) watches the patient swallow every dose and records it, throughout treatment; ensures adherence, cure, prevents resistance and relapse; part of the DOTS strategy", "marks": 3}, {"point": "Discharge - medication: name, dose, timing, full 6 months even if feeling better, never stop/ skip; DOT centre near home (Trashigang), treatment card; side effects to report (jaundice, vomiting, rash, vision change, numbness), red urine is harmless", "marks": 3}, {"point": "Infection control at home: cough etiquette, mask in the first weeks, ventilated room, sleep separately initially, sputum disposal; contacts (wife, child) screened and preventive treatment", "marks": 2}, {"point": "Follow-up and health: sputum tests at end of month 2, 5, 6; clinic visits; nutritious diet, rest, gradual activity, no smoking/ alcohol; HIV test; support for stigma/ work; referral to community health worker", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-case2', 6, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Pulmonary tuberculosis
Patient''s profile: Mr Nado, 26 years old, from Trashigang, came to the outpatient department. He lives with his wife and one child. He complains of cough with purulent sputum, progressive fatigue, weight loss of 20 pounds in the last three months and night sweats. His PPD (purified protein derivative) test was positive 2 weeks ago. On assessment, the lungs are auscultated and reveal bronchial breath sounds and crackles, mostly in the left lung fields. In the right lung fields, the breath sounds are clear but diminished.
Scenario: Mr Nado is admitted to the medical ward with a provisional diagnosis of pulmonary tuberculosis. On admission his vital signs are: temperature 37.3 °C (99.2 °F), heart rate 89/minute in sinus rhythm, respiration 26/minute and SpO2 83%. He was given 2 litres of oxygen via nasal prongs. Sputum for culture and a chest X-ray were advised to confirm the diagnosis of tuberculosis.

7. List five applicable nursing diagnoses for this patient. (5 marks)', '1. Impaired gas exchange related to destruction of lung tissue and secretions, as evidenced by SpO2 83%, respiration 26/minute and the need for oxygen.
2. Ineffective airway clearance related to thick purulent secretions and weakness, as evidenced by productive cough and crackles.
3. Imbalanced nutrition: less than body requirements related to anorexia, fatigue and increased metabolic demands, as evidenced by a weight loss of 20 pounds in three months.
4. Risk for infection (spread to others) related to airborne transmission of M. tuberculosis to his family, other patients and staff.
5. Fatigue/ activity intolerance related to chronic infection, hypoxia and poor nutrition.
Others: deficient knowledge about TB, treatment and prevention; risk for ineffective health management (non-adherence to a long treatment); anxiety and social isolation related to the diagnosis, stigma and isolation.', null, '[{"point": "Impaired gas exchange related to lung tissue damage/ secretions, evidenced by SpO2 83%, RR 26", "marks": 1}, {"point": "Ineffective airway clearance related to purulent secretions and fatigue", "marks": 1}, {"point": "Imbalanced nutrition: less than body requirements related to anorexia/ increased metabolism, evidenced by weight loss of 20 pounds", "marks": 1}, {"point": "Risk for spread of infection (to family/ others) related to airborne transmission", "marks": 1}, {"point": "Fatigue/ activity intolerance; deficient knowledge about disease and treatment; risk for non-adherence; anxiety/ social isolation (any one)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-case2', 7, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Pulmonary tuberculosis
Patient''s profile: Mr Nado, 26 years old, from Trashigang, came to the outpatient department. He lives with his wife and one child. He complains of cough with purulent sputum, progressive fatigue, weight loss of 20 pounds in the last three months and night sweats. His PPD (purified protein derivative) test was positive 2 weeks ago. On assessment, the lungs are auscultated and reveal bronchial breath sounds and crackles, mostly in the left lung fields. In the right lung fields, the breath sounds are clear but diminished.
Scenario: Mr Nado is admitted to the medical ward with a provisional diagnosis of pulmonary tuberculosis. On admission his vital signs are: temperature 37.3 °C (99.2 °F), heart rate 89/minute in sinus rhythm, respiration 26/minute and SpO2 83%. He was given 2 litres of oxygen via nasal prongs. Sputum for culture and a chest X-ray were advised to confirm the diagnosis of tuberculosis.

8. Develop a nursing care plan for Mr Nado. (10 marks)', 'Assessment: subjective - productive cough with purulent sputum, fatigue, night sweats, loss of 20 pounds in three months; objective - RR 26/minute, SpO2 83% on room air, HR 89, temperature 37.3 °C, bronchial breath sounds and crackles in the left lung, diminished breath sounds on the right, positive PPD.
1. Nursing diagnosis: impaired gas exchange related to lung tissue damage and secretions, as evidenced by SpO2 83% and RR 26/minute.
Goal: SpO2 92-94% or above and RR 12-20/minute within 24-48 hours, with no signs of respiratory distress.
Interventions (rationale): position in semi- or high Fowler''s (improves lung expansion); give oxygen by nasal prongs as prescribed and titrate to target SpO2 (corrects hypoxaemia); monitor RR, SpO2, HR, colour and level of consciousness every 1-4 hours (early detection of deterioration); teach deep breathing and pursed-lip breathing (improves ventilation); cluster care and allow rest (reduces oxygen demand).
Evaluation: SpO2 and RR within the goal; patient breathing comfortably.
2. Nursing diagnosis: ineffective airway clearance related to thick purulent secretions.
Goal: patient coughs up secretions effectively and the chest becomes clearer.
Interventions: encourage 2-3 litres of fluid a day unless restricted (thins secretions); teach effective coughing and give a sputum cup with lid; collect sputum specimens correctly; give anti-TB drugs on time under direct observation (treats the cause).
Evaluation: easier expectoration, fewer crackles.
3. Nursing diagnosis: risk for spread of infection related to airborne transmission.
Goal: no transmission to others; patient demonstrates cough etiquette.
Interventions: airborne isolation room with good ventilation; staff wear N95 respirators; patient wears a surgical mask outside the room; teach covering coughs and safe sputum disposal; limit visitors; arrange contact screening of wife and child.
Evaluation: precautions followed; contacts screened.
4. Nursing diagnosis: imbalanced nutrition, less than body requirements, and fatigue.
Goal: patient eats at least 75% of meals and begins to regain weight; tolerates gradual activity.
Interventions: high-calorie, high-protein diet in small frequent meals, with the dietitian; oral hygiene before meals; weigh weekly; plan rest periods and gradually increase activity.
Evaluation: improving appetite and weight, less fatigue.
5. Nursing diagnosis: deficient knowledge about TB and its treatment.
Goal: patient and wife explain the disease, the 6-month treatment, side effects and prevention before discharge.
Interventions: health teaching in simple language with leaflets; explain DOT, side effects and the importance of completing treatment; involve the family; use teach-back.
Evaluation: patient states the treatment plan correctly and agrees to DOT.', null, '[{"point": "Format: assessment (subjective/ objective data) - nursing diagnosis - goal/ expected outcome (measurable) - interventions with rationale - evaluation", "marks": 2}, {"point": "Impaired gas exchange: goal SpO2 ≥ 92-94%, RR 12-20 within 24-48 h; interventions - semi-/ high Fowler''s position, oxygen as prescribed and titrated, monitor vitals/ SpO2, deep breathing, conserve energy; evaluate", "marks": 2.5}, {"point": "Airway clearance and infection spread: fluids 2-3 L/day, effective coughing, sputum collection; airborne isolation, N95, patient mask, give anti-TB drugs under DOT, teaching cough etiquette", "marks": 2.5}, {"point": "Nutrition/ fatigue/ knowledge: high-calorie high-protein diet, small frequent meals, weigh weekly, rest periods; teaching about disease, drugs, side effects, adherence; evaluate weight gain, understanding, no secondary cases", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Nursing", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2015-case2', 8, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The hepatic portal vein carries blood to the liver from the', null, 'The hepatic portal vein, formed by the superior mesenteric and splenic veins, carries nutrient-rich, deoxygenated blood from the stomach, intestines, spleen and pancreas to the liver. The liver receives oxygenated blood from the hepatic artery, a branch of the coeliac trunk.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'lungs', false, 1), ('B', 'stomach, intestines, spleen and pancreas', true, 2), ('C', 'kidneys', false, 3), ('D', 'heart', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When cleaning a clean, closed linear surgical incision during a sterile dressing change, the nurse should', null, 'Cleaning moves from the least contaminated area (the incision) to the more contaminated surrounding skin, top to bottom, with one stroke per swab, so that microorganisms are not carried back into the wound.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'clean from the incision line outwards, using a new swab for each stroke', true, 1), ('B', 'clean in circles starting from the outer edge of the wound', false, 2), ('C', 'clean from the surrounding skin towards the incision line', false, 3), ('D', 'clean back and forth along the incision with the same swab', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
commit;

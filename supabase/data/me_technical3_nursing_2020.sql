-- ME Paper III (Technical, Nursing): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'nursing', 'Nursing' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'nursing') is null then raise exception 'unknown specialisation nursing'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The primary treatment for Type I diabetes is', null, 'Type 1 diabetes is absolute insulin deficiency (beta-cell destruction), so insulin replacement is the primary treatment; diet and exercise support it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Exercise and active life style', false, 1), ('B', 'Oral Diabetes Medication therapy', false, 2), ('C', 'Insulin replacement therapy', true, 3), ('D', 'Dietary modification', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All are examples of primary prevention of diseases EXCEPT', null, 'Screening (e.g. for hypertension) finds disease early - secondary prevention. Counselling, weight control and exercise prevent disease - primary prevention.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nutritional counselling', false, 1), ('B', 'Hypertension screening', true, 2), ('C', 'Maintaining weight', false, 3), ('D', 'Regular exercise program', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common symptoms of Covid-19 are', null, 'WHO lists fever, dry cough and tiredness as the most common COVID-19 symptoms.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'fever, dry cough and diarrhea.', false, 1), ('B', 'fever, shortness of breath and headache.', false, 2), ('C', 'fever, productive cough and chest pain.', false, 3), ('D', 'fever, dry cough and tiredness.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse who is taking care of infants undergoing phototherapy treatment needs to observe all EXCEPT', null, 'Eye patches, temperature (hyperthermia) and hydration are watched all the time; serum bilirubin is checked every 12-24 hours as ordered, not every half hour.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hyperthermia', false, 1), ('B', 'Dehydration', false, 2), ('C', 'Eye patches are in place', false, 3), ('D', 'Monitor serum bilirubin every half an hour', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The neurovascular checks a nurse must perform for the patient with a fracture injury to identify “compartment syndrome” are', null, 'Neurovascular checks (the Ps): colour, pain (out of proportion, on passive stretch), temperature, pulses, sensation (and movement).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'pain, pulses, drowsiness, lethargy and disorientation.', false, 1), ('B', 'colour, pain, temperature, pulses and sensation.', true, 2), ('C', 'colour, temperature, pulses and disorientation', false, 3), ('D', 'drowsiness, disorientation, pulses and headache.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'BCG vaccine which is primarily used against tuberculosis is', null, 'BCG is a live attenuated strain of Mycobacterium bovis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'immunoglobulin', false, 1), ('B', 'toxoid', false, 2), ('C', 'live attenuated vaccine', true, 3), ('D', 'killed vaccine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nursing diagnosis which is the second step of nursing process is very important during patient care because it', null, 'A nursing diagnosis is a clinical judgement drawing conclusions about the patient''s specific needs/ problems, which guide the plan.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'draws conclusion regarding patient’s specific needs.', true, 1), ('B', 'is a tool to communicate with the patient and the family.', false, 2), ('C', 'helps in documentation of nursing process.', false, 3), ('D', 'is required by Law.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In nursing process, the purpose of planning is to', null, 'Planning sets priorities, goals/ expected outcomes and chooses interventions; diagnosis, implementation and evaluation are other steps.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'formulate nursing diagnoses.', false, 1), ('B', 'carry out selected nursing interventions.', false, 2), ('C', 'determine if interventions were effective and efficient.', false, 3), ('D', 'formulate goals/objectives.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The “Glasgow Coma Scale”, which is used to assess the level of consciousness of the patient, evaluates which of the following three areas?', null, 'The GCS scores eye opening (4), verbal response (5) and best motor response (6).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above.', false, 1), ('B', 'Eye opening, verbal response, and best motor response.', true, 2), ('C', 'Verbal response, best motor response, and orientation to time and place.', false, 3), ('D', 'Eye opening, orientation to time and place, and best motor response.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The only IV fluid that can be administered with blood is', null, 'Only 0.9% normal saline is given with blood; dextrose causes haemolysis and Ringer''s lactate (calcium) can cause clotting.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lactated Ringer’s Solutions', false, 1), ('B', 'Normal Saline', true, 2), ('C', 'None of the above', false, 3), ('D', 'Dextrose Solutions', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most important nursing rationale for measuring and recording of accurate intake and output is to', null, 'Accurate intake and output records are kept mainly to estimate fluid balance.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'monitor cardiac load.', false, 1), ('B', 'monitor nutritional balance.', false, 2), ('C', 'restrict fluid intake.', false, 3), ('D', 'estimate fluid balance.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following actions should a nurse implement for a patient scheduled for magnetic resonance imaging (MRI)?', null, 'MRI uses a strong magnet: all metal objects (jewellery, pins, some implants) must be removed and implants checked.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Remove all metal-containing objects from the patient.', true, 1), ('B', 'Keep the patient NPO (nothing by mouth) for 6 hours before the test.', false, 2), ('C', 'Instruct the patient in inhalation techniques for the administration of the radioisotope.', false, 3), ('D', 'Shave the groin for insertion of a femoral catheter.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The laboratory test that will be ordered for a patient with hypoxia is', null, 'Arterial blood gas analysis measures PaO2, PaCO2 and pH - the test for hypoxia (with pulse oximetry).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hormone analysis', false, 1), ('B', 'Arterial blood gas analysis (ABG)', true, 2), ('C', 'Sputum analysis', false, 3), ('D', 'Hematocrit', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common contributing factor for pressure ulcer formation is', null, 'Pressure ulcers are caused mainly by sustained high pressure (loading) on tissue over a bony prominence; malnutrition only adds to the risk.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chronic wound', false, 1), ('B', 'Intracranial pressure', false, 2), ('C', 'Malnutrition', false, 3), ('D', 'High loading pressure', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse is caring for a patient who just returned from the recovery room after undergoing abdominal surgery. The nurse should monitor for which early sign of hypovolemic shock?', null, 'A rising pulse (tachycardia) is an early compensatory sign of hypovolaemia; blood pressure falls later.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Increased depth of respiration', false, 1), ('B', 'Sleepiness', false, 2), ('C', 'Increased pulse rate', true, 3), ('D', 'Increased orientation to surroundings', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse working in emergency department is assigned to triage patients. The nurse should assign priority to which patient?', null, 'Chest pain may be an acute coronary syndrome - life-threatening, so it is seen first.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A patient who twisted his ankle when playing football and requesting medication for pain.', false, 1), ('B', 'A patient complaining of muscle aches, a headache, and history of seizures.', false, 2), ('C', 'A patient with a minor laceration on the index finger sustained while cutting vegetables.', false, 3), ('D', 'A patient with chest pain.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient who experienced a myocardial infarction is being monitored via cardiac monitor. The nurse noted a sudden onset of this cardiac rhythm on the monitor (refer to figure). Which is the immediate nursing implementation that must be undertaken?', null, 'The strip shows a chaotic ventricular rhythm (ventricular fibrillation/ pulseless polymorphic VT) after an MI: confirm no response/ no pulse, call for help and start CPR at once, with defibrillation as soon as possible.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), '/papers/me/tech3-nursing-2020-ecg.png')
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Continues to monitor the patient and then contact the doctor.', false, 1), ('B', 'Takes the patient’s blood pressure.', false, 2), ('C', 'Initiates cardiopulmonary resuscitation (CPR).', true, 3), ('D', 'Places a nitroglycerin tablet under the patient’s tongue.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient with hypokalemia is prescribed intravenous potassium chloride (KCl). All of the following statements regarding administration of IV KCl are correct EXCEPT', null, 'IV potassium chloride is never given as a bolus or IV push (can cause cardiac arrest); it is diluted and infused slowly with a pump.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Prepare for a bolus administration.', true, 1), ('B', 'Monitor urine output.', false, 2), ('C', 'Monitor IV site for infiltration or phlebitis.', false, 3), ('D', 'Ensure the preparation is labeled.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the immediate action a nurse must perform when there is a presence of umbilical cord protruding from the vagina during delivery process?', null, 'With a prolapsed cord the nurse relieves pressure on the cord at once - Trendelenburg (or knee-chest) position and lifting the presenting part - and calls for help; never push the cord back.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Place the patient in Trendelenburg position.', true, 1), ('B', 'Gently push the cord into the vagina.', false, 2), ('C', 'Call the delivery room to notify the staff that the patient will be transported immediately.', false, 3), ('D', 'Inform the doctor on call.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following statements is INCORRECT about heart rate?', null, 'Resting heart rate does not rise with old age (maximum heart rate falls); pain, haemorrhage and low blood pressure raise the heart rate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pain increases heart rate', false, 1), ('B', 'Heart rate increases with old age', true, 2), ('C', 'Hemorrhages increase heart rate', false, 3), ('D', 'When blood pressure is low, heart rate is usually increased', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse is caring for a patient with liver cirrhosis. To minimize the effects of the disorder, the nurse recommended a diet that is high in thiamine. Which food from the list should the nurse encourage the patient to take?', null, 'Legumes (beans, lentils, peas) are a good source of thiamine (vitamin B1), with pork and whole grains; milk, chicken and broccoli have little.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Milk', false, 1), ('B', 'Legumes', true, 2), ('C', 'Chicken', false, 3), ('D', 'Broccoli', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The process of tapping the patient’s skin to assess underlying structures and to determine the presence of vibration is', null, 'Percussion is tapping the skin to make vibrations and sounds that show the size, density and position of underlying structures.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Percussion', true, 1), ('B', 'Inspection', false, 2), ('C', 'Palpation', false, 3), ('D', 'Auscultation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A doctor orders 1000 mL of normal saline (NS) to be infused over 12 hours. The drop factor is 15 drops/mL. At what drop per minute should the nurse set the flow rate? Record your answer to the nearest whole number', null, '1000 mL x 15 drops/mL / (12 x 60) min = 15000 / 720 = 20.8, about 21 drops/min.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '21', true, 1), ('B', '26', false, 2), ('C', '29', false, 3), ('D', '15', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse admits a child with pyloric stenosis in the ward. On assessment, which symptom would the nurse expect to ask the parent about the child’s condition?', null, 'Pyloric stenosis causes non-bilious projectile vomiting after feeds (with dehydration and less urine).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vomiting large amounts of bile', false, 1), ('B', 'Increased urine output', false, 2), ('C', 'Projectile vomiting', true, 3), ('D', 'Watery diarrhea', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which sign is indicative of infection when the nurse is assessing the casted extremity of a patient?', null, 'A warm ''hot spot'' on the cast suggests infection underneath; oedema, weak pulse, coolness and pallor point to impaired circulation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Diminished distal pulse', false, 1), ('B', 'Coolness and pallor of the extremity', false, 2), ('C', 'Presence of a “hot spot” on the cast', true, 3), ('D', 'Dependent edema', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Consent is the voluntary authorization by a patient or the patient’s family who is a legally recognized representative to do something to the patient. It is based on the mutual consent of all parties involved, and the key to true and valid consent is patient comprehension. Consent may be given orally or in writing.

a) Why is obtaining consent from patient or family important before starting any medical procedures? (2 marks)', 'a) Consent is important because it respects the patient''s right to make decisions about his or her own body (autonomy); because doing a procedure without valid consent is legally assault or battery and exposes the nurse, doctor and hospital to legal action; because it ensures the patient knows the risks, benefits and alternatives before agreeing (an ethical duty); and because an informed patient trusts the team and cooperates better.', null, '[{"point": "Any two (1 each): respects the patient''s autonomy/ right to decide; legal protection - a procedure without consent can be assault/ battery; ethical requirement - patient understands risks, benefits, alternatives; builds trust and cooperation", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2020-s1', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Consent is the voluntary authorization by a patient or the patient’s family who is a legally recognized representative to do something to the patient. It is based on the mutual consent of all parties involved, and the key to true and valid consent is patient comprehension. Consent may be given orally or in writing.

b) To ensure that a patient or family has given an informed consent, what are some of the points that the nurse should be very clear of before the party signs the consent form? (3 marks)', 'b) Before the form is signed the nurse should be clear that: the doctor (the person doing the procedure) has explained the nature and purpose of the procedure, its risks, expected benefits, alternatives and the risk of refusing; the patient or family has understood the explanation, in a language they understand (an interpreter is used if needed) and their questions have been answered; the consent is given voluntarily, without force or pressure; the patient is competent to consent - an adult of sound mind and not under the effect of sedatives, opioids or alcohol - or, for a minor or an incapable patient, the legally recognised representative signs; the patient knows that consent can be withdrawn at any time; the form names the correct patient, procedure and site; and the nurse witnesses the signature (confirming identity and voluntariness) and documents it. If the patient seems not to understand, the nurse tells the doctor before the procedure.', null, '[{"point": "Any six (0.5 each): the doctor has explained the procedure, its purpose, risks, benefits and alternatives (and the risk of refusing); patient/ family understood (in their own language, interpreter if needed); consent is voluntary - no pressure; patient is competent/ an adult (or the legal guardian signs for a minor/ incapable patient); not sedated/ under drugs; patient knows he can withdraw at any time; questions answered; correct procedure, site and patient on the form; nurse witnesses the signature and documents", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2020-s1', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are the common causes of nursing negligence? What are the nursing interventions that will prevent nurses from legal implications?', 'Negligence is failure to give the care that a reasonably careful nurse would give in the same situation, causing harm to the patient. Common causes are: medication errors (wrong drug, dose, route, time or patient); failure to assess, monitor and report changes in the patient''s condition; not following standards, protocols or orders; poor, late or false documentation; patient falls and injuries (side rails left down, no fall-risk assessment); burns from hot packs, retained swabs, wrong-site procedures; breaks in infection control; using faulty equipment or equipment without training; poor communication and handover; and working beyond one''s scope of practice.
Nurses can protect themselves and their patients by: knowing and following their scope of practice, hospital policies and nursing standards; following the rights of medication administration and double-checking high-alert drugs; documenting care accurately, promptly and honestly; making sure informed consent is obtained; communicating clearly with patients, families and the team, with a proper handover; reporting changes in condition and incidents promptly and following them up; using safety measures (identification bands, side rails, fall and pressure-area risk assessment); questioning unclear or wrong orders; keeping skills up to date through continuing education; respecting patients'' rights and confidentiality; and keeping their registration valid.', null, '[{"point": "Causes (any five, 0.5 each): medication errors (wrong drug, dose, patient, route, time); failure to monitor/ assess and report changes; failure to follow standards/ protocols and doctor''s orders; poor or missing documentation; patient falls/ injury; burns, wrong-site procedures, retained swabs; infection control lapses; equipment misuse; failure to communicate/ hand over; acting beyond scope of practice", "marks": 2.5}, {"point": "Prevention (any five, 0.5 each): know and follow the scope of practice, policies and standards; the rights of medication administration and double checks; accurate, timely documentation; informed consent; good communication with patients and team, clear handover; report changes and incidents promptly; safety measures (side rails, fall-risk checks, identification bands); continuing education and competence; question unclear orders; respect confidentiality and patients'' rights; professional indemnity/ registration", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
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
  values ('ME', 'short_answer', 'Mr Dorji, a diabetic patient on treatment, complains of dizziness, profuse sweating, tremors and palpitation. His random blood glucose is 58 mg/dL.

a) What is this acute complication of diabetes mellitus called? (1 mark)', 'a) Hypoglycaemia - a blood glucose below about 70 mg/dL with adrenergic symptoms (sweating, tremor, palpitation, dizziness).', null, '[{"point": "Hypoglycaemia (blood glucose below 70 mg/dL)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2020-s3', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Mr Dorji, a diabetic patient on treatment, complains of dizziness, profuse sweating, tremors and palpitation. His random blood glucose is 58 mg/dL.

b) What are the simple, non-pharmacological management of this patient? (4 marks)', 'b) If Mr Dorji is conscious and can swallow, give 15-20 g of fast-acting carbohydrate at once - for example 3-4 glucose tablets, half a glass (150-200 ml) of fruit juice or a sweet drink, or one tablespoon of sugar or honey in water. Let him rest and stay with him. Recheck the blood glucose after 15 minutes; if it is still below 70 mg/dL, give another 15 g and recheck (the ''15-15 rule''). Once the glucose is normal, give a snack or his next meal containing complex carbohydrate and protein (bread, biscuits, rice with dal) to prevent a recurrence. Monitor his level of consciousness and vital signs. If he becomes drowsy or unconscious, give nothing by mouth, place him in the recovery position and call for help (IV dextrose or glucagon is then given as ordered). Afterwards find the cause (missed meal, too much insulin or tablets, exercise, alcohol) and teach him and his family to recognise and treat hypoglycaemia and to carry sugar.', null, '[{"point": "If conscious and able to swallow: give 15-20 g fast-acting sugar (3-4 glucose tablets, half a glass/ 150-200 ml fruit juice or sweet drink, 1 tablespoon sugar or honey) (1.5); recheck blood glucose after 15 minutes and repeat if still below 70 mg/dL - the 15-15 rule (1); once normal, give a snack or meal with complex carbohydrate and protein (bread, biscuits, rice) (1); rest, stay with him and monitor; if unconscious nothing by mouth, recovery position and call for help (IV dextrose/ glucagon); find the cause and teach prevention (0.5)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2020-s3', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Given below are pictures of various supplemental oxygen delivery devices.

a) What is the name of Device A? (1 mark)', 'a) Device A is a nasal cannula (nasal prongs).', null, '[{"point": "Nasal cannula (nasal prongs)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2020-s4', 1, null, null, (select id from public.specialisations where code = 'nursing'), '/papers/me/tech3-nursing-2020-oxygen.png')
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Given below are pictures of various supplemental oxygen delivery devices.

b) What is the name of Device B? (1 mark)', 'b) Device B is a simple face mask (with exhalation ports and a metal nose piece).', null, '[{"point": "Simple face mask", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2020-s4', 2, null, null, (select id from public.specialisations where code = 'nursing'), '/papers/me/tech3-nursing-2020-oxygen.png')
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Given below are pictures of various supplemental oxygen delivery devices.

c) What is the name of Device C? (1 mark)', 'c) Device C is a non-rebreather mask - a face mask with a reservoir bag and one-way valves.', null, '[{"point": "Non-rebreather mask (face mask with reservoir bag and one-way valves)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2020-s4', 3, null, null, (select id from public.specialisations where code = 'nursing'), '/papers/me/tech3-nursing-2020-oxygen.png')
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Given below are pictures of various supplemental oxygen delivery devices.

d) How many litres of oxygen can be delivered with Device A? (1 mark)', 'd) A nasal cannula delivers 1-6 litres of oxygen per minute (FiO2 about 24-44%; each litre adds about 4%). Higher flows dry the nasal mucosa without adding much oxygen.', null, '[{"point": "1-6 L/min (FiO2 about 24-44%)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2020-s4', 4, null, null, (select id from public.specialisations where code = 'nursing'), '/papers/me/tech3-nursing-2020-oxygen.png')
  returning id
)
insert into me_q select 'S4d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Given below are pictures of various supplemental oxygen delivery devices.

e) What is the maximum litre of oxygen that can be delivered with Device C? (1 mark)', 'e) A non-rebreather mask is run at 10-15 L/min, a maximum of 15 L/min, enough to keep the reservoir bag inflated; it gives about 60-90% oxygen.', null, '[{"point": "15 L/min (usually 10-15 L/min, FiO2 about 60-90%)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2020-s4', 5, null, null, (select id from public.specialisations where code = 'nursing'), '/papers/me/tech3-nursing-2020-oxygen.png')
  returning id
)
insert into me_q select 'S4e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
After passing civil service examination you are placed in inpatient department of a hospital. You observe things are very different from what you have expected. The nurses in the ward are only doing what the doctors instructed or ordered them to do. There is hardly any interaction between the nurses and patients.
In the last two years, there was an increase in the number of nurses in the wards in proportion to the increase in the number of patient admissions. The ward is managed by a senior staff nurse who is approachable and liked by all the nurses working with her.
Once you are settled in the new environment, you understood you just need to do the routine nursing functions like your colleagues at work. You knew that there are no opportunities for the nurses in the ward for professional development such as participating in workshops or attending continuous medical education. Life went on quietly for the nurses and changes in the nursing intervention for improvement of patient care were never thought of.

1. Why is it important for nurses to be effective leaders? What are the qualities of an effective leader? (10 marks)', 'Why nurses must be effective leaders: nurses are with patients 24 hours a day and coordinate the care given by the whole team, so their leadership directly decides the quality and safety of care. Effective nurse leaders set standards and make sure they are followed, which improves patient outcomes and satisfaction; they motivate staff, build teamwork and morale and reduce burnout and turnover; they bring in change and evidence-based practice instead of routine ''doctor''s-order-only'' work (as in this ward); they advocate for patients and for the nursing profession; they use staff and resources efficiently; and they mentor and develop junior nurses.
Qualities of an effective leader: a clear vision and goals for the unit; good communication and active listening; integrity and honesty - a role model; emotional intelligence, empathy and approachability; sound clinical knowledge and competence; good decision-making and problem-solving; ability to motivate, empower and delegate; accountability for own and team''s actions; openness to change, innovation and learning; fairness and respect for every staff member; and skill in managing conflict and stress.', null, '[{"point": "Importance (any four): nurses lead patient care at the bedside and coordinate the team; improve quality and safety of care and outcomes; motivate staff, raise morale and reduce turnover; bring change and evidence-based practice; advocate for patients; good communication and teamwork; use resources well; develop juniors", "marks": 4}, {"point": "Qualities (any six, 1 each): vision and clear goals; good communication and listening; integrity, honesty, role model; emotional intelligence/ empathy; decision-making and problem-solving; motivating and empowering others/ delegation; knowledge and clinical competence; accountability; flexibility/ open to change and innovation; fairness, approachability; conflict management", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2020-case1', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
After passing civil service examination you are placed in inpatient department of a hospital. You observe things are very different from what you have expected. The nurses in the ward are only doing what the doctors instructed or ordered them to do. There is hardly any interaction between the nurses and patients.
In the last two years, there was an increase in the number of nurses in the wards in proportion to the increase in the number of patient admissions. The ward is managed by a senior staff nurse who is approachable and liked by all the nurses working with her.
Once you are settled in the new environment, you understood you just need to do the routine nursing functions like your colleagues at work. You knew that there are no opportunities for the nurses in the ward for professional development such as participating in workshops or attending continuous medical education. Life went on quietly for the nurses and changes in the nursing intervention for improvement of patient care were never thought of.

2. If you are appointed as the chief nurse of this hospital, what transformation will you make for the ward and patient care? (10 marks)', 'As chief nurse I would lead a planned change (Lewin: unfreeze - change - refreeze).
1. Understand the situation: meet the ward in-charge and nurses, observe practice, listen to their views and patients'' complaints, and agree a shared vision of patient-centred, high-quality nursing care.
2. Change the way care is given: move from task-oriented, doctor''s-order-only work to the nursing process - each patient assessed, with nursing diagnoses, an individual care plan, implementation and evaluation; introduce primary or team nursing so each nurse is responsible for named patients; encourage daily nurse-patient interaction, health education and discharge teaching; develop nursing standards, protocols and SOPs and make care evidence-based.
3. Develop the staff: start continuing nursing education and in-service teaching sessions (weekly topics, case presentations), send nurses to workshops and training in turn, set up mentoring/ preceptorship for new nurses, use performance appraisal and recognise good work.
4. Improve quality and teamwork: start quality-improvement projects and nursing audits (documentation, falls, pressure ulcers, infection), an incident-reporting system, patient-satisfaction surveys; hold regular staff meetings with shared decision-making; strengthen collaboration with doctors (ward rounds with nurses).
5. Sustain the change: monitor indicators, give feedback, support the ward in-charge (who is already liked) as a change champion, and make the new practices part of policy.', null, '[{"point": "Assess first: meet staff, study the ward''s problems (routine, task-oriented care, no nurse-patient interaction, no CPD), set a shared vision", "marks": 2}, {"point": "Patient care: introduce the nursing process/ individual care plans and primary or team nursing; nurse-patient interaction, health education, discharge teaching; nursing standards, protocols, SOPs; patient-centred and evidence-based care", "marks": 3}, {"point": "Staff development: continuing nursing education, in-service training, workshops, CNE plan; mentoring/ preceptors; appraisal and recognition", "marks": 2.5}, {"point": "Quality: quality-improvement projects, audits, incident reporting, patient satisfaction surveys; regular staff meetings, shared decision-making; good collaboration with doctors; evaluate and sustain change (change theory, e.g. Lewin''s unfreeze-change-refreeze)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2020-case1', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
After passing civil service examination you are placed in inpatient department of a hospital. You observe things are very different from what you have expected. The nurses in the ward are only doing what the doctors instructed or ordered them to do. There is hardly any interaction between the nurses and patients.
In the last two years, there was an increase in the number of nurses in the wards in proportion to the increase in the number of patient admissions. The ward is managed by a senior staff nurse who is approachable and liked by all the nurses working with her.
Once you are settled in the new environment, you understood you just need to do the routine nursing functions like your colleagues at work. You knew that there are no opportunities for the nurses in the ward for professional development such as participating in workshops or attending continuous medical education. Life went on quietly for the nurses and changes in the nursing intervention for improvement of patient care were never thought of.

3. According to “Behavioural Theories” what are the three styles of leadership? Explain each leadership style with examples related to nursing. (10 marks)', 'Behavioural theories (Kurt Lewin) describe leadership by what the leader does. The three styles are autocratic, democratic and laissez-faire.
1. Autocratic (authoritarian): the leader makes decisions alone, gives orders and expects obedience, controls closely and communicates one way (top-down). It is quick and useful in emergencies or with inexperienced staff, but lowers morale and creativity if used all the time. Nursing example: during a cardiac arrest or a mass-casualty event the in-charge nurse assigns tasks - ''you start compressions, you bring the crash cart, you record'' - with no discussion.
2. Democratic (participative): the leader shares decision-making with the team, encourages ideas, uses two-way communication and shares responsibility. It raises motivation, commitment and quality, but takes more time. Nursing example: the ward sister holds a staff meeting to plan the duty roster or to agree a new protocol for preventing pressure ulcers with the nurses'' suggestions.
3. Laissez-faire (permissive, ''hands-off''): the leader gives little or no direction and leaves decisions to the group. It works with highly skilled, self-motivated staff but causes confusion and poor productivity with new or inexperienced staff. Nursing example: a nursing superintendent lets a group of experienced specialist nurses design and run their own research or quality project with little supervision. (In the case, the ward''s lack of direction and change resembles laissez-faire leadership.)', null, '[{"point": "Names the three styles (Lewin): autocratic (authoritarian), democratic (participative), laissez-faire (permissive)", "marks": 1}, {"point": "Autocratic: leader makes decisions alone, gives orders, close control, one-way communication; fast in emergencies; example - in-charge directing the team during a cardiac arrest/ disaster", "marks": 3}, {"point": "Democratic: leader involves staff in decisions, two-way communication, shared responsibility; good morale; example - in-charge plans the duty roster or a new procedure with the nurses in a staff meeting", "marks": 3}, {"point": "Laissez-faire: leader gives little direction, staff decide themselves; suits experienced, motivated experts; example - senior research or specialist nurses left to run their own project; can cause confusion with new staff", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2020-case1', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
After passing civil service examination you are placed in inpatient department of a hospital. You observe things are very different from what you have expected. The nurses in the ward are only doing what the doctors instructed or ordered them to do. There is hardly any interaction between the nurses and patients.
In the last two years, there was an increase in the number of nurses in the wards in proportion to the increase in the number of patient admissions. The ward is managed by a senior staff nurse who is approachable and liked by all the nurses working with her.
Once you are settled in the new environment, you understood you just need to do the routine nursing functions like your colleagues at work. You knew that there are no opportunities for the nurses in the ward for professional development such as participating in workshops or attending continuous medical education. Life went on quietly for the nurses and changes in the nursing intervention for improvement of patient care were never thought of.

4. Why is communicating with patient important? What are the barriers to effective communication with patient and family? (10 marks)', 'Communication with patients is important because it builds a trusting, therapeutic nurse-patient relationship; gives accurate information for assessment and nursing diagnosis; helps the patient understand the illness, treatment and procedures so that he or she can give informed consent and cooperate; is the means of health education, self-care and discharge teaching; reduces fear and anxiety; improves patient safety (identification, reporting of symptoms, fewer errors); increases patient and family satisfaction; and involves the family in care and decisions.
Barriers to effective communication with the patient and family: language differences and low literacy, and use of medical jargon; physical barriers - noise, lack of privacy, pain, fatigue, and hearing, speech or vision impairment; emotional barriers - fear, anxiety, anger, denial, grief; cultural, religious and gender differences and beliefs about illness; the nurse''s heavy workload and lack of time, and a task-oriented attitude (as in this ward where nurses hardly talk with patients); the status gap between staff and patients; unclear or too much information at once; and poor listening skills, interrupting, judging or giving false reassurance.', null, '[{"point": "Importance (any five, 1 each): builds a trusting therapeutic relationship; accurate assessment/ history; patient understands illness and care - informed consent and cooperation; health education and self-care; reduces anxiety and fear; patient safety - fewer errors; patient satisfaction; involves family in care and decisions; continuity of care", "marks": 5}, {"point": "Barriers (any five, 1 each): language and literacy differences, medical jargon; physical - noise, lack of privacy, pain, hearing/ speech/ vision problems; emotional - fear, anxiety, anger, grief; cultural and religious differences, beliefs; heavy workload/ lack of time, nurse attitude (task-oriented, as in the case); status/ power gap; information overload, unclear messages; poor listening, judging, false reassurance", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2020-case1', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
After passing civil service examination you are placed in inpatient department of a hospital. You observe things are very different from what you have expected. The nurses in the ward are only doing what the doctors instructed or ordered them to do. There is hardly any interaction between the nurses and patients.
In the last two years, there was an increase in the number of nurses in the wards in proportion to the increase in the number of patient admissions. The ward is managed by a senior staff nurse who is approachable and liked by all the nurses working with her.
Once you are settled in the new environment, you understood you just need to do the routine nursing functions like your colleagues at work. You knew that there are no opportunities for the nurses in the ward for professional development such as participating in workshops or attending continuous medical education. Life went on quietly for the nurses and changes in the nursing intervention for improvement of patient care were never thought of.

5. What is patient satisfaction? How can patient satisfaction be measured? (10 marks)', 'Patient satisfaction is the degree to which a patient''s expectations about health care are met - the patient''s own judgement of the care and services received, including the nurses'' and doctors'' care and communication, respect and privacy, information given, waiting time, cleanliness, food and the hospital environment. It is an important indicator of the quality of care.
It can be measured by: structured questionnaires or surveys with rating (Likert) scales, using standard tools (e.g. HCAHPS, the Patient Satisfaction Questionnaire), given at discharge or sent later; exit interviews with patients leaving the ward; telephone or online follow-up surveys; suggestion and complaint boxes and analysis of written complaints and compliments; focus-group discussions with patients and families; comment cards and feedback registers in the ward; regular rounds by nurse managers who ask patients about their care; and indirect indicators such as the number of complaints, patients leaving against medical advice, re-admissions and recommendations to others (net promoter score). The results are analysed regularly and used for improvement.', null, '[{"point": "Definition: the degree to which the patient''s expectations of care are met - the patient''s own evaluation of the care and services received (technical care, communication, environment, access); an indicator of quality", "marks": 3}, {"point": "Measurement (any seven, 1 each): structured questionnaires/ surveys (e.g. Likert scales, standard tools such as HCAHPS/ PSQ) at discharge or after; exit interviews; telephone/ online follow-up surveys; suggestion/ complaint boxes and complaint records; focus-group discussions; comment cards/ feedback registers; observation and rounding by nurse managers; indicators - complaints, compliments, re-admissions, leaving against medical advice; net promoter score", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2020-case1', 5, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Miss Yangchen, a 32-year-old who tested positive for Covid-19, is admitted in Covid Ward during your duty shift. You notice that she often wakes up in the middle of the night, crying and repeatedly stating that she is going to die. She complains of choking sensation, pounding heart, dizziness, chest pain and insomnia. Her vital signs are as follows:
BP 136/92 mmHg, R 20/min, HR 116/min, SpO2 94% on room air, T 98 °F
The doctor on call thinks she is having an anxiety attack and orders Tablet Diazepam 5 mg HS. You use therapeutic communication to approach her.

1. State different levels of anxiety and relate which level of anxiety is this patient experiencing. (5 marks)', 'The four levels of anxiety (Peplau) are mild, moderate, severe and panic.
Miss Yangchen is at the severe level of anxiety (approaching panic): she has strong physical symptoms - choking sensation, pounding heart with a heart rate of 116/min, raised blood pressure, dizziness, chest pain and insomnia - and intense fear (''I am going to die''), waking at night and crying. Her attention is focused on her fear and she needs help to function, but she can still talk and respond to the nurse, so she is not in full panic (loss of control, unable to communicate). (An answer of panic level, with these reasons, is also accepted - her episodes resemble panic attacks.)', null, '[{"point": "Four levels (Peplau): mild, moderate, severe, panic (0.5 each)", "marks": 2}, {"point": "Miss Yangchen: severe anxiety approaching panic - fear of dying, choking sensation, pounding heart (HR 116), chest pain, dizziness, insomnia, crying; still able to communicate, so severe rather than full panic (accept panic level with reasons)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2020-case2', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Miss Yangchen, a 32-year-old who tested positive for Covid-19, is admitted in Covid Ward during your duty shift. You notice that she often wakes up in the middle of the night, crying and repeatedly stating that she is going to die. She complains of choking sensation, pounding heart, dizziness, chest pain and insomnia. Her vital signs are as follows:
BP 136/92 mmHg, R 20/min, HR 116/min, SpO2 94% on room air, T 98 °F
The doctor on call thinks she is having an anxiety attack and orders Tablet Diazepam 5 mg HS. You use therapeutic communication to approach her.

2. List down two signs and symptoms of each level of anxiety. (8 marks)', 'Mild anxiety: increased alertness with a wider perceptual field; restlessness or fidgeting; learning and problem-solving actually improve.
Moderate anxiety: the perceptual field narrows (selective attention); pulse and breathing rise, muscle tension, rapid speech, mild sweating, ''butterflies''; the person can still learn and solve problems with direction.
Severe anxiety: perception is greatly narrowed and the person cannot solve problems or learn; headache, palpitations and tachycardia, hyperventilation, dizziness, nausea, trembling, insomnia and a feeling of dread.
Panic: loss of control, disorganised or irrational behaviour, unable to communicate or function; terror and fear of dying, choking sensation, chest pain, dilated pupils; there may be hallucinations or a risk of harm.', null, '[{"point": "Mild (any two): restless, alert, wider perceptual field, learning and problem-solving improved, mild tension, fidgeting", "marks": 2}, {"point": "Moderate (any two): narrowed perception (selective attention), raised pulse and respiration, muscle tension, rapid speech, mild sweating, butterflies in stomach, can still learn with direction", "marks": 2}, {"point": "Severe (any two): greatly narrowed perception, cannot problem-solve, headache, palpitations/ tachycardia, hyperventilation, dizziness, nausea, trembling, insomnia, feeling of dread", "marks": 2}, {"point": "Panic (any two): loss of control, disorganised/ irrational behaviour, cannot communicate or function, terror/ fear of dying, choking, chest pain, may hallucinate, dilated pupils", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2020-case2', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Miss Yangchen, a 32-year-old who tested positive for Covid-19, is admitted in Covid Ward during your duty shift. You notice that she often wakes up in the middle of the night, crying and repeatedly stating that she is going to die. She complains of choking sensation, pounding heart, dizziness, chest pain and insomnia. Her vital signs are as follows:
BP 136/92 mmHg, R 20/min, HR 116/min, SpO2 94% on room air, T 98 °F
The doctor on call thinks she is having an anxiety attack and orders Tablet Diazepam 5 mg HS. You use therapeutic communication to approach her.

3. What are the nursing considerations while administering Diazepam? (2 marks)', 'Check the order and the rights of administration (Diazepam 5 mg orally at bedtime). Assess her level of consciousness, respiratory rate, SpO2 and blood pressure before and after the dose - diazepam can depress breathing and she has COVID-19 with SpO2 94%; withhold and report if breathing is slow or SpO2 falls. Take fall precautions because it causes drowsiness and dizziness (bed low, side rails, help to the toilet). Avoid giving it with alcohol, opioids or other CNS depressants, and teach her about drowsiness. Use it short-term only (dependence) and do not stop it suddenly after long use.', null, '[{"point": "Any four (0.5 each): check order, patient, dose 5 mg at bedtime (rights); assess level of consciousness, respiration and SpO2 before and after - risk of respiratory depression (she has COVID-19, SpO2 94%), BP; fall precautions - drowsiness, dizziness, side rails, help to walk; avoid alcohol and other CNS depressants (opioids); short-term use only - dependence, do not stop suddenly; teach about drowsiness", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2020-case2', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Miss Yangchen, a 32-year-old who tested positive for Covid-19, is admitted in Covid Ward during your duty shift. You notice that she often wakes up in the middle of the night, crying and repeatedly stating that she is going to die. She complains of choking sensation, pounding heart, dizziness, chest pain and insomnia. Her vital signs are as follows:
BP 136/92 mmHg, R 20/min, HR 116/min, SpO2 94% on room air, T 98 °F
The doctor on call thinks she is having an anxiety attack and orders Tablet Diazepam 5 mg HS. You use therapeutic communication to approach her.

4. Write down two non-pharmacological management of anxiety. (5 marks)', '1. Breathing and relaxation exercises: teach her slow, deep diaphragmatic breathing (breathe in through the nose for 4 counts, hold, breathe out slowly) and progressive muscle relaxation; practise with her when she wakes up frightened - this slows the heart rate and reduces the choking feeling and dizziness.
2. Therapeutic communication and a calm environment: stay with her during an attack, speak calmly in short, simple sentences, listen to her fears, give accurate information about her COVID-19 illness and her stable vital signs, and reassure her that she is being watched closely; keep the room quiet and dim at night, cluster care to allow sleep, and help her keep in touch with her family by phone or video.
(Other accepted methods: guided imagery, meditation or music, prayer and spiritual support, distraction/ diversional activities, cognitive-behavioural techniques.)', null, '[{"point": "Any two, explained (2.5 each): relaxation/ deep (diaphragmatic) breathing exercises; therapeutic communication - stay with her, listen, give accurate information about COVID-19 and her condition, reassure; calm, quiet environment, reduce stimuli, sleep hygiene; guided imagery/ meditation/ music; progressive muscle relaxation; contact with family by phone/ video; distraction/ diversional activities; cognitive-behavioural techniques; prayer/ spiritual support", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2020-case2', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Miss Yangchen, a 32-year-old who tested positive for Covid-19, is admitted in Covid Ward during your duty shift. You notice that she often wakes up in the middle of the night, crying and repeatedly stating that she is going to die. She complains of choking sensation, pounding heart, dizziness, chest pain and insomnia. Her vital signs are as follows:
BP 136/92 mmHg, R 20/min, HR 116/min, SpO2 94% on room air, T 98 °F
The doctor on call thinks she is having an anxiety attack and orders Tablet Diazepam 5 mg HS. You use therapeutic communication to approach her.

5. List five nursing diagnosis relevant for this patient. (10 marks)', '1. Anxiety (severe) related to the COVID-19 diagnosis, fear of death and isolation, as evidenced by crying, repeated statements that she is going to die, palpitations (HR 116/min) and choking sensation.
2. Disturbed sleep pattern (insomnia) related to anxiety and the unfamiliar ward environment, as evidenced by waking in the middle of the night.
3. Risk for impaired gas exchange/ ineffective breathing pattern related to COVID-19 infection of the lungs and hyperventilation (SpO2 94% on room air).
4. Acute pain (chest pain) related to anxiety and the infection, as evidenced by her complaint of chest pain.
5. Ineffective coping related to a situational crisis (sudden serious illness and isolation), as evidenced by crying and inability to calm herself.
(Also accepted: fear; social isolation related to Covid isolation; risk for injury/ falls related to dizziness and sedation; risk for spread of infection.)', null, '[{"point": "Any five correctly stated (2 each, with related factor and evidence): anxiety (severe) related to fear of death/ COVID-19 diagnosis and isolation, as evidenced by crying, ''I am going to die'', palpitations; fear related to threat to life; disturbed sleep pattern/ insomnia related to anxiety and hospital environment; risk for impaired gas exchange/ ineffective breathing pattern related to COVID-19 pneumonia (SpO2 94%) and hyperventilation; acute pain (chest pain) related to anxiety/ infection; social isolation related to Covid isolation; ineffective coping related to situational crisis; risk for infection transmission; risk for injury/ falls related to dizziness and sedative", "marks": 10}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2020-case2', 5, null, null, (select id from public.specialisations where code = 'nursing'), null)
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
  values ('ME', 'passage', 'CASE II
Miss Yangchen, a 32-year-old who tested positive for Covid-19, is admitted in Covid Ward during your duty shift. You notice that she often wakes up in the middle of the night, crying and repeatedly stating that she is going to die. She complains of choking sensation, pounding heart, dizziness, chest pain and insomnia. Her vital signs are as follows:
BP 136/92 mmHg, R 20/min, HR 116/min, SpO2 94% on room air, T 98 °F
The doctor on call thinks she is having an anxiety attack and orders Tablet Diazepam 5 mg HS. You use therapeutic communication to approach her.

6. Prepare a care plan for this patient with a nursing diagnosis. (10 marks)', 'Assessment: Miss Yangchen, 32, COVID-19 positive, wakes at night crying and saying she will die; choking sensation, pounding heart, dizziness, chest pain, insomnia; BP 136/92 mmHg, HR 116/min, R 20/min, SpO2 94%.
Nursing diagnosis: Anxiety (severe) related to the COVID-19 diagnosis, fear of death and isolation, as evidenced by crying, statements of impending death, tachycardia and insomnia.
Goal: within 24-48 hours she will say she feels calmer, have a heart rate below 100/min, sleep at least 6 hours at night and use at least one relaxation technique when anxious.
Interventions and rationale:
1. Approach her calmly, introduce yourself and stay with her during attacks - presence gives security and builds trust.
2. Use therapeutic communication (active listening, reflection, open questions) and encourage her to express her fears - expressing feelings reduces their intensity.
3. Give simple, accurate information about COVID-19, her stable condition and the care plan; correct misconceptions - knowledge reduces fear of the unknown.
4. Teach and practise deep breathing and progressive muscle relaxation - reduces physiological arousal.
5. Keep the environment quiet, dim the lights at night, cluster care, offer a warm drink - promotes sleep.
6. Give Diazepam 5 mg at bedtime as ordered and monitor sedation, respiration and SpO2 - reduces anxiety safely.
7. Monitor vital signs and SpO2 regularly and report deterioration - distinguishes anxiety from worsening illness or cardiac chest pain.
8. Arrange phone or video contact with her family and offer spiritual support - reduces isolation.
9. Refer to the counsellor/ psychiatrist if anxiety continues.
Evaluation: she reports feeling calmer, HR below 100/min, sleeps through the night and uses deep breathing - goal met; if not, reassess and revise the plan.', null, '[{"point": "Assessment data and nursing diagnosis correctly stated (e.g. anxiety related to fear of death/ COVID-19 as evidenced by ...)", "marks": 2}, {"point": "Goal/ expected outcome: specific, measurable, time-bound (e.g. within 24-48 h she verbalises reduced anxiety, HR below 100/min, sleeps 6 h, uses one coping technique)", "marks": 2}, {"point": "Interventions with rationale (at least five): build trust, stay with her during attacks; therapeutic communication, let her express fears; accurate information about COVID-19 and her condition; deep breathing/ relaxation; calm quiet environment, sleep hygiene; diazepam as ordered with monitoring; monitor vital signs and SpO2; family contact by phone; spiritual support; refer to counsellor/ psychiatry if needed", "marks": 4}, {"point": "Evaluation: compare with goal - met/ partly met/ not met, revise", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2020-case2', 6, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Miss Yangchen, a 32-year-old who tested positive for Covid-19, is admitted in Covid Ward during your duty shift. You notice that she often wakes up in the middle of the night, crying and repeatedly stating that she is going to die. She complains of choking sensation, pounding heart, dizziness, chest pain and insomnia. Her vital signs are as follows:
BP 136/92 mmHg, R 20/min, HR 116/min, SpO2 94% on room air, T 98 °F
The doctor on call thinks she is having an anxiety attack and orders Tablet Diazepam 5 mg HS. You use therapeutic communication to approach her.

7. List five types of therapeutic communication technique. (5 marks)', '1. Active listening - giving full attention with eye contact and nodding.
2. Open-ended questions/ broad openings - ''What is worrying you most tonight?''
3. Reflecting feelings - ''You are feeling frightened that you may die?''
4. Restating/ paraphrasing and clarifying - repeating or checking the patient''s meaning.
5. Using silence and offering self - staying with the patient quietly.
(Others: focusing, summarising, giving information, acknowledging, appropriate touch, validating perceptions.)', null, '[{"point": "Any five (1 each): active listening; silence; open-ended questions/ broad openings; restating/ paraphrasing; reflecting feelings; clarifying; focusing; summarising; giving information; offering self/ presence; acknowledging/ giving recognition; touch (appropriate); validation/ sharing perceptions; exploring", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2020-case2', 7, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Miss Yangchen, a 32-year-old who tested positive for Covid-19, is admitted in Covid Ward during your duty shift. You notice that she often wakes up in the middle of the night, crying and repeatedly stating that she is going to die. She complains of choking sensation, pounding heart, dizziness, chest pain and insomnia. Her vital signs are as follows:
BP 136/92 mmHg, R 20/min, HR 116/min, SpO2 94% on room air, T 98 °F
The doctor on call thinks she is having an anxiety attack and orders Tablet Diazepam 5 mg HS. You use therapeutic communication to approach her.

8. What protective measure will you take while taking care of this patient? (5 marks)', 'While caring for Miss Yangchen I would follow the hospital''s COVID-19 infection prevention and control protocol: perform hand hygiene before and after every contact (alcohol rub or soap and water); wear the right PPE - a medical mask (an N95/ FFP2 respirator for aerosol-generating procedures), eye protection or face shield, gown and gloves - and put it on and take it off in the correct order in the designated area; keep her in the isolation (Covid) ward and ask her to wear a mask when staff are near if she can; cluster care to reduce the number of entries and contact time while still giving her emotional support; use dedicated equipment (thermometer, BP set, pulse oximeter) and clean and disinfect surfaces and equipment regularly; dispose of waste, linen and sharps as infectious waste; and protect myself by being vaccinated, monitoring my own temperature and symptoms and reporting any exposure.', null, '[{"point": "Any five (1 each): hand hygiene (5 moments, alcohol rub/ soap); full PPE - medical mask (N95/ FFP2 for aerosol-generating procedures), eye protection/ face shield, gown, gloves - correct donning and doffing; patient in isolation/ Covid ward, mask on the patient if tolerated; minimise contact - cluster care, keep distance when possible; clean and disinfect surfaces and equipment, dedicated equipment; safe disposal of waste and linen (infectious waste); respiratory hygiene; staff vaccination, self-monitoring for symptoms; follow national/ hospital IPC protocol", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Nursing", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2020-case2', 8, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'After a total thyroidectomy, a patient''s parathyroid hormone falls. Which electrolyte imbalance should the nurse watch for?', null, 'Parathyroid hormone raises blood calcium; when it falls (damage to the parathyroid glands) hypocalcaemia follows - tingling, cramps, positive Chvostek''s and Trousseau''s signs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hypocalcaemia', true, 1), ('B', 'Hypernatraemia', false, 2), ('C', 'Hypercalcaemia', false, 3), ('D', 'Hyponatraemia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Before giving an intermittent nasogastric tube feeding to an adult, the nurse''s first action is to', null, 'Tube position must be confirmed before every feed (aspirate pH 5.5 or less, or X-ray) to avoid feeding into the lungs; the head is raised 30-45 degrees and the feed given slowly.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Flush the tube with 200 ml of water', false, 1), ('B', 'Give the feed quickly to prevent clogging', false, 2), ('C', 'Lay the patient flat', false, 3), ('D', 'Confirm the tube position, e.g. by aspirating and testing the pH of the contents', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During a generalised tonic-clonic seizure, which action by the nurse is CORRECT?', null, 'Protect from injury (cushion the head, move objects away, loosen tight clothing) and turn to the side (recovery position) to keep the airway clear; never restrain or put anything in the mouth.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Protect the head and move hard objects away, then turn the patient on the side when the jerking stops', true, 1), ('B', 'Give oral fluids to prevent dehydration', false, 2), ('C', 'Put a padded tongue blade between the teeth', false, 3), ('D', 'Hold the patient''s arms and legs down', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Between about 20 and 36 weeks of pregnancy, the fundal height in centimetres is expected to be about equal to', null, 'McDonald''s rule: between about 20 and 36 weeks the fundal height in cm roughly equals the weeks of gestation (within about 2 cm).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The mother''s weight in kilograms', false, 1), ('B', 'Twice the number of weeks of gestation', false, 2), ('C', 'The number of weeks of gestation', true, 3), ('D', 'Half the number of weeks of gestation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
commit;

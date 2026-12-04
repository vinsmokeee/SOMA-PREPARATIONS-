-- ME Paper III (Technical, Nursing): BCSE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'nursing', 'Nursing' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'nursing') is null then raise exception 'unknown specialisation nursing'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The major risk factors for cardiac and vascular disease are smoking and:', null, 'Smoking, hypertension and raised (LDL) cholesterol are the major modifiable risk factors for heart and vascular disease; a high HDL is protective.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hypertension', true, 1), ('B', 'Elevated high density lipoprotein (HDL) levels', false, 2), ('C', 'Morbid obesity', false, 3), ('D', 'Alcohol abuse', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which is the most important consideration when preparing to administer thrombolytic therapy to a patient who is experiencing an acute myocardial infarction (MI)?', null, 'Thrombolytics work best when given early - ideally within 3 hours and generally within 12 hours of symptom onset - so the time since onset decides eligibility.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Time since the onset of symptoms', true, 1), ('B', 'Sensitivity to aspirin', false, 2), ('C', 'History of heart disease', false, 3), ('D', 'Size and location of MI', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A man is pale, diaphoretic, and short of breath. He is rubbing his sternum and occasionally shakes his arm. When the man denies having chest pain, the nurse''s first response is to:', null, 'Patients often call ischaemic pain ''pressure'' or ''heaviness'' rather than pain, so the nurse first asks him to describe the feeling, then acts (ECG).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Emphasize the importance of reporting symptoms to the nurse', false, 1), ('B', 'Ask him to describe how his chest feels', true, 2), ('C', 'Explore the possibility of denial as a coping mechanism', false, 3), ('D', 'Obtain a 12-lead electrocardiogram (ECG)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A learning objective in the cognitive domain includes asking students to:', null, 'The cognitive domain covers knowledge and thinking (identify, list, explain facts); removing a pouch or drawing blood is psychomotor and feelings are affective.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Demonstrate drawing blood from the central line catheter', false, 1), ('B', 'Explain how they feel about caring for a patient with terminal illness', false, 2), ('C', 'Identify two risk factors for heart disease', true, 3), ('D', 'Correctly remove a colostomy pouch', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which tool provides a step by step guide or a set of instructions containing logic to solve a problem or accomplish a task?', null, 'An algorithm is a step-by-step set of logical instructions (often a flow chart) for solving a problem or completing a task.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Clinical practice guideline', false, 1), ('B', 'Standard', false, 2), ('C', 'Clinical pathway', false, 3), ('D', 'Algorithm', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse assesses a patient in the emergency department who complains of a swollen, painful leg. The patient denies any injury. Physical examination reveals a tense calf muscle, decreased sensation to the foot and leg, and absent pedal pulse. The nurse questions the patient about when these symptoms began because:', null, 'Signs of acute arterial occlusion/ compartment syndrome; irreversible muscle and nerve damage can begin within about 4-6 hours, so the time of onset is vital.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A compartment syndrome develops days after an arterial occlusion', false, 1), ('B', 'Metabolic alkalosis from muscle swelling is cardiotoxic', false, 2), ('C', 'An arterial thrombosis is sudden and an embolism develops gradually', false, 3), ('D', 'Irreversible anoxic injury to muscles and nerves can occur in as few as 4 hours', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'After undergoing flap closure of an ischial wound from a chronic pressure ulcer, a patient requires wound care and rehabilitation. In planning for the postoperative course, what does the nurse first evaluate?', null, 'Discharge planning begins by evaluating the level of care the patient needs (e.g. acute rehabilitation, skilled nursing or home care).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The level of care that is required', true, 1), ('B', 'The variance analysis result', false, 2), ('C', 'The patient''s guardianship status', false, 3), ('D', 'The patient''s transportation options', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A three-year-old boy is hospitalized with a headache, projectile vomiting, decreased urinary output, and changes in level of consciousness. A blood test reveals a lead level of 100 micrograms/dL, and an abdominal x-ray shows lead deposits. The nurse anticipates that the physician''s order will include:', null, 'For lead encephalopathy (lead level 70 micrograms/dL or more with symptoms), chelation uses edetate calcium disodium (CaNa2EDTA), usually with dimercaprol.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Albumin', false, 1), ('B', 'Intravenous immune globulin (IVIG)', false, 2), ('C', 'Deferoxamine (Desferal)', false, 3), ('D', 'Edetate calcium disodium (calcium disodium versenate)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which blood gas analysis is most indicative of respiratory acidosis?', null, 'Low pH with a raised PCO2 (above 45 mmHg) is respiratory acidosis; the raised HCO3 shows partial metabolic compensation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'pH 7.28, PCO2 45 mmHg, HCO3 15 mEq/L', false, 1), ('B', 'pH 7.34, PCO2 35 mmHg, HCO3 25 mEq/L', false, 2), ('C', 'pH 7.40, PCO2 25 mmHg, HCO3 30 mEq/L', false, 3), ('D', 'pH 7.22, PCO2 55 mmHg, HCO3 30 mEq/L', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A female patient is receiving adjuvant chemotherapy for breast cancer and has been given information about her treatment regimen and expected side effects. Which symptom, if it occurs two weeks after treatment, warrants a prompt call to the doctor?', null, 'Two weeks after chemotherapy is near the white-cell nadir; fever may mean neutropenic sepsis and needs urgent assessment.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Alopecia', false, 1), ('B', 'Fever', true, 2), ('C', 'Nausea', false, 3), ('D', 'Fatigue', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient suffered a head injury 24 hours ago. During a routine hourly neurologic assessment, the nurse notes that the patient''s speech has become slurred and that the patient now is disoriented to time and place. The nurse''s first action is to:', null, 'New slurred speech and disorientation mean the level of consciousness is falling (rising intracranial pressure); the neurosurgeon must be told at once.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Inform the neurosurgeon of the patient''s status', true, 1), ('B', 'Prepare the patient for emergency surgery', false, 2), ('C', 'Reassess the patient''s neurologic status in 15 minutes', false, 3), ('D', 'Continue the hourly neurologic assessment', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 73-year-old male patient with cancer is in the hospital for pain control and rates his pain as 8 on a numeric pain rating scale of 0-10. Thirty minutes after the nurse administers IV pain medication, the patient reports no pain relief. The nurse calls the physician for additional pain medication. This nurse''s action demonstrates:', null, 'Acting for the patient by asking the physician for better pain relief is patient advocacy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Analgesic titration', false, 1), ('B', 'Empathy', false, 2), ('C', 'Patient advocacy', true, 3), ('D', 'Independence', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Care for the patient who has had a left hemisphere stroke includes:', null, 'A left-hemisphere stroke often causes right homonymous hemianopia; food and approach are placed on the left, in the intact field of vision.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Approaching the patient on the side and placing food on the left side', true, 1), ('B', 'Raising the left side rail and placing the television on the right side', false, 2), ('C', 'Talking into the patient''s right ear and placing food on the right side', false, 3), ('D', 'Assisting the patient to get on the right side and placing food on the right side', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the primary site of activity for the drug warfarin?', null, 'Warfarin acts in the liver: it blocks vitamin K epoxide reductase, reducing synthesis of clotting factors II, VII, IX and X.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Liver', true, 1), ('B', 'Heart', false, 2), ('C', 'Blood', false, 3), ('D', 'Kidney', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not included in the femoral triangle?', null, 'The femoral triangle contains the femoral nerve, artery and vein (lateral to medial) and lymph nodes; there is no ''femoral ligament'' (the inguinal ligament is its upper border).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Femoral nerve', false, 1), ('B', 'Femoral ligament', true, 2), ('C', 'Femoral vein', false, 3), ('D', 'Femoral artery', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient reports pain in his foot that moves up along his calf. The patient states, ''My right foot feels like it is on fire.'' The patient further describes that he has no previous history of injuries or falls, and that his pain started yesterday. Which components of pain assessment has the patient reported?', null, 'Foot and calf = location; ''on fire'' (burning) = quality; started yesterday = onset.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Exacerbation, and associated signs and symptoms', false, 1), ('B', 'Aggravating and alleviating factors', false, 2), ('C', 'Intensity, temporal characteristics, and functional aspect', false, 3), ('D', 'Location, quality, and onset', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The level of anxiety that leads to personality disorganization is:', null, 'Panic is the extreme level of anxiety, in which the person cannot function and the personality becomes disorganised.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Moderate', false, 1), ('B', 'Mild', false, 2), ('C', 'Severe', false, 3), ('D', 'Panic', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When caring for a patient who is on a mechanical ventilator, the nurse should monitor the patient for which of the following complications?', null, 'Positive-pressure ventilation can cause barotrauma, so the nurse watches for pneumothorax (sudden distress, high airway pressure, absent breath sounds).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pneumothorax', true, 1), ('B', 'Pulmonary embolism', false, 2), ('C', 'Flail chest', false, 3), ('D', 'Pleural effusion', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A triple lumen Foley catheter is being used for a patient after transurethral resection of the prostate. The nurse is aware that one of the 3 lumens is used for balloon inflation and the other 2 are used for:', null, 'After TURP, continuous bladder irrigation runs fluid in through one lumen and drains urine and irrigant out through another, preventing clots.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Intermittent inflow of irrigating solution and prevention of haemorrhage', false, 1), ('B', 'Continuous inflow of irrigating solution and continuous outflow of urine and irrigating solution', true, 2), ('C', 'Prevention of haemorrhage and continuous flow of urine', false, 3), ('D', 'Intermittent inflow of irrigating solution and intermittent outflow of urine and irrigating solution', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following findings would a nurse identify as indicative of septic shock in a patient?', null, 'Early (warm) septic shock causes vasodilation: warm, flushed skin, fever and tachycardia; cool clammy skin appears later.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bradycardia', false, 1), ('B', 'Flushed appearance', true, 2), ('C', 'S3 gallop', false, 3), ('D', 'Cool and clammy skin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient with haemorrhagic stroke has undergone evacuation of the haematoma and is recovering in the ICU. Which of the following nursing interventions is not appropriate and may increase the intracranial pressure?', null, 'Suctioning raises intracranial pressure; it should be done only when needed, briefly, after pre-oxygenation - not routinely every hour.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Maintaining PaO2 at 100 mmHg', false, 1), ('B', 'Administering a prophylactic anticonvulsant as prescribed', false, 2), ('C', 'Maintaining a patent airway by suctioning every hour', true, 3), ('D', 'Placing the patient in supine position with the head elevated to 30 degrees', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the priority action when implementing a change in patient care delivery?', null, 'Change management starts with assessing how ready the staff are for change; communication, education and forums follow.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Assessing the staff''s readiness for change', true, 1), ('B', 'Announcing the change in a memorandum or newsletter', false, 2), ('C', 'Conducting a forum to address staff concerns', false, 3), ('D', 'Proposing an educational plan for the new model', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Oxygen toxicity is a medically induced, potentially fatal, progressive condition in which ventilatory failure occurs in clients who inspire a high concentration of oxygen for a prolonged period of time. A high concentration of oxygen can be defined as a fraction of inspired oxygen of greater than:', null, 'Oxygen toxicity is linked with an FiO2 above about 50-60% for more than 24-48 hours; 60% is the option in that range.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10%', false, 1), ('B', '60%', true, 2), ('C', '30%', false, 3), ('D', '80%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The single most effective way of breaking the chain of infection is by:', null, 'Hand hygiene is the single most effective way to prevent the spread of infection (breaking the chain at the mode of transmission).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Placing the infectious patient in isolation', false, 1), ('B', 'Proper waste management', false, 2), ('C', 'Practising good hand hygiene', true, 3), ('D', 'Using personal protective equipment', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'List down the five moments of hand washing (hand hygiene).', 'WHO ''My five moments for hand hygiene'':
1. Before touching a patient - to protect the patient from germs on the nurse''s hands.
2. Before a clean or aseptic procedure (e.g. inserting a catheter, giving an injection, wound dressing) - to protect the patient from germs entering the body, including the patient''s own germs.
3. After exposure to body fluids (blood, urine, secretions), or the risk of it, and after removing gloves - to protect the nurse and the environment.
4. After touching a patient - to protect the nurse and the health-care environment.
5. After touching the patient''s surroundings (bed, linen, monitors), even without touching the patient.', null, '[{"point": "Before touching a patient", "marks": 1}, {"point": "Before a clean/ aseptic procedure", "marks": 1}, {"point": "After body fluid exposure risk", "marks": 1}, {"point": "After touching a patient", "marks": 1}, {"point": "After touching patient surroundings", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms.

a) Subjective data (1 mark)', 'a) Subjective data are information the patient (or family) reports, which only the patient can feel or describe - for example pain, nausea, anxiety, or ''I feel dizzy''. They are also called symptoms.', null, '[{"point": "Information given by the patient (or family) that only the patient can describe - feelings, symptoms, perceptions, e.g. pain, nausea (''symptoms'')", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2011-s3', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms.

b) Objective data (1 mark)', 'b) Objective data are information the nurse can observe, measure or test, which others can check - for example blood pressure 150/90 mmHg, temperature 38.5 °C, a red swollen wound or a haemoglobin result. They are also called signs.', null, '[{"point": "Information the nurse observes or measures with the senses or instruments, verifiable by others, e.g. BP, temperature, wound appearance, lab results (''signs'')", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2011-s3', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms.

c) Nosocomial infection (1 mark)', 'c) A nosocomial (healthcare-associated) infection is an infection a patient acquires in a hospital or other health facility that was not present or incubating at admission - usually appearing 48 hours or more after admission (or within 30 days of surgery), e.g. catheter-associated urinary infection or surgical-site infection.', null, '[{"point": "Infection acquired in a hospital/ health facility that was not present or incubating on admission (appears 48 hours or more after admission or within 30 days of surgery); healthcare-associated infection", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2011-s3', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms.

d) Stroke (1 mark)', 'd) A stroke (cerebrovascular accident) is a sudden loss of brain function caused by interruption of the blood supply to part of the brain, either by blockage of an artery (ischaemic stroke) or by bleeding into the brain (haemorrhagic stroke), with signs lasting more than 24 hours or leading to death.', null, '[{"point": "Sudden loss of brain function from interrupted blood supply to part of the brain - ischaemic (blockage) or haemorrhagic (bleeding) - lasting more than 24 hours or causing death (WHO)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2011-s3', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms.

e) Eclampsia (1 mark)', 'e) Eclampsia is the occurrence of generalised tonic-clonic convulsions in a woman with pre-eclampsia (hypertension with proteinuria or organ involvement after 20 weeks of pregnancy), during pregnancy, labour or the puerperium, that cannot be explained by another cause such as epilepsy.', null, '[{"point": "Onset of generalised (tonic-clonic) convulsions in a woman with pre-eclampsia (hypertension with proteinuria after 20 weeks) during pregnancy, labour or after delivery, not due to another cause", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2011-s3', 5, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are the four primary techniques used in the physical examination?', '1. Inspection - careful, systematic looking (and smelling) at the body: colour, shape, size, symmetry, movement, lesions; always done first.
2. Palpation - using the hands and fingers to feel texture, temperature, moisture, swelling, tenderness, masses, organ size and pulses (light then deep palpation).
3. Percussion - tapping the body surface (usually with the fingers) to produce sounds that show whether underlying tissue contains air (resonant, tympanic), fluid or solid tissue (dull, flat), e.g. to find lung consolidation or organ borders.
4. Auscultation - listening with a stethoscope to sounds produced by the body: heart sounds, breath sounds, bowel sounds and bruits.
(In the abdomen the order is inspection, auscultation, percussion, palpation, so that touching does not change bowel sounds.)', null, '[{"point": "Inspection - looking/ observing carefully (colour, shape, symmetry, movement)", "marks": 1.25}, {"point": "Palpation - feeling with the hands (texture, temperature, tenderness, masses, pulses)", "marks": 1.25}, {"point": "Percussion - tapping to produce sounds (resonant, dull, tympanic) showing air, fluid or solid tissue", "marks": 1.25}, {"point": "Auscultation - listening with a stethoscope (heart, lung, bowel sounds, bruits)", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are the predisposing factors for non-communicable diseases like hypertension and diabetes?', 'Modifiable (behavioural and metabolic) factors:
1. Unhealthy diet - too much salt (salted butter tea, dried meat, pickles, processed and instant foods), sugar and sugary drinks, refined carbohydrates and saturated or trans fats, and too few fruits and vegetables.
2. Physical inactivity and a sedentary lifestyle, leading to overweight and obesity, especially abdominal (central) obesity, which causes insulin resistance and raised blood pressure.
3. Tobacco use (smoking, chewing) and harmful use of alcohol.
4. Metabolic factors - raised blood lipids, impaired glucose tolerance, psychological stress and poor sleep.
Non-modifiable factors:
5. Increasing age, family history (genetic tendency), ethnicity, and for diabetes a history of gestational diabetes or a large baby; male sex for early hypertension.
Social factors such as urbanisation, low awareness and lack of regular screening also add to the risk.', null, '[{"point": "Unhealthy diet: high salt (e.g. salted butter tea, suja, processed food), high sugar, refined carbohydrates and saturated fat; low fruit and vegetables", "marks": 1}, {"point": "Physical inactivity/ sedentary lifestyle; overweight and obesity (especially abdominal)", "marks": 1}, {"point": "Tobacco use and harmful use of alcohol", "marks": 1}, {"point": "Non-modifiable: increasing age, family history/ genetics, ethnicity; (gestational diabetes, previous high readings)", "marks": 1}, {"point": "Others: stress, poor sleep, dyslipidaemia, urbanisation/ lifestyle change, low awareness and no screening", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Chronic obstructive pulmonary disease
Mr Tenzin is a 55-year-old retired policeman who had been coughing constantly for the last 2 weeks before he was brought to the hospital by his daughter. Lately, he has been having trouble breathing. He described it as difficulty in expiration during breathing. For this reason he asked his daughter to take him to hospital.
Mr Tenzin admits to being a chronic smoker, consuming two packs a day, and drinks alcoholic beverages regularly with his friends. After a thorough examination, his physician ordered a series of sputum tests and other lung tests. Chronic infection was detected in the lungs, most probably due to smoking, which irritates the bronchi and bronchioles. There was also obstruction of the airways, which is responsible for Mr Tenzin''s difficulty in expiration. He was diagnosed with chronic obstructive pulmonary disease (COPD).

1. Define chronic obstructive pulmonary disease (COPD). (3 marks)', 'COPD is a common, preventable and treatable chronic lung disease marked by persistent respiratory symptoms (breathlessness, chronic cough and sputum) and airflow limitation that is not fully reversible and usually gets worse over time. It results from abnormalities of the airways (chronic bronchitis, bronchiolitis) and/or the alveoli (emphysema), usually caused by long exposure to noxious particles or gases, mainly tobacco smoke. Spirometry confirms it: a post-bronchodilator FEV1/FVC ratio below 0.70.', null, '[{"point": "A common, preventable and treatable chronic lung disease with persistent respiratory symptoms (breathlessness, cough, sputum)", "marks": 1}, {"point": "Due to airflow limitation that is not fully reversible and usually progressive, from airway (bronchitis/ bronchiolitis) and/ or alveolar (emphysema) abnormalities", "marks": 1}, {"point": "Caused by long exposure to noxious particles or gases - mainly tobacco smoke; includes chronic bronchitis and emphysema", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2011-case1', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Chronic obstructive pulmonary disease
Mr Tenzin is a 55-year-old retired policeman who had been coughing constantly for the last 2 weeks before he was brought to the hospital by his daughter. Lately, he has been having trouble breathing. He described it as difficulty in expiration during breathing. For this reason he asked his daughter to take him to hospital.
Mr Tenzin admits to being a chronic smoker, consuming two packs a day, and drinks alcoholic beverages regularly with his friends. After a thorough examination, his physician ordered a series of sputum tests and other lung tests. Chronic infection was detected in the lungs, most probably due to smoking, which irritates the bronchi and bronchioles. There was also obstruction of the airways, which is responsible for Mr Tenzin''s difficulty in expiration. He was diagnosed with chronic obstructive pulmonary disease (COPD).

2. Describe the aetiology of COPD. (5 marks)', '1. Cigarette smoking is the main cause (about 80-90% of cases): smoke irritates the airways, causing chronic inflammation, mucus gland enlargement, paralysis of cilia and destruction of alveolar walls by proteases released from inflammatory cells. Passive smoking also contributes.
2. Indoor air pollution - smoke from burning wood or other biomass for cooking and heating in poorly ventilated houses (an important cause in rural Bhutan and among women).
3. Occupational exposure to dusts, chemicals and fumes (mining, quarrying, cement, textiles) and outdoor air pollution.
4. Genetic factors - alpha-1 antitrypsin deficiency, which allows proteases to destroy lung tissue and causes early emphysema.
5. Other factors - repeated respiratory infections in childhood, previous tuberculosis, poor lung growth (low birth weight), asthma and airway hyper-responsiveness, and ageing.', null, '[{"point": "Tobacco smoking - main cause (about 80-90%); also passive smoking", "marks": 1.5}, {"point": "Indoor air pollution - biomass fuel (wood, dung) smoke from cooking/ heating in poorly ventilated houses", "marks": 1}, {"point": "Occupational dusts and chemicals (mining, cement, fumes) and outdoor air pollution", "marks": 1}, {"point": "Genetic: alpha-1 antitrypsin deficiency; others: recurrent childhood respiratory infections/ TB, poor lung growth, ageing, asthma/ airway hyper-responsiveness", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2011-case1', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Chronic obstructive pulmonary disease
Mr Tenzin is a 55-year-old retired policeman who had been coughing constantly for the last 2 weeks before he was brought to the hospital by his daughter. Lately, he has been having trouble breathing. He described it as difficulty in expiration during breathing. For this reason he asked his daughter to take him to hospital.
Mr Tenzin admits to being a chronic smoker, consuming two packs a day, and drinks alcoholic beverages regularly with his friends. After a thorough examination, his physician ordered a series of sputum tests and other lung tests. Chronic infection was detected in the lungs, most probably due to smoking, which irritates the bronchi and bronchioles. There was also obstruction of the airways, which is responsible for Mr Tenzin''s difficulty in expiration. He was diagnosed with chronic obstructive pulmonary disease (COPD).

3. What are the risk behaviours of Mr Tenzin leading to COPD? (2 marks)', '1. Heavy, long-term smoking - two packs (about 40 cigarettes) a day - which is the main cause of his chronic bronchitis and airway obstruction. 2. Regular drinking of alcohol with friends, which weakens the lungs'' defences (cilia, cough reflex, immunity), increases chest infections and is often linked with smoking.', null, '[{"point": "Heavy chronic cigarette smoking - two packs a day (about 40 cigarettes) - the main risk", "marks": 1.5}, {"point": "Regular alcohol drinking with friends (impairs lung defences, increases infection and aspiration risk; often goes with smoking)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2011-case1', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Chronic obstructive pulmonary disease
Mr Tenzin is a 55-year-old retired policeman who had been coughing constantly for the last 2 weeks before he was brought to the hospital by his daughter. Lately, he has been having trouble breathing. He described it as difficulty in expiration during breathing. For this reason he asked his daughter to take him to hospital.
Mr Tenzin admits to being a chronic smoker, consuming two packs a day, and drinks alcoholic beverages regularly with his friends. After a thorough examination, his physician ordered a series of sputum tests and other lung tests. Chronic infection was detected in the lungs, most probably due to smoking, which irritates the bronchi and bronchioles. There was also obstruction of the airways, which is responsible for Mr Tenzin''s difficulty in expiration. He was diagnosed with chronic obstructive pulmonary disease (COPD).

4. Why is Mr Tenzin having difficulty in expiration during breathing? (5 marks)', 'In COPD the main problem is getting air OUT of the lungs:
1. Normal expiration is passive - it depends on the elastic recoil of the lungs. Smoking releases proteases that destroy alveolar walls and elastic fibres (emphysema), so the lungs lose their recoil and air is not pushed out.
2. Chronic inflammation from smoking thickens the walls of the bronchi and bronchioles, and enlarged mucus glands produce excess thick mucus that narrows and plugs the small airways (chronic bronchitis), increasing resistance to airflow.
3. The small airways normally are held open by the alveolar walls attached around them; when these are destroyed, the airways collapse during expiration as pressure in the chest rises (dynamic airway collapse).
4. As a result air is trapped in the lungs (hyperinflation): expiration is prolonged and laboured, he uses accessory muscles and may breathe through pursed lips to keep the airways open.', null, '[{"point": "Expiration is passive and depends on lung elastic recoil; smoking destroys alveolar walls and elastic fibres (emphysema), so recoil is lost", "marks": 1.5}, {"point": "Chronic inflammation thickens the bronchial walls and excess mucus narrows/ blocks the small airways", "marks": 1.5}, {"point": "Without support from surrounding tissue the small airways collapse during expiration (dynamic airway compression), trapping air", "marks": 1}, {"point": "Air trapping/ hyperinflation: prolonged expiration, use of accessory muscles, pursed-lip breathing", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2011-case1', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Chronic obstructive pulmonary disease
Mr Tenzin is a 55-year-old retired policeman who had been coughing constantly for the last 2 weeks before he was brought to the hospital by his daughter. Lately, he has been having trouble breathing. He described it as difficulty in expiration during breathing. For this reason he asked his daughter to take him to hospital.
Mr Tenzin admits to being a chronic smoker, consuming two packs a day, and drinks alcoholic beverages regularly with his friends. After a thorough examination, his physician ordered a series of sputum tests and other lung tests. Chronic infection was detected in the lungs, most probably due to smoking, which irritates the bronchi and bronchioles. There was also obstruction of the airways, which is responsible for Mr Tenzin''s difficulty in expiration. He was diagnosed with chronic obstructive pulmonary disease (COPD).

5. List three nursing diagnoses and the assessment criteria (defining characteristics) for Mr Tenzin. (10 marks)', '1. Ineffective airway clearance related to excessive mucus production, bronchial inflammation and smoking, as evidenced by constant cough for 2 weeks, sputum production and abnormal breath sounds (wheezes, crackles). Assessment: cough, amount and colour of sputum, breath sounds, respiratory rate.
2. Impaired gas exchange / ineffective breathing pattern related to airflow obstruction and air trapping, as evidenced by difficulty in expiration, breathlessness, prolonged expiration, use of accessory muscles, tachypnoea and (on testing) low oxygen saturation or abnormal blood gases. Assessment: rate, depth and pattern of breathing, SpO2, ABG, colour (cyanosis), level of consciousness.
3. Deficient knowledge (or ineffective health maintenance) related to smoking and alcohol use and lack of information about COPD, as evidenced by heavy smoking of two packs a day and regular drinking. Assessment: what he knows about COPD, his readiness to stop smoking, family support. (Activity intolerance related to imbalance between oxygen supply and demand, risk for infection, or imbalanced nutrition are also accepted, with their criteria.)', null, '[{"point": "Ineffective airway clearance related to excess mucus, bronchial inflammation and smoking - evidenced by persistent cough, sputum, abnormal breath sounds (wheeze, crackles)", "marks": 3.5}, {"point": "Ineffective breathing pattern/ impaired gas exchange related to airflow obstruction, air trapping - evidenced by difficulty in expiration, dyspnoea, prolonged expiration, use of accessory muscles, tachypnoea, low SpO2/ abnormal ABG", "marks": 3.5}, {"point": "Third diagnosis with criteria: activity intolerance (fatigue, dyspnoea on exertion), risk for infection, imbalanced nutrition, deficient knowledge/ health-seeking behaviour about smoking cessation, anxiety", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2011-case1', 5, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Chronic obstructive pulmonary disease
Mr Tenzin is a 55-year-old retired policeman who had been coughing constantly for the last 2 weeks before he was brought to the hospital by his daughter. Lately, he has been having trouble breathing. He described it as difficulty in expiration during breathing. For this reason he asked his daughter to take him to hospital.
Mr Tenzin admits to being a chronic smoker, consuming two packs a day, and drinks alcoholic beverages regularly with his friends. After a thorough examination, his physician ordered a series of sputum tests and other lung tests. Chronic infection was detected in the lungs, most probably due to smoking, which irritates the bronchi and bronchioles. There was also obstruction of the airways, which is responsible for Mr Tenzin''s difficulty in expiration. He was diagnosed with chronic obstructive pulmonary disease (COPD).

6. Write the nursing interventions for all the nursing diagnoses listed for Mr Tenzin. (15 marks)', '1. Ineffective airway clearance: place him in a sitting or high Fowler''s position; encourage 2-3 litres of fluid a day (unless restricted) to thin secretions; teach deep breathing and controlled or ''huff'' coughing; give chest physiotherapy (percussion, vibration, postural drainage) and steam inhalation as ordered; suction only if he cannot clear secretions; give bronchodilators, mucolytics and antibiotics as prescribed; monitor the amount, colour and consistency of sputum and the breath sounds; send sputum for culture as ordered.
2. Impaired gas exchange / ineffective breathing pattern: monitor respiratory rate and pattern, SpO2, pulse, colour and level of consciousness, and arterial blood gases as ordered; give low-flow, controlled oxygen as prescribed (target saturation about 88-92%) and watch for carbon dioxide retention (drowsiness, headache, confusion); teach pursed-lip breathing and diaphragmatic breathing to slow breathing and empty the lungs; give nebulised bronchodilators and corticosteroids as ordered; plan rest periods and help with activities so he is not exhausted; keep the room well ventilated and free of smoke.
3. Deficient knowledge / ineffective health maintenance: explain COPD, its cause and that stopping smoking is the most effective way to slow it; give smoking-cessation counselling (brief advice, set a quit date, nicotine replacement if available, quitline/ follow-up) and advise him to stop alcohol; teach correct inhaler use and the purpose of each medicine; advise influenza and pneumococcal vaccination; encourage a nutritious diet with small frequent meals; refer for pulmonary rehabilitation and graded exercise; involve his daughter in the teaching. Evaluate: clear airway, less breathlessness, SpO2 in target, and a commitment to stop smoking.', null, '[{"point": "Airway clearance: high Fowler''s/ sitting position, encourage fluids 2-3 L/day (if no restriction) to thin secretions, controlled/ huff coughing, chest physiotherapy/ postural drainage, steam inhalation, suction if needed, give bronchodilators/ mucolytics/ antibiotics as ordered, monitor sputum and breath sounds", "marks": 5}, {"point": "Gas exchange/ breathing: monitor RR, SpO2, ABG; low-flow controlled oxygen (target SpO2 88-92%) as ordered; pursed-lip and diaphragmatic breathing; nebulised bronchodilators/ steroids; pace activities, rest; watch for CO2 retention (drowsiness, headache)", "marks": 5}, {"point": "Knowledge/ health maintenance: smoking cessation counselling and support, avoid alcohol and smoke/ dust, explain disease and medicines/ inhaler technique, vaccines (influenza, pneumococcal), nutrition, pulmonary rehabilitation, involve daughter (or interventions for the third diagnosis chosen)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2011-case1', 6, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Chronic obstructive pulmonary disease
Mr Tenzin is a 55-year-old retired policeman who had been coughing constantly for the last 2 weeks before he was brought to the hospital by his daughter. Lately, he has been having trouble breathing. He described it as difficulty in expiration during breathing. For this reason he asked his daughter to take him to hospital.
Mr Tenzin admits to being a chronic smoker, consuming two packs a day, and drinks alcoholic beverages regularly with his friends. After a thorough examination, his physician ordered a series of sputum tests and other lung tests. Chronic infection was detected in the lungs, most probably due to smoking, which irritates the bronchi and bronchioles. There was also obstruction of the airways, which is responsible for Mr Tenzin''s difficulty in expiration. He was diagnosed with chronic obstructive pulmonary disease (COPD).

7. What health education would you provide to Mr Tenzin and his family? (10 marks)', '1. Stop smoking completely - this is the single most important step to slow the disease; the family should support him, keep the home smoke-free and help him use cessation services. Stop drinking alcohol.
2. Avoid other irritants: smoke from wood fires or bukhari stoves indoors (keep the kitchen well ventilated), dust, fumes, very cold air and crowded places during flu seasons; wear a mask when needed.
3. Medicines: use inhalers correctly (with a spacer if given), take medicines regularly as prescribed and do not stop them on his own; if home oxygen is prescribed, use it at the ordered flow and never smoke or allow fire near it.
4. Breathing and activity: practise pursed-lip and diaphragmatic breathing and effective coughing; drink enough fluids; eat small, frequent, nutritious high-protein meals; walk and exercise regularly within tolerance and balance activity with rest.
5. Prevent infections: get influenza (yearly) and pneumococcal vaccines, wash hands often and avoid people with colds.
6. Warning signs: return to hospital early if breathlessness increases, sputum becomes yellow, green or bloody or increases, or there is fever, chest pain, swelling of the legs, blue lips or confusion.
7. Attend regular follow-up and pulmonary rehabilitation if available.', null, '[{"point": "Stop smoking completely (most important), avoid second-hand smoke; support/ cessation services; stop alcohol", "marks": 2}, {"point": "Avoid smoke, dust, wood-fire smoke indoors (ventilate kitchen, improved stoves), cold air, crowds/ people with infections; wear mask", "marks": 2}, {"point": "Medicines: correct inhaler/ spacer technique, take as prescribed, home oxygen safety (no smoking/ fire near oxygen) if prescribed", "marks": 2}, {"point": "Breathing exercises (pursed-lip, diaphragmatic), effective coughing, fluids, nutrition (small frequent high-protein meals), regular exercise/ walking within tolerance, rest", "marks": 2}, {"point": "Prevent infection: influenza and pneumococcal vaccines, hand hygiene; recognise warning signs of exacerbation (more breathlessness, change in sputum colour/ amount, fever, confusion, cyanosis) and seek care early; follow-up visits", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2011-case1', 7, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Common bile duct obstruction and cholecystectomy
Mrs X was sent from the emergency ward to the surgical ward with complaints of severe right upper quadrant (RUQ) abdominal pain that radiates to her back. She is nauseated and had a few episodes of vomiting at home. The pain is less intense if she walks around bent forward. The acute onset of pain started after eating pork curry at home. She reports having light-coloured stools for 1 week. Her urine is medium amber in colour. Bowel sounds are audible in all 4 quadrants, and abdominal guarding is noted with RUQ tenderness on palpation. Her sclerae are slightly jaundiced. Her vital signs show blood pressure 170/100 mmHg, pulse rate 126/min, temperature 37.9 °C and respiration 26/min.

1. What are Mrs X''s clinical manifestations, and how do you interpret the meaning of these findings? (10 marks)', '1. Severe right upper quadrant pain radiating to the back, starting after a fatty meal (pork curry), with nausea and vomiting: typical of biliary colic or acute cholecystitis from gallstones - fat releases cholecystokinin, the gallbladder contracts against a stone and becomes inflamed. Pain eased by bending forward can also point to pancreatic involvement (gallstone pancreatitis), so pancreatic enzymes should be checked.
2. Light (clay-coloured) stools for a week: bile is not reaching the intestine, which means the common bile duct is obstructed (stercobilin is missing).
3. Dark amber urine and slightly yellow sclerae: conjugated bilirubin is backing up into the blood and being excreted in the urine - obstructive (post-hepatic) jaundice.
4. RUQ tenderness with guarding (and probably a positive Murphy''s sign): inflammation of the gallbladder with local peritoneal irritation. Bowel sounds are present, so there is no ileus.
5. Temperature 37.9 °C, pulse 126/min and respirations 26/min: inflammation or infection (acute cholecystitis; fever with jaundice and pain also raises concern for cholangitis - Charcot''s triad), plus pain, anxiety and possible fluid loss from vomiting. Blood pressure 170/100 mmHg may be due to severe pain and anxiety or to undiagnosed hypertension and must be rechecked once pain is controlled.', null, '[{"point": "Severe RUQ pain radiating to the back after a fatty meal (pork curry), nausea, vomiting - biliary colic/ acute cholecystitis from gallstones (fat stimulates CCK and gallbladder contraction against a stone)", "marks": 2}, {"point": "Light (clay)-coloured stools for a week - no bile reaching the gut (obstruction of the common bile duct)", "marks": 2}, {"point": "Dark amber urine and yellow sclerae - conjugated bilirubin rising in blood and excreted in urine: obstructive jaundice", "marks": 2}, {"point": "RUQ tenderness with guarding - inflamed gallbladder/ peritoneal irritation (Murphy''s sign); pain eased bending forward may suggest pancreatic involvement (gallstone pancreatitis - check lipase)", "marks": 2}, {"point": "Fever 37.9 °C, pulse 126, RR 26 - inflammation/ infection (cholecystitis or cholangitis), pain, possible dehydration; BP 170/100 - pain/ anxiety or underlying hypertension, needs monitoring", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2011-case2', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Common bile duct obstruction and cholecystectomy
Mrs X was sent from the emergency ward to the surgical ward with complaints of severe right upper quadrant (RUQ) abdominal pain that radiates to her back. She is nauseated and had a few episodes of vomiting at home. The pain is less intense if she walks around bent forward. The acute onset of pain started after eating pork curry at home. She reports having light-coloured stools for 1 week. Her urine is medium amber in colour. Bowel sounds are audible in all 4 quadrants, and abdominal guarding is noted with RUQ tenderness on palpation. Her sclerae are slightly jaundiced. Her vital signs show blood pressure 170/100 mmHg, pulse rate 126/min, temperature 37.9 °C and respiration 26/min.

2. What laboratory and diagnostic studies need to be ordered for her? (5 marks)', 'Laboratory: complete blood count (raised white cells with infection); liver function tests - total and direct (conjugated) bilirubin, alkaline phosphatase and GGT (raised in obstruction), AST and ALT; serum amylase and lipase (to rule out gallstone pancreatitis); urea, creatinine and electrolytes (vomiting); blood glucose; prothrombin time/INR (vitamin K absorption is reduced in obstructive jaundice); blood culture if fever is high; blood grouping and crossmatch before surgery; urine for bilirubin and a pregnancy test if she is of child-bearing age.
Diagnostic imaging: abdominal ultrasound first (gallstones, thickened gallbladder wall, dilated common bile duct); MRCP to show common bile duct stones; ERCP, which can also remove stones; CT scan if complications are suspected; HIDA scan if the diagnosis is unclear. Pre-operative ECG and chest x-ray as indicated.', null, '[{"point": "Blood: CBC (WBC raised in infection), liver function tests - total/ direct bilirubin, ALP, GGT, AST/ ALT", "marks": 1.5}, {"point": "Serum amylase/ lipase (pancreatitis), urea/ creatinine and electrolytes, blood glucose, coagulation (PT/ INR), blood culture if febrile, group and crossmatch", "marks": 1.5}, {"point": "Imaging: abdominal ultrasound (first choice - stones, gallbladder wall thickening, dilated CBD); MRCP, ERCP (diagnostic and therapeutic), CT abdomen, HIDA scan; ECG/ chest x-ray before surgery; urine for bilirubin, pregnancy test if relevant", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2011-case2', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Common bile duct obstruction and cholecystectomy
Mrs X was sent from the emergency ward to the surgical ward with complaints of severe right upper quadrant (RUQ) abdominal pain that radiates to her back. She is nauseated and had a few episodes of vomiting at home. The pain is less intense if she walks around bent forward. The acute onset of pain started after eating pork curry at home. She reports having light-coloured stools for 1 week. Her urine is medium amber in colour. Bowel sounds are audible in all 4 quadrants, and abdominal guarding is noted with RUQ tenderness on palpation. Her sclerae are slightly jaundiced. Her vital signs show blood pressure 170/100 mmHg, pulse rate 126/min, temperature 37.9 °C and respiration 26/min.

3. Upon arrival to the ward, what are the nurse''s assessment priorities? (5 marks)', '1. Airway, breathing and circulation - a full set of vital signs and oxygen saturation, looking for signs of sepsis or shock (her pulse is 126, respirations 26 and she is febrile); recheck the high blood pressure.
2. Pain - location, severity on a 0-10 scale, radiation and character, and response to analgesia given as ordered.
3. Abdomen - tenderness, guarding, rigidity, distension, bowel sounds and Murphy''s sign, to detect worsening inflammation or peritonitis.
4. Fluid and electrolyte status - vomiting, hydration (mucous membranes, skin turgor), urine output and intake-output chart; secure IV access and keep her nil by mouth as ordered.
5. Signs of obstruction and complications - jaundice of skin and sclerae, colour of urine and stools, itching, bleeding tendency and level of consciousness; also allergies, medical history and medicines in preparation for surgery.', null, '[{"point": "Airway, breathing, circulation: vital signs (pulse 126, RR 26, BP 170/100, temp), SpO2, signs of shock/ sepsis", "marks": 1.5}, {"point": "Pain assessment: site, severity (0-10), radiation, character; give analgesia as ordered", "marks": 1}, {"point": "Abdominal assessment: tenderness, guarding, rigidity, distension, bowel sounds, Murphy''s sign", "marks": 1}, {"point": "Fluid and electrolyte status: vomiting, intake-output, hydration, IV access; jaundice, stool/ urine colour, mental status, allergies, NPO status", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2011-case2', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Common bile duct obstruction and cholecystectomy
Mrs X was sent from the emergency ward to the surgical ward with complaints of severe right upper quadrant (RUQ) abdominal pain that radiates to her back. She is nauseated and had a few episodes of vomiting at home. The pain is less intense if she walks around bent forward. The acute onset of pain started after eating pork curry at home. She reports having light-coloured stools for 1 week. Her urine is medium amber in colour. Bowel sounds are audible in all 4 quadrants, and abdominal guarding is noted with RUQ tenderness on palpation. Her sclerae are slightly jaundiced. Her vital signs show blood pressure 170/100 mmHg, pulse rate 126/min, temperature 37.9 °C and respiration 26/min.

4. What data found in the assessment above are consistent with common bile duct obstruction, and why? (5 marks)', '1. Yellow (jaundiced) sclerae - bile cannot flow from the liver into the duodenum, so conjugated bilirubin backs up into the blood and is deposited in tissues. 2. Dark, medium amber urine - conjugated bilirubin is water-soluble and is excreted by the kidneys, darkening the urine. 3. Light-coloured (clay) stools for 1 week - no bile pigment (stercobilin) reaches the intestine to colour the stool. 4. RUQ pain after a fatty meal is consistent with a gallstone that has moved into the common bile duct. (Itching from bile salts in the skin may also occur.)', null, '[{"point": "Jaundiced sclerae - conjugated bilirubin cannot drain into the duodenum, backs up into the blood", "marks": 1.5}, {"point": "Dark (medium amber) urine - water-soluble conjugated bilirubin is excreted by the kidneys", "marks": 1.5}, {"point": "Light/ clay-coloured stools for 1 week - no bile pigment (stercobilin) reaching the intestine", "marks": 1.5}, {"point": "RUQ pain after a fatty meal - stone in the biliary tree", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2011-case2', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Common bile duct obstruction and cholecystectomy
Mrs X was sent from the emergency ward to the surgical ward with complaints of severe right upper quadrant (RUQ) abdominal pain that radiates to her back. She is nauseated and had a few episodes of vomiting at home. The pain is less intense if she walks around bent forward. The acute onset of pain started after eating pork curry at home. She reports having light-coloured stools for 1 week. Her urine is medium amber in colour. Bowel sounds are audible in all 4 quadrants, and abdominal guarding is noted with RUQ tenderness on palpation. Her sclerae are slightly jaundiced. Her vital signs show blood pressure 170/100 mmHg, pulse rate 126/min, temperature 37.9 °C and respiration 26/min.

5. List four pre-operative preparations that need to be done, and why. (5 marks)', '1. Informed consent - after the surgeon explains the operation; it is a legal and ethical requirement, and explanation reduces her anxiety.
2. Nil by mouth (usually 6-8 hours for food) as ordered - to prevent vomiting and aspiration during anaesthesia; keep IV fluids running.
3. Correct fluid, electrolyte and clotting problems - IV fluids and electrolytes for vomiting, vitamin K injection if the INR is prolonged (fat-soluble vitamin K is poorly absorbed in obstructive jaundice), prophylactic antibiotics as ordered, and blood grouping and crossmatch - to reduce bleeding and infection risk.
4. Physical preparation and teaching - skin preparation (hair clipping if needed), bath, empty the bladder, remove jewellery, dentures and nail polish, check the identity band, give the pre-medication on time, and teach deep breathing, coughing and leg exercises to prevent chest complications and deep vein thrombosis after surgery.', null, '[{"point": "Informed consent after explanation - legal and ethical requirement, reduces anxiety", "marks": 1.25}, {"point": "NPO (nil by mouth) as ordered, usually 6-8 h for solids - prevents aspiration under anaesthesia", "marks": 1.25}, {"point": "Correct fluids/ electrolytes and coagulation: IV fluids, vitamin K for raised INR in obstructive jaundice, investigations, group and crossmatch, antibiotics as ordered", "marks": 1.25}, {"point": "Physical preparation: skin preparation/ hair clipping, bladder emptied, remove jewellery/ dentures, ID band, pre-medication, teach deep breathing/ coughing and leg exercises (prevent atelectasis/ DVT)", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2011-case2', 5, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Common bile duct obstruction and cholecystectomy
Mrs X was sent from the emergency ward to the surgical ward with complaints of severe right upper quadrant (RUQ) abdominal pain that radiates to her back. She is nauseated and had a few episodes of vomiting at home. The pain is less intense if she walks around bent forward. The acute onset of pain started after eating pork curry at home. She reports having light-coloured stools for 1 week. Her urine is medium amber in colour. Bowel sounds are audible in all 4 quadrants, and abdominal guarding is noted with RUQ tenderness on palpation. Her sclerae are slightly jaundiced. Her vital signs show blood pressure 170/100 mmHg, pulse rate 126/min, temperature 37.9 °C and respiration 26/min.

6. Why is a drain inserted during surgery? Describe the drainage you would expect to find post-operatively in this case. (5 marks)', 'Purpose: a drain (e.g. a closed suction drain in the gallbladder bed) is placed to remove blood, serous fluid and any bile that collects in the subhepatic space, so that a haematoma, bile collection (biloma) or abscess does not form, and to give early warning of bleeding or a bile leak. Because her common bile duct was obstructed, the surgeon may also explore the duct and place a T-tube, which drains bile and keeps the duct open while swelling settles.
Expected drainage: from a wound drain - a small amount of serosanguineous (blood-tinged) fluid at first, becoming serous and decreasing over 24-72 hours. From a T-tube - bile, greenish-brown, often 300-500 mL in the first 24 hours, gradually decreasing as bile flows into the duodenum again.
Report at once: bright red blood or large volumes, sudden increase of bile from a wound drain (bile leak), cloudy or foul-smelling drainage, or a sudden stop of drainage with pain.', null, '[{"point": "Purpose: remove blood, serous fluid and bile from the gallbladder bed/ subhepatic space, prevent collection (haematoma, biloma, abscess); detect early bile leak or bleeding; (T-tube after CBD exploration drains bile and keeps the duct open)", "marks": 2.5}, {"point": "Expected: small amount serosanguineous (blood-tinged) fluid at first, becoming serous and decreasing over 24-72 h; if T-tube, bile drainage greenish-brown, about 300-500 mL in the first 24 h, decreasing as the duct opens", "marks": 1.5}, {"point": "Report: frank blood or large volumes, sudden increase of bile, cloudy/ foul drainage, or sudden stop with pain", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2011-case2', 6, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Common bile duct obstruction and cholecystectomy
Mrs X was sent from the emergency ward to the surgical ward with complaints of severe right upper quadrant (RUQ) abdominal pain that radiates to her back. She is nauseated and had a few episodes of vomiting at home. The pain is less intense if she walks around bent forward. The acute onset of pain started after eating pork curry at home. She reports having light-coloured stools for 1 week. Her urine is medium amber in colour. Bowel sounds are audible in all 4 quadrants, and abdominal guarding is noted with RUQ tenderness on palpation. Her sclerae are slightly jaundiced. Her vital signs show blood pressure 170/100 mmHg, pulse rate 126/min, temperature 37.9 °C and respiration 26/min.

7. Mrs X undergoes a cholecystectomy. Her estimated blood loss during surgery was minimal (100 mL). She has a nasogastric tube in place for intermittent low wall suction. What are the nursing care priorities for post-operative management of the nasogastric tube? (5 marks)', '1. Position and patency: check tube placement (aspirate, pH, marking at the nostril) and secure it; keep suction at the ordered low intermittent setting; irrigate only as ordered with normal saline; check that the tube is not kinked or blocked and that the stomach is not distended.
2. Monitor drainage: record the amount, colour and consistency of gastric drainage every shift and include it in the intake and output chart; report bright red blood, coffee-ground material or unusually large volumes.
3. Fluid and electrolyte balance: she is nil by mouth, so maintain IV fluids as prescribed and monitor electrolytes (loss of potassium, chloride and acid can cause hypokalaemia and metabolic alkalosis) and signs of dehydration.
4. Comfort and safety: frequent mouth care and nostril care (cleaning, lubrication, prevent pressure sores), keep the head of the bed raised to about 30 degrees to prevent aspiration, and assess bowel sounds and passage of flatus so the tube can be removed when gut function returns.', null, '[{"point": "Ensure correct position and patency: check placement, secure tube, keep suction at ordered low intermittent setting, irrigate with normal saline only as ordered", "marks": 1.5}, {"point": "Monitor and record drainage amount, colour, consistency; intake-output; report blood or large volumes", "marks": 1.5}, {"point": "Fluid and electrolyte balance: IV replacement, monitor electrolytes (K+, Cl-) and signs of alkalosis/ dehydration; NPO", "marks": 1}, {"point": "Comfort and safety: nostril and mouth care, keep head raised 30 degrees (aspiration), check bowel sounds/ flatus for removal", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2011-case2', 7, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Common bile duct obstruction and cholecystectomy
Mrs X was sent from the emergency ward to the surgical ward with complaints of severe right upper quadrant (RUQ) abdominal pain that radiates to her back. She is nauseated and had a few episodes of vomiting at home. The pain is less intense if she walks around bent forward. The acute onset of pain started after eating pork curry at home. She reports having light-coloured stools for 1 week. Her urine is medium amber in colour. Bowel sounds are audible in all 4 quadrants, and abdominal guarding is noted with RUQ tenderness on palpation. Her sclerae are slightly jaundiced. Her vital signs show blood pressure 170/100 mmHg, pulse rate 126/min, temperature 37.9 °C and respiration 26/min.

8. Mrs X spikes a temperature of 39.8 °C. She is started on broad-spectrum antibiotics: imipenem (Primaxin) 500 mg intravenously every 6 hours. What would a nurse do before administering the antibiotics? (5 marks)', '1. Check the prescription and the rights of medication - right patient (identity band), drug, dose, route and time - and the drug''s expiry.
2. Ask about allergies, particularly to penicillins, cephalosporins or carbapenems (cross-sensitivity), and about a history of seizures, because imipenem can lower the seizure threshold.
3. Collect specimens for culture before the first dose, as ordered - blood cultures, drain or wound fluid, urine - so the organism and its sensitivity can be found.
4. Check kidney function (creatinine), because the dose of imipenem is reduced in renal impairment, and check the IV site for patency and signs of phlebitis.
5. Prepare the drug correctly - reconstitute and dilute as directed and infuse 500 mg over about 20-30 minutes (not as a push) - and record baseline vital signs so the response and any reaction can be monitored.', null, '[{"point": "Check the order and the rights of medication (patient, drug, dose, route, time); identify the patient", "marks": 1}, {"point": "Ask about allergies - especially penicillins/ cephalosporins/ carbapenems (cross-sensitivity), history of seizures (imipenem lowers seizure threshold)", "marks": 1.5}, {"point": "Collect specimens for culture BEFORE the first dose: blood cultures, wound/ drain fluid, urine as ordered", "marks": 1.5}, {"point": "Check renal function (dose adjusted), IV site patency; reconstitute/ dilute correctly and infuse over 20-30 min (or 40-60 min) as directed; record baseline vital signs", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2011-case2', 8, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Common bile duct obstruction and cholecystectomy
Mrs X was sent from the emergency ward to the surgical ward with complaints of severe right upper quadrant (RUQ) abdominal pain that radiates to her back. She is nauseated and had a few episodes of vomiting at home. The pain is less intense if she walks around bent forward. The acute onset of pain started after eating pork curry at home. She reports having light-coloured stools for 1 week. Her urine is medium amber in colour. Bowel sounds are audible in all 4 quadrants, and abdominal guarding is noted with RUQ tenderness on palpation. Her sclerae are slightly jaundiced. Her vital signs show blood pressure 170/100 mmHg, pulse rate 126/min, temperature 37.9 °C and respiration 26/min.

9. Mrs X recovers uneventfully and will be discharged with the drain in place. Develop a teaching plan for her. (5 marks)', 'Goal: Mrs X and her family will care for the drain safely and recognise complications.
1. Drain care: wash hands before and after handling; keep the drain secured and the bag below the insertion site, without kinks or pulling; empty the bag at the same time each day and record the amount and colour; clean the site and change the dressing as taught; keep the site dry when bathing (sponge bath).
2. Warning signs - report at once: fever or chills, increasing pain, redness, swelling or pus at the site, a sudden increase or change in drainage (more bile, blood or foul smell), the drain falling out, or yellow eyes, dark urine or pale stools again.
3. Activity and wound: walk daily and increase activity gradually; avoid heavy lifting for 4-6 weeks; keep the incision clean and dry.
4. Diet and medicines: a low-fat, light diet at first, then a normal balanced diet in small frequent meals with plenty of fluids; take analgesics and complete any antibiotics as prescribed.
5. Follow-up: attend the clinic on the given date for review and drain removal. Use teach-back and a demonstration by Mrs X or her family to confirm understanding.', null, '[{"point": "Drain care: keep drain and bag below the insertion site, secured, no kinks; empty and record amount/ colour daily; hand hygiene; clean the site and change dressing as taught; keep dry", "marks": 1.5}, {"point": "Warning signs to report: fever, increased pain, redness/ swelling/ pus at site, sudden increase or change in drainage (bile, blood, foul smell), drain falls out, jaundice, clay stools/ dark urine", "marks": 1.5}, {"point": "Activity, wound and diet: no heavy lifting for 4-6 weeks, gradual walking; low-fat diet initially then normal, small frequent meals, fluids; medicines/ analgesics, complete antibiotics", "marks": 1}, {"point": "Follow-up appointment for drain removal/ review; involve family; teach-back to check understanding", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Nursing", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2011-case2', 9, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient on long-acting fluphenazine decanoate injections develops a shuffling gait, a mask-like face and a fine tremor of the hands. The nurse recognises these as signs of', null, 'First-generation antipsychotics block dopamine in the basal ganglia, causing drug-induced parkinsonism; it is treated by reducing the dose or with an anticholinergic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Serotonin syndrome', false, 1), ('B', 'Tardive dyskinesia', false, 2), ('C', 'Neuroleptic malignant syndrome', false, 3), ('D', 'Pseudoparkinsonism (an extrapyramidal side effect)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two hours after abdominal surgery, which finding should the nurse report to the surgeon at once?', null, 'Low blood pressure, a fast pulse and cool clammy skin suggest hypovolaemic shock from bleeding; the other findings are expected soon after surgery.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A small amount of serosanguineous drainage on the dressing', false, 1), ('B', 'Incisional pain of 4 on a 0-10 scale', false, 2), ('C', 'Blood pressure 86/50 mmHg, pulse 124/min and cool, clammy skin', true, 3), ('D', 'Temperature of 37.4 °C', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient is started on doxycycline. Which instruction should the nurse include in the teaching?', null, 'Tetracyclines such as doxycycline cause photosensitivity; they are taken with a full glass of water, not with milk, while upright, for the full course.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lie down immediately after swallowing the capsule', false, 1), ('B', 'Stop the drug as soon as the fever settles', false, 2), ('C', 'Avoid direct sunlight and use sunscreen and protective clothing', true, 3), ('D', 'Take each dose with a glass of milk', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which question best helps the nurse assess a patient''s usual coping strategies?', null, 'Asking how the patient handled earlier stress shows the coping methods they use and the strengths the nurse can build on.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Do you have anyone to take you home?', false, 1), ('B', 'What have you done in the past when you were under a lot of stress?', true, 2), ('C', 'Do you understand your diagnosis?', false, 3), ('D', 'How are you feeling right now?', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which instruction is most appropriate for the parents of a child with atopic dermatitis (eczema)?', null, 'Emollients restore the skin barrier and reduce itching; hot water, perfumed soap, wool and scratching all make eczema worse.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bathe the child in hot water with perfumed soap', false, 1), ('B', 'Apply an emollient (moisturiser) right after bathing, at least twice a day', true, 2), ('C', 'Dress the child in woollen clothing', false, 3), ('D', 'Let the child scratch to relieve the itching', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which instruction should the nurse give a patient going home after cataract surgery?', null, 'Bending, lifting, straining and rubbing raise intraocular pressure or injure the eye; the shield is worn at night and the prescribed drops are used.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Remove the eye shield at night', false, 1), ('B', 'Sleep lying on the operated side', false, 2), ('C', 'Avoid bending below the waist, heavy lifting and rubbing the eye', true, 3), ('D', 'Do not use any eye drops for two weeks', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
commit;

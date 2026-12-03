-- ME Paper III (Technical, Nursing): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'nursing', 'Nursing' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'nursing') is null then raise exception 'unknown specialisation nursing'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The following clients present to the emergency department at the same time. Which should the nurse schedule to be seen first?', null, 'Severe headache, vomiting and neck stiffness suggest meningitis (or subarachnoid haemorrhage) - a life-threatening emergency seen first.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '38 year old with sore throat, fever, and swollen lymph glands.', false, 1), ('B', '40 year old with severe headache, vomiting and stiff neck.', true, 2), ('C', '44 year old limping on a very swollen bruised ankle.', false, 3), ('D', '25 year old with headache and fever.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient has recently experienced a myocardial infarction (MI) within the last 4 hours. Which of the following medications would most likely be administered?', null, 'Within the first hours of an MI a thrombolytic such as streptokinase dissolves the coronary clot (where PCI is not available).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Acetaminophen.', false, 1), ('B', 'Atropine.', false, 2), ('C', 'Warfarin.', false, 3), ('D', 'Streptokinase.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'After receiving report on four clients at 7am, what should the nurse complete first?', null, 'A potassium of 5.9 mmol/L (hyperkalaemia) can cause dangerous arrhythmias and must be reported to the physician at once.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Call a potassium level of 5.9 to the attention of the physician.', true, 1), ('B', 'Call physician to report antiemetic for client who has been vomiting.', false, 2), ('C', 'Notify family of a client who needs to be transferred to ICU for chest pain.', false, 3), ('D', 'Begin routine assessment rounds, starting with the sickest client.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient has been hospitalized with pneumonia and is about to be discharged. A nurse provides discharge instructions to the patient and his family. Which misunderstanding by the family indicates the need for more detailed information?', null, 'Antibiotics must be taken for the full prescribed course even when symptoms resolve, to prevent relapse and resistance.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The patient should resume a normal diet with emphasis on nutritious, healthy foods.', false, 1), ('B', 'The patient may discontinue the prescribed course of oral antibiotics once the symptoms have completely resolved.', true, 2), ('C', 'The patient should continue use of the incentive spirometer to keep airways open and free of secretions.', false, 3), ('D', 'The patient may resume normal home activities as tolerated but should avoid physical exertion and get adequate rest.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The charge nurse on the cardiac unit is planning assignments for the day. Which of the following is the most appropriate assignment for the staff nurse that has been reassigned from labor and delivery?', null, 'A nurse from another specialty should get the stable patient; the new MI, unstable angina and fresh valve patients need experienced cardiac nurses.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A one-week postoperative coronary bypass patient, who is being evaluated for placement of a pacemaker prior to discharge.', true, 1), ('B', 'A patient with unstable angina being closely monitored for pain and medication titration.', false, 2), ('C', 'A post-operative valve replacement patient who was recently admitted to the unit because all surgical beds were filled.', false, 3), ('D', 'A suspected myocardial infarction patient on telemetry, just admitted from the Emergency Department and scheduled for an angiogram.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse cares for a patient who has a nasogastric tube attached to low suction because of a suspected bowel obstruction. Which of the following arterial blood gas results might be expected in this patient?', null, 'Nasogastric suction removes gastric acid, causing metabolic alkalosis (high pH) with compensatory CO2 retention.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'pH 7.38, PCO2 36 mm Hg.', false, 1), ('B', 'pH 7.52, PCO2 54 mm Hg.', true, 2), ('C', 'pH 7.25, PCO2 25 mm Hg.', false, 3), ('D', 'pH 7.42, PCO2 40 mm Hg.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As the nurse in-charge, you are reviewing client messages for a return call. Which client should the nurse call back first?', null, 'Facial oedema at 36 weeks may signal pre-eclampsia, which needs urgent assessment; the others are common in pregnancy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A client 20 weeks gestation complaining of white, thick vaginal discharge.', false, 1), ('B', 'A client 24 weeks gestation complaining of urinary frequency.', false, 2), ('C', 'A client 36 weeks gestation complaining of facial edema.', true, 3), ('D', 'A client 12 weeks gestation who had five episodes of vomiting in 36 hours.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient is admitted to the hospital for routine elective surgery. Included in the list of current medications is Coumadin (warfarin) at a high dose. Concerned about the possible effects of the drug, particularly in a patient scheduled for surgery, the nurse anticipates which of the following actions?', null, 'PT/INR shows how anticoagulated the patient is before surgery; vitamin K or other action follows the result and the doctor''s order.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Administer vitamin K.', false, 1), ('B', 'Cancel the surgery after the patient reports stopping the Coumadin one week previously.', false, 2), ('C', 'Draw a blood sample for prothrombin (PT) and international normalized ratio (INR) level.', true, 3), ('D', 'Draw a blood sample for type and crossmatch and request blood from the blood bank.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse is counseling the mother of a newborn infant with hyperbilirubinemia. Which of the following instructions by the nurse is NOT correct?', null, 'A jaundiced baby should not be kept in a dim place: exposure to light (and phototherapy if ordered) helps break down bilirubin.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Keep the baby quiet and swaddled, and place the bassinet in a dimly lit area.', true, 1), ('B', 'Continue to breastfeed frequently, at least every 2-4 hours.', false, 2), ('C', 'Follow up with the infant''s physician within 72 hours of discharge for a recheck of the serum bilirubin and exam.', false, 3), ('D', 'Watch for signs of dehydration, including decreased urinary output and changes in skin turgor.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A hospitalized patient is receiving packed red blood cells (PRBCs) for treatment of severe anemia. Which of the following is the most accurate statement?', null, 'Most severe (acute haemolytic) reactions start within the first 15 minutes, so the nurse stays with the patient then.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'PRBCs should be flushed with a 5% dextrose solution.', false, 1), ('B', 'PRBCs are best infused slowly through a 20-gauge IV catheter.', false, 2), ('C', 'Transfusion reaction is most likely immediately after the infusion is completed.', false, 3), ('D', 'A nurse should remain in the room during the first 15 minutes of infusion.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse is caring for a patient with acute lymphoblastic leukemia (ALL). Which of the following is the most likely age range of the patient?', null, 'ALL is the commonest childhood cancer, with a peak at about 2-5 years; most patients are young children.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '45-55 years.', false, 1), ('B', 'over 60 years.', false, 2), ('C', '25-35 years.', false, 3), ('D', '3-10 years.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient tells you that her urine is starting to look discolored. If you believe this change is due to medication, which of the following patient''s medication does not cause urine discoloration?', null, 'Sulfasalazine (orange-yellow), levodopa (dark) and phenolphthalein (pink-red in alkaline urine) colour the urine; aspirin does not.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Aspirin', true, 1), ('B', 'Sulfasalazine', false, 2), ('C', 'Levodopa', false, 3), ('D', 'Phenolphthalein', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient is scheduled for a magnetic resonance imaging (MRI) scan for suspected lung cancer. Which of the following is a contraindication to the study for this patient?', null, 'A pacemaker is a contraindication to MRI because the strong magnetic field can disturb or damage it (unless MRI-conditional).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The patient suffers from claustrophobia.', false, 1), ('B', 'The patient takes anti-psychotic medication.', false, 2), ('C', 'The patient has a pacemaker.', true, 3), ('D', 'The patient is allergic to shellfish.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient who has been diagnosed with vasospastic disorder (Raynaud''s disease) complains of cold and stiffness in the fingers. Which of the following descriptions is most likely to fit the patient?', null, 'Raynaud''s disease (primary) is most common in young women.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'An elderly man.', false, 1), ('B', 'An elderly woman.', false, 2), ('C', 'A young woman.', true, 3), ('D', 'An adolescent male.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following conditions most commonly causes acute glomerulonephritis?', null, 'Acute (post-streptococcal) glomerulonephritis follows a group A beta-haemolytic streptococcal throat or skin infection by 1-3 weeks.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Viral infection of the glomeruli.', false, 1), ('B', 'Prior infection with group A Streptococcus within the past 10-14 days.', true, 2), ('C', 'A congenital condition leading to renal dysfunction.', false, 3), ('D', 'Nephrotic syndrome.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 34 year old female has recently been diagnosed with an autoimmune disease. She has also recently discovered that she is pregnant. Which of the following is the only immunoglobulin that will provide protection to the fetus in the womb?', null, 'IgG is the only immunoglobulin that crosses the placenta, giving the foetus passive immunity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'IgD', false, 1), ('B', 'IgE', false, 2), ('C', 'IgA', false, 3), ('D', 'IgG', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A child weighing 30 kg arrives at the clinic with diffuse itching as the result of an allergic reaction to an insect bite. Diphenhydramine (Benadryl) 25 mg 3 times a day is prescribed. The correct pediatric dose is 5 mg/kg/day. Which of the following best describes the prescribed drug dose?', null, 'Correct dose = 5 mg x 30 kg = 150 mg/day; 25 mg x 3 = 75 mg/day, so the prescribed dose is too low.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The dose is too high.', false, 1), ('B', 'It is the correct dose.', false, 2), ('C', 'The dose is too low.', true, 3), ('D', 'The dose should be increased or decreased, depending on the symptoms.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A child is admitted to the hospital with a diagnosis of Wilm''s tumor, stage II. Which of the following statements most accurately describes this stage?', null, 'Stage II Wilms'' tumour has spread beyond the kidney (e.g. into the renal sinus or perirenal tissue) but was completely removed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The tumor extended beyond the kidney but was completely resected.', true, 1), ('B', 'The tumor has spread into the abdominal cavity and cannot be resected.', false, 2), ('C', 'The tumor did not extend beyond the kidney and was completely resected.', false, 3), ('D', 'The tumor is less than 3 cm. in size and requires no chemotherapy.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient is admitted to the oncology unit for diagnosis of suspected Hodgkin''s disease. Which of the following symptoms is typical of Hodgkin''s disease?', null, 'Hodgkin''s disease typically has painless lymphadenopathy with ''B'' symptoms - night sweats, fever, weight loss - and fatigue.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nausea and vomiting.', false, 1), ('B', 'Painful cervical lymph nodes.', false, 2), ('C', 'Weight gain.', false, 3), ('D', 'Night sweats and fatigue.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The innermost layer of a blood vessel is lined with ______ cells', null, 'The tunica intima is lined by endothelium, a simple squamous epithelium.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stratified cuboidal epithelium.', false, 1), ('B', 'Simple squamous.', true, 2), ('C', 'Stratified squamous.', false, 3), ('D', 'Simple cuboidal epithelium.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A child is admitted to the hospital with an uncontrolled seizure disorder. The admitting physician writes orders for actions to be taken in the event of a seizure. Which of the following actions would NOT be included?', null, 'Limbs must never be restrained during a seizure (risk of injury); notify the doctor, turn on the side and give rectal diazepam as ordered.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Restrain the patient''s limbs.', true, 1), ('B', 'Notify the physician.', false, 2), ('C', 'Administer rectal diazepam.', false, 3), ('D', 'Position the patient on his/her side with the head flexed forward.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A newly diagnosed 8-year-old child with type I diabetes mellitus and his mother are receiving diabetes education prior to discharge. The physician has prescribed Glucagon for emergency use. The mother asks the purpose of this medication. Which of the following statements by the nurse is correct?', null, 'Glucagon raises blood glucose; it is given for severe hypoglycaemia when the child cannot take sugar by mouth.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Glucagon enhances the effect of insulin in case the blood sugar remains high one hour after injection.', false, 1), ('B', 'Glucagon treats lipoatrophy from insulin injections.', false, 2), ('C', 'Glucagon prolongs the effect of insulin, allowing fewer injections.', false, 3), ('D', 'Glucagon treats hypoglycemia resulting from insulin overdose.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient arrives at the emergency department complaining of mid-sternal chest pain. Which of the following nursing action should take priority?', null, 'In chest pain a 12-lead ECG should be done within 10 minutes of arrival to detect ST-elevation MI and start treatment quickly.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A complete history with emphasis on preceding events.', false, 1), ('B', 'An electrocardiogram.', true, 2), ('C', 'Careful assessment of vital signs.', false, 3), ('D', 'Chest exam with auscultation.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse is performing routine assessment of an IV site in a patient receiving both IV fluids and medications through the line. Which of the following would indicate the need for discontinuation of the IV line as the next nursing action?', null, 'Redness, warmth and pain along the vein above the site mean phlebitis: stop the infusion and remove the cannula.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The area proximal to the insertion site is reddened, warm, and painful.', true, 1), ('B', 'The IV solution is infusing too slowly, particularly when the limb is elevated', false, 2), ('C', 'A hematoma is visible in the area of the IV insertion site.', false, 3), ('D', 'The patient complains of pain on movement.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following documents specifically addresses the nurse''s use of the nursing process?', null, 'Standards of Nursing Practice (e.g. ANA standards) are organised around the steps of the nursing process.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Code for Nurses.', false, 1), ('B', 'Standards of Nursing Practice.', true, 2), ('C', 'Hospital Philosophy of Nursing.', false, 3), ('D', 'Patient''s Bill of Rights.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following supplies the muscles of the perineum?', null, 'The pudendal nerve (S2-S4) supplies the perineal muscles and external sphincters.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Femoral nerve.', false, 1), ('B', 'Tibial nerve.', false, 2), ('C', 'Pudendal nerve.', true, 3), ('D', 'Sciatic nerve.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on nasogastric tubes.

a) Define nasogastric tube insertion. (1 mark)', 'a) Nasogastric tube insertion is the passing of a flexible tube through a nostril, the nasopharynx and the oesophagus into the stomach, for feeding (gavage), giving medicines, aspirating (draining) stomach contents or lavage.', null, '[{"point": "Passing a flexible tube through the nostril, down the nasopharynx and oesophagus into the stomach (for feeding, drug giving, drainage or lavage)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-s1', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on nasogastric tubes.

b) List down four indications for nasogastric gavage. (4 marks)', 'b) Nasogastric gavage (tube feeding) is indicated when a patient has a working gut but cannot take enough food by mouth, for example: 1. patients who cannot swallow safely - unconscious or comatose patients, stroke with dysphagia; 2. after surgery or injury to the mouth, jaw, head or neck; 3. premature or sick newborns with poor sucking or swallowing; 4. patients who cannot eat enough - severe malnutrition, anorexia, burns or other high calorie needs; also to give medicines to those who cannot swallow.', null, '[{"point": "Four indications, 1 each: unable to swallow/ dysphagia (stroke, unconscious patient), head and neck/ oral surgery or injury, premature or very sick infants with poor suck, severe malnutrition/ anorexia needing supplementary feeds, oesophageal obstruction/ coma, giving medicines to patients who cannot swallow, burns/ high calorie needs", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-s1', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms.

a) Auditory hallucination (1.25 marks)', 'a) An auditory hallucination is hearing sounds or voices when no one is speaking and there is no external stimulus - a false perception that the person believes is real, common in schizophrenia and other psychoses.', null, '[{"point": "Hearing voices or sounds when there is no external stimulus (false sensory perception), e.g. in schizophrenia", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.25,
    135, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-s2', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.75, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms.

b) Hypercapnia (1.25 marks)', 'b) Hypercapnia (hypercarbia) is an abnormally high level of carbon dioxide in the blood, an arterial PaCO2 above 45 mmHg, usually from hypoventilation (e.g. COPD, respiratory depression); it causes respiratory acidosis.', null, '[{"point": "Abnormally raised carbon dioxide in the blood - PaCO2 above 45 mmHg", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.25,
    135, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-s2', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.75, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms.

c) Haemoptysis (1.25 marks)', 'c) Haemoptysis is coughing up blood or blood-stained sputum that comes from the lungs or lower respiratory tract (e.g. tuberculosis, lung cancer, bronchiectasis).', null, '[{"point": "Coughing up blood or blood-stained sputum from the lungs/ lower respiratory tract", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.25,
    135, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-s2', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.75, 1 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms.

d) Arthritis (1.25 marks)', 'd) Arthritis is inflammation of one or more joints, causing pain, swelling, stiffness and reduced movement (e.g. osteoarthritis, rheumatoid arthritis, gout).', null, '[{"point": "Inflammation of one or more joints, with pain, swelling, stiffness and reduced movement", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.25,
    135, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-s2', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S2d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.75, 1 from me_q where key = 'S2d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on wounds.

a) Define open and closed wounds. (2 marks)', 'a) An open wound is an injury in which the skin or mucous membrane is broken, exposing the underlying tissues - for example a surgical incision, laceration, abrasion or puncture wound. A closed wound is an injury to the underlying tissues without a break in the skin - for example a contusion (bruise), haematoma or crush injury.', null, '[{"point": "Open wound: break in the skin or mucous membrane exposing underlying tissue (incision, laceration, abrasion, puncture) - 1; closed wound: tissue injury without a break in the skin (contusion/ bruise, haematoma, crush injury) - 1", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-s3', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on wounds.

b) List down three purposes of wound care. (3 marks)', 'b) Purposes of wound care: 1. to prevent infection by cleaning the wound and protecting it from contamination; 2. to promote healing by removing debris and slough, keeping a moist healing environment and absorbing exudate; 3. to protect the wound from injury, control bleeding, reduce pain and allow the nurse to assess progress of healing.', null, '[{"point": "Three purposes, 1 each: prevent infection/ contamination, promote healing (moist environment, remove debris/ slough), absorb exudate, protect from trauma, control bleeding, reduce pain/ comfort, allow assessment of the wound, support/ immobilise, psychological comfort", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-s3', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on oxygen therapy.

a) Mention three indications for oxygen therapy. (3 marks)', 'a) Oxygen is given when tissues are not getting enough oxygen, for example: 1. hypoxaemia - SpO2 below about 90-94% or PaO2 below 60 mmHg (pneumonia, COPD, asthma); 2. acute respiratory distress or failure and cardiorespiratory arrest (resuscitation); 3. shock, heart failure or myocardial infarction with low saturation, carbon monoxide poisoning, severe trauma or blood loss, and after general anaesthesia.', null, '[{"point": "Three indications, 1 each: hypoxaemia (SpO2 below about 90-94%, PaO2 below 60 mmHg), acute respiratory distress/ failure (pneumonia, asthma, COPD exacerbation), shock/ low cardiac output/ myocardial infarction with hypoxaemia, cardiac or respiratory arrest/ resuscitation, carbon monoxide poisoning, severe anaemia/ trauma, during and after anaesthesia", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-s4', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on oxygen therapy.

b) Name two methods of oxygen administration. (2 marks)', 'b) Methods: nasal cannula (prongs), 1-6 L/min; face masks - simple face mask (5-10 L/min), Venturi mask (fixed 24-60%), non-rebreather mask with reservoir (10-15 L/min); also head box for infants, oxygen tent, and oxygen through an endotracheal tube or ventilator.', null, '[{"point": "Two methods, 1 each: nasal cannula/ prongs, simple face mask, Venturi mask, non-rebreather (reservoir) mask, head box/ hood (infants), oxygen tent, via endotracheal tube/ ventilator, high-flow nasal oxygen", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-s4', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Acute pancreatitis
Mr X, a 60-year-old male, is admitted to the surgical ward with complaints of nausea, vomiting and abdominal pain. His vital signs on admission are temperature 99.6 °F, blood pressure 116/90 mmHg, pulse 82/min and respiratory rate 22/min. Laboratory tests reveal white blood cell count (WBC) 13,000/mm3, potassium (K+) 3.2 mEq/L, lipase 450 units/L, amylase 306 units/L, total bilirubin 3.5 mg/dL, direct bilirubin 2.5 mg/dL, aspartate aminotransferase (AST) 140 U/L and alanine aminotransferase (ALT) 390 U/L. Physical examination reveals a distended abdomen that is very tender on palpation. Bowel sounds are present in all four quadrants, but are hypoactive. Mr X is diagnosed with acute pancreatitis. He is kept NPO with intravenous (IV) fluids. A nasogastric (NG) tube is inserted to low wall suction. The NG tube is draining yellow-brown drainage.

1. Define acute pancreatitis. (2 marks)', 'Acute pancreatitis is a sudden inflammation of the pancreas in which digestive enzymes (trypsin, lipase) are activated inside the gland and digest it (autodigestion), causing upper abdominal pain, raised serum amylase and lipase and, in severe cases, necrosis, haemorrhage and multi-organ failure.', null, '[{"point": "Acute inflammation of the pancreas caused by premature activation of its digestive enzymes (autodigestion), with abdominal pain and raised serum amylase/ lipase; may be mild (oedematous) or severe (necrotising)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-case1', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Acute pancreatitis
Mr X, a 60-year-old male, is admitted to the surgical ward with complaints of nausea, vomiting and abdominal pain. His vital signs on admission are temperature 99.6 °F, blood pressure 116/90 mmHg, pulse 82/min and respiratory rate 22/min. Laboratory tests reveal white blood cell count (WBC) 13,000/mm3, potassium (K+) 3.2 mEq/L, lipase 450 units/L, amylase 306 units/L, total bilirubin 3.5 mg/dL, direct bilirubin 2.5 mg/dL, aspartate aminotransferase (AST) 140 U/L and alanine aminotransferase (ALT) 390 U/L. Physical examination reveals a distended abdomen that is very tender on palpation. Bowel sounds are present in all four quadrants, but are hypoactive. Mr X is diagnosed with acute pancreatitis. He is kept NPO with intravenous (IV) fluids. A nasogastric (NG) tube is inserted to low wall suction. The NG tube is draining yellow-brown drainage.

2. Mention three common symptoms of acute pancreatitis. (3 marks)', '1. Sudden, severe, constant epigastric or upper abdominal pain radiating to the back, worse after food or alcohol and eased by sitting up and leaning forward. 2. Nausea and vomiting. 3. Abdominal distension and tenderness with fever; in severe cases tachycardia, hypotension, jaundice and bruising of the flanks (Grey Turner''s sign) or around the umbilicus (Cullen''s sign).', null, '[{"point": "Three symptoms, 1 each: severe epigastric/ upper abdominal pain radiating to the back (relieved by leaning forward), nausea and vomiting, abdominal distension/ tenderness, fever, tachycardia, jaundice, shock in severe cases", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-case1', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Acute pancreatitis
Mr X, a 60-year-old male, is admitted to the surgical ward with complaints of nausea, vomiting and abdominal pain. His vital signs on admission are temperature 99.6 °F, blood pressure 116/90 mmHg, pulse 82/min and respiratory rate 22/min. Laboratory tests reveal white blood cell count (WBC) 13,000/mm3, potassium (K+) 3.2 mEq/L, lipase 450 units/L, amylase 306 units/L, total bilirubin 3.5 mg/dL, direct bilirubin 2.5 mg/dL, aspartate aminotransferase (AST) 140 U/L and alanine aminotransferase (ALT) 390 U/L. Physical examination reveals a distended abdomen that is very tender on palpation. Bowel sounds are present in all four quadrants, but are hypoactive. Mr X is diagnosed with acute pancreatitis. He is kept NPO with intravenous (IV) fluids. A nasogastric (NG) tube is inserted to low wall suction. The NG tube is draining yellow-brown drainage.

3. Mention two types of acute pancreatitis. (2 marks)', '1. Interstitial oedematous (mild) acute pancreatitis - the gland is swollen and inflamed without necrosis; most patients recover within a week. 2. Necrotising (haemorrhagic) acute pancreatitis - severe, with necrosis of pancreatic and surrounding tissue, bleeding and risk of infection and organ failure. (By cause, types may also be named as gallstone (biliary) and alcoholic pancreatitis.)', null, '[{"point": "Interstitial oedematous (mild) pancreatitis", "marks": 1}, {"point": "Necrotising (haemorrhagic, severe) pancreatitis", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-case1', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Acute pancreatitis
Mr X, a 60-year-old male, is admitted to the surgical ward with complaints of nausea, vomiting and abdominal pain. His vital signs on admission are temperature 99.6 °F, blood pressure 116/90 mmHg, pulse 82/min and respiratory rate 22/min. Laboratory tests reveal white blood cell count (WBC) 13,000/mm3, potassium (K+) 3.2 mEq/L, lipase 450 units/L, amylase 306 units/L, total bilirubin 3.5 mg/dL, direct bilirubin 2.5 mg/dL, aspartate aminotransferase (AST) 140 U/L and alanine aminotransferase (ALT) 390 U/L. Physical examination reveals a distended abdomen that is very tender on palpation. Bowel sounds are present in all four quadrants, but are hypoactive. Mr X is diagnosed with acute pancreatitis. He is kept NPO with intravenous (IV) fluids. A nasogastric (NG) tube is inserted to low wall suction. The NG tube is draining yellow-brown drainage.

4. Name one complication of acute pancreatitis. (3 marks)', 'Pancreatic pseudocyst: a collection of pancreatic fluid enclosed by a wall of fibrous or granulation tissue, forming about 4 weeks after an attack; it may cause pain, a mass, infection, bleeding or rupture and is drained if large or symptomatic. (Others: infected pancreatic necrosis or abscess, hypovolaemic shock, acute respiratory distress syndrome, acute kidney injury, hypocalcaemia, hyperglycaemia, multi-organ failure.)', null, '[{"point": "One complication named (1) and explained (2): pancreatic pseudocyst, pancreatic necrosis/ abscess (infected), hypovolaemic shock, ARDS/ pleural effusion, acute kidney injury, hypocalcaemia, hyperglycaemia, DIC, multi-organ failure", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-case1', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Acute pancreatitis
Mr X, a 60-year-old male, is admitted to the surgical ward with complaints of nausea, vomiting and abdominal pain. His vital signs on admission are temperature 99.6 °F, blood pressure 116/90 mmHg, pulse 82/min and respiratory rate 22/min. Laboratory tests reveal white blood cell count (WBC) 13,000/mm3, potassium (K+) 3.2 mEq/L, lipase 450 units/L, amylase 306 units/L, total bilirubin 3.5 mg/dL, direct bilirubin 2.5 mg/dL, aspartate aminotransferase (AST) 140 U/L and alanine aminotransferase (ALT) 390 U/L. Physical examination reveals a distended abdomen that is very tender on palpation. Bowel sounds are present in all four quadrants, but are hypoactive. Mr X is diagnosed with acute pancreatitis. He is kept NPO with intravenous (IV) fluids. A nasogastric (NG) tube is inserted to low wall suction. The NG tube is draining yellow-brown drainage.

5. List two functions of the pancreas. (2 marks)', '1. Exocrine function - the acinar cells secrete pancreatic juice containing digestive enzymes (amylase for starch, lipase for fat, trypsinogen and chymotrypsinogen for protein) and bicarbonate, which neutralises stomach acid in the duodenum. 2. Endocrine function - the islets of Langerhans secrete insulin (beta cells) and glucagon (alpha cells), with somatostatin, to regulate blood glucose.', null, '[{"point": "Exocrine: secretes pancreatic juice with digestive enzymes (amylase, lipase, trypsinogen) and bicarbonate into the duodenum", "marks": 1}, {"point": "Endocrine: islets of Langerhans secrete insulin, glucagon (and somatostatin) to control blood glucose", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-case1', 5, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Acute pancreatitis
Mr X, a 60-year-old male, is admitted to the surgical ward with complaints of nausea, vomiting and abdominal pain. His vital signs on admission are temperature 99.6 °F, blood pressure 116/90 mmHg, pulse 82/min and respiratory rate 22/min. Laboratory tests reveal white blood cell count (WBC) 13,000/mm3, potassium (K+) 3.2 mEq/L, lipase 450 units/L, amylase 306 units/L, total bilirubin 3.5 mg/dL, direct bilirubin 2.5 mg/dL, aspartate aminotransferase (AST) 140 U/L and alanine aminotransferase (ALT) 390 U/L. Physical examination reveals a distended abdomen that is very tender on palpation. Bowel sounds are present in all four quadrants, but are hypoactive. Mr X is diagnosed with acute pancreatitis. He is kept NPO with intravenous (IV) fluids. A nasogastric (NG) tube is inserted to low wall suction. The NG tube is draining yellow-brown drainage.

6. Name the single most widely used test to diagnose acute pancreatitis. (1 marks)', 'Serum lipase (more specific; serum amylase is also widely used) - a level more than three times the upper limit of normal with typical pain supports the diagnosis.', null, '[{"point": "Serum lipase (or serum amylase) - raised to more than three times the upper limit of normal", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-case1', 6, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Acute pancreatitis
Mr X, a 60-year-old male, is admitted to the surgical ward with complaints of nausea, vomiting and abdominal pain. His vital signs on admission are temperature 99.6 °F, blood pressure 116/90 mmHg, pulse 82/min and respiratory rate 22/min. Laboratory tests reveal white blood cell count (WBC) 13,000/mm3, potassium (K+) 3.2 mEq/L, lipase 450 units/L, amylase 306 units/L, total bilirubin 3.5 mg/dL, direct bilirubin 2.5 mg/dL, aspartate aminotransferase (AST) 140 U/L and alanine aminotransferase (ALT) 390 U/L. Physical examination reveals a distended abdomen that is very tender on palpation. Bowel sounds are present in all four quadrants, but are hypoactive. Mr X is diagnosed with acute pancreatitis. He is kept NPO with intravenous (IV) fluids. A nasogastric (NG) tube is inserted to low wall suction. The NG tube is draining yellow-brown drainage.

7. Identify the assessment findings in Mr X that are consistent with acute pancreatitis. (5 marks)', '1. Nausea, vomiting and abdominal pain. 2. Distended abdomen that is very tender, with hypoactive bowel sounds (early paralytic ileus). 3. Raised pancreatic enzymes - lipase 450 units/L and amylase 306 units/L. 4. Leucocytosis (WBC 13,000/mm3), slight fever (99.6 °F) and raised respiratory rate (22/min) showing inflammation. 5. Raised total and direct bilirubin and liver enzymes (ALT 390 more than AST 140), pointing to biliary obstruction - gallstone pancreatitis; hypokalaemia (3.2 mEq/L) from vomiting.', null, '[{"point": "Symptoms: nausea, vomiting, abdominal pain", "marks": 1}, {"point": "Distended, very tender abdomen with hypoactive bowel sounds (paralytic ileus)", "marks": 1}, {"point": "Raised lipase 450 and amylase 306 units/L", "marks": 1}, {"point": "WBC 13,000 (inflammation) and low-grade fever 99.6 °F, RR 22", "marks": 1}, {"point": "Raised bilirubin 3.5/ direct 2.5, AST 140, ALT 390 (biliary obstruction - gallstone pancreatitis); low K+ 3.2 from vomiting", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-case1', 7, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Acute pancreatitis
Mr X, a 60-year-old male, is admitted to the surgical ward with complaints of nausea, vomiting and abdominal pain. His vital signs on admission are temperature 99.6 °F, blood pressure 116/90 mmHg, pulse 82/min and respiratory rate 22/min. Laboratory tests reveal white blood cell count (WBC) 13,000/mm3, potassium (K+) 3.2 mEq/L, lipase 450 units/L, amylase 306 units/L, total bilirubin 3.5 mg/dL, direct bilirubin 2.5 mg/dL, aspartate aminotransferase (AST) 140 U/L and alanine aminotransferase (ALT) 390 U/L. Physical examination reveals a distended abdomen that is very tender on palpation. Bowel sounds are present in all four quadrants, but are hypoactive. Mr X is diagnosed with acute pancreatitis. He is kept NPO with intravenous (IV) fluids. A nasogastric (NG) tube is inserted to low wall suction. The NG tube is draining yellow-brown drainage.

8. Explain three possible causes of acute pancreatitis. (9 marks)', '1. Gallstones (the commonest cause): a stone lodges in the common bile duct or at the ampulla of Vater, blocking the pancreatic duct and allowing reflux of bile; enzymes are activated inside the pancreas and digest it. Mr X''s raised bilirubin and ALT suggest this cause. 2. Alcohol: heavy drinking causes spasm of the sphincter of Oddi, protein plugs in the ducts and a direct toxic effect on acinar cells, leading to premature enzyme activation. 3. Other causes: very high blood triglycerides, after ERCP, abdominal surgery or trauma, drugs (e.g. azathioprine, thiazide diuretics, valproate), hypercalcaemia, infections such as mumps, and idiopathic cases.', null, '[{"point": "Gallstones: stone blocks the common bile duct/ ampulla, reflux of bile and obstruction of pancreatic duct activate enzymes", "marks": 3}, {"point": "Alcohol: excess intake causes duct spasm, protein plugs, direct toxic effect on acinar cells", "marks": 3}, {"point": "Third cause explained: hypertriglyceridaemia, ERCP/ surgery/ trauma, drugs (azathioprine, thiazides, valproate), hypercalcaemia, infections (mumps), scorpion venom, idiopathic", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-case1', 8, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Acute pancreatitis
Mr X, a 60-year-old male, is admitted to the surgical ward with complaints of nausea, vomiting and abdominal pain. His vital signs on admission are temperature 99.6 °F, blood pressure 116/90 mmHg, pulse 82/min and respiratory rate 22/min. Laboratory tests reveal white blood cell count (WBC) 13,000/mm3, potassium (K+) 3.2 mEq/L, lipase 450 units/L, amylase 306 units/L, total bilirubin 3.5 mg/dL, direct bilirubin 2.5 mg/dL, aspartate aminotransferase (AST) 140 U/L and alanine aminotransferase (ALT) 390 U/L. Physical examination reveals a distended abdomen that is very tender on palpation. Bowel sounds are present in all four quadrants, but are hypoactive. Mr X is diagnosed with acute pancreatitis. He is kept NPO with intravenous (IV) fluids. A nasogastric (NG) tube is inserted to low wall suction. The NG tube is draining yellow-brown drainage.

9. Briefly discuss management options for acute pancreatitis. (8 marks)', 'Supportive care is the main treatment. 1. Rest the pancreas: keep NPO initially, NG suction if there is vomiting or ileus. 2. Early IV fluids (crystalloids such as Ringer''s lactate) to correct hypovolaemia, with correction of potassium, calcium and glucose; monitor vital signs, urine output and fluid balance. 3. Pain control with analgesics (opioids as needed), antiemetics and oxygen if saturation is low. 4. Nutrition: start oral feeding early when pain and vomiting settle; if not tolerated, enteral feeding by nasogastric or nasojejunal tube, and parenteral nutrition only if enteral is impossible. 5. Treat the cause and complications: ERCP to remove an obstructing common bile duct stone (cholangitis), cholecystectomy before discharge or later for gallstones, stop alcohol, antibiotics only for infected necrosis, drainage of pseudocysts or necrosectomy, ICU care for organ failure.', null, '[{"point": "Supportive: NPO/ rest the pancreas, early aggressive IV fluids, electrolyte (K+, Ca) correction, NG suction for vomiting/ ileus", "marks": 2}, {"point": "Pain relief (opioids/ analgesics), antiemetics, oxygen, monitoring vitals, urine output, glucose", "marks": 2}, {"point": "Nutrition: early oral/ enteral feeding when tolerated (NG/ NJ), parenteral if needed", "marks": 2}, {"point": "Treat cause/ complications: ERCP for obstructing stones, cholecystectomy later, antibiotics for infected necrosis, drainage/ necrosectomy, ICU for severe; stop alcohol", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-case1', 9, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Acute pancreatitis
Mr X, a 60-year-old male, is admitted to the surgical ward with complaints of nausea, vomiting and abdominal pain. His vital signs on admission are temperature 99.6 °F, blood pressure 116/90 mmHg, pulse 82/min and respiratory rate 22/min. Laboratory tests reveal white blood cell count (WBC) 13,000/mm3, potassium (K+) 3.2 mEq/L, lipase 450 units/L, amylase 306 units/L, total bilirubin 3.5 mg/dL, direct bilirubin 2.5 mg/dL, aspartate aminotransferase (AST) 140 U/L and alanine aminotransferase (ALT) 390 U/L. Physical examination reveals a distended abdomen that is very tender on palpation. Bowel sounds are present in all four quadrants, but are hypoactive. Mr X is diagnosed with acute pancreatitis. He is kept NPO with intravenous (IV) fluids. A nasogastric (NG) tube is inserted to low wall suction. The NG tube is draining yellow-brown drainage.

10. Name the yellow-brown drainage in Mr X''s NG tube. (1 marks)', 'It is bile-stained (bilious) gastric drainage - gastric secretions mixed with bile.', null, '[{"point": "Bile-stained (bilious) gastric drainage", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-case1', 10, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Acute pancreatitis
Mr X, a 60-year-old male, is admitted to the surgical ward with complaints of nausea, vomiting and abdominal pain. His vital signs on admission are temperature 99.6 °F, blood pressure 116/90 mmHg, pulse 82/min and respiratory rate 22/min. Laboratory tests reveal white blood cell count (WBC) 13,000/mm3, potassium (K+) 3.2 mEq/L, lipase 450 units/L, amylase 306 units/L, total bilirubin 3.5 mg/dL, direct bilirubin 2.5 mg/dL, aspartate aminotransferase (AST) 140 U/L and alanine aminotransferase (ALT) 390 U/L. Physical examination reveals a distended abdomen that is very tender on palpation. Bowel sounds are present in all four quadrants, but are hypoactive. Mr X is diagnosed with acute pancreatitis. He is kept NPO with intravenous (IV) fluids. A nasogastric (NG) tube is inserted to low wall suction. The NG tube is draining yellow-brown drainage.

11. Why is Mr X on NG tube suction? (2 marks)', 'NG suction empties and decompresses the stomach, relieving nausea, vomiting, distension and paralytic ileus and preventing aspiration. It also stops gastric acid and food entering the duodenum, reducing secretin and cholecystokinin release and so ''resting'' the pancreas by reducing its secretion.', null, '[{"point": "Decompresses the stomach, relieves vomiting, distension and paralytic ileus", "marks": 1}, {"point": "Reduces gastric acid reaching the duodenum, so less secretin/ CCK stimulation - rests the pancreas; prevents aspiration", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-case1', 11, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q11' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Acute pancreatitis
Mr X, a 60-year-old male, is admitted to the surgical ward with complaints of nausea, vomiting and abdominal pain. His vital signs on admission are temperature 99.6 °F, blood pressure 116/90 mmHg, pulse 82/min and respiratory rate 22/min. Laboratory tests reveal white blood cell count (WBC) 13,000/mm3, potassium (K+) 3.2 mEq/L, lipase 450 units/L, amylase 306 units/L, total bilirubin 3.5 mg/dL, direct bilirubin 2.5 mg/dL, aspartate aminotransferase (AST) 140 U/L and alanine aminotransferase (ALT) 390 U/L. Physical examination reveals a distended abdomen that is very tender on palpation. Bowel sounds are present in all four quadrants, but are hypoactive. Mr X is diagnosed with acute pancreatitis. He is kept NPO with intravenous (IV) fluids. A nasogastric (NG) tube is inserted to low wall suction. The NG tube is draining yellow-brown drainage.

12. Which types of diet will Mr X advance to when his NPO status is discontinued? (2 marks)', 'He starts with clear fluids or a soft diet as pain and nausea settle, then advances to a low-fat, high-carbohydrate diet with moderate protein, given as small frequent meals, avoiding fatty and spicy foods and alcohol (current guidelines allow a low-fat soft diet as the first meal when tolerated).', null, '[{"point": "Start with clear liquids/ soft diet, then low-fat soft or regular low-fat diet", "marks": 1}, {"point": "High carbohydrate, moderate protein, low fat, small frequent meals; no alcohol (enteral feeding if not tolerated)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-case1', 12, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q12' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q12';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 1: Acute pancreatitis
Mr X, a 60-year-old male, is admitted to the surgical ward with complaints of nausea, vomiting and abdominal pain. His vital signs on admission are temperature 99.6 °F, blood pressure 116/90 mmHg, pulse 82/min and respiratory rate 22/min. Laboratory tests reveal white blood cell count (WBC) 13,000/mm3, potassium (K+) 3.2 mEq/L, lipase 450 units/L, amylase 306 units/L, total bilirubin 3.5 mg/dL, direct bilirubin 2.5 mg/dL, aspartate aminotransferase (AST) 140 U/L and alanine aminotransferase (ALT) 390 U/L. Physical examination reveals a distended abdomen that is very tender on palpation. Bowel sounds are present in all four quadrants, but are hypoactive. Mr X is diagnosed with acute pancreatitis. He is kept NPO with intravenous (IV) fluids. A nasogastric (NG) tube is inserted to low wall suction. The NG tube is draining yellow-brown drainage.

13. Write two nursing diagnoses and their interventions for Mr X. (10 marks)', '1. Acute pain related to inflammation and autodigestion of the pancreas and abdominal distension, as evidenced by abdominal pain and tenderness. Interventions: assess pain regularly with a pain scale; give prescribed analgesics and evaluate their effect; keep NPO with NG suction to reduce pancreatic stimulation; help him into a comfortable position (sitting up, leaning forward or knee-chest); provide a calm environment and relaxation measures. 2. Deficient fluid volume and electrolyte imbalance related to vomiting, NG suction and fluid shift into the abdomen, as evidenced by hypokalaemia (K+ 3.2 mEq/L). Interventions: give IV fluids and potassium as ordered; keep an accurate intake and output chart including NG drainage; monitor vital signs, urine output (at least 0.5 mL/kg/h) and daily weight; monitor serum electrolytes, calcium and glucose and report abnormal results; watch for signs of hypokalaemia (weakness, arrhythmia) and hypocalcaemia (tetany). (Imbalanced nutrition: less than body requirements, with appropriate feeding interventions, is also accepted.)', null, '[{"point": "Diagnosis 1: acute pain related to pancreatic inflammation/ autodigestion and distension (5): analgesics as ordered and pain scoring, position (knee-chest/ sitting leaning forward), NPO and NG suction, quiet environment, relaxation", "marks": 5}, {"point": "Diagnosis 2: deficient fluid volume/ risk for electrolyte imbalance related to vomiting, NG suction, fluid shift (K+ 3.2) (5): IV fluids and potassium replacement as ordered, intake-output, vitals, urine output, daily weight, monitor electrolytes, calcium/ glucose; or imbalanced nutrition: less than body requirements with appropriate interventions", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-case1', 13, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q13' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q13';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Urinary tract infection
Ms Y, a 30-year-old female, is admitted with complaints of fever on and off with low back pain and dysuria. The treating physician has advised a routine urine analysis. Her provisional diagnosis is urinary tract infection. It is her first admission to hospital.

1. What do you understand by urinary tract infection? (2 marks)', 'A urinary tract infection is an infection, usually bacterial, of any part of the urinary tract - the kidneys, ureters, bladder or urethra - shown by significant bacteriuria (usually 10^5 or more organisms per mL of urine). It may be a lower UTI (cystitis, urethritis) or an upper UTI (pyelonephritis); Ms Y''s fever and low back pain suggest upper tract involvement.', null, '[{"point": "Infection (usually bacterial) of any part of the urinary tract - kidneys, ureters, bladder or urethra", "marks": 1}, {"point": "Lower UTI (cystitis/ urethritis) and upper UTI (pyelonephritis); significant bacteriuria, e.g. 10^5 organisms/ mL", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-case2', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Urinary tract infection
Ms Y, a 30-year-old female, is admitted with complaints of fever on and off with low back pain and dysuria. The treating physician has advised a routine urine analysis. Her provisional diagnosis is urinary tract infection. It is her first admission to hospital.

2. Name the organs of the urinary tract system. (3 marks)', 'Two kidneys, two ureters, the urinary bladder and the urethra.', null, '[{"point": "Two kidneys", "marks": 0.75}, {"point": "Two ureters", "marks": 0.75}, {"point": "Urinary bladder", "marks": 0.75}, {"point": "Urethra", "marks": 0.75}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-case2', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Urinary tract infection
Ms Y, a 30-year-old female, is admitted with complaints of fever on and off with low back pain and dysuria. The treating physician has advised a routine urine analysis. Her provisional diagnosis is urinary tract infection. It is her first admission to hospital.

3. Name two of the commonest UTI-causing organisms. (2 marks)', '1. Escherichia coli (about 70-90% of uncomplicated UTIs). 2. Klebsiella species (also Proteus mirabilis, Staphylococcus saprophyticus in young women, Enterococcus).', null, '[{"point": "Escherichia coli (most common)", "marks": 1}, {"point": "Second: Klebsiella, Proteus mirabilis, Staphylococcus saprophyticus, Enterococcus, Pseudomonas", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-case2', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Urinary tract infection
Ms Y, a 30-year-old female, is admitted with complaints of fever on and off with low back pain and dysuria. The treating physician has advised a routine urine analysis. Her provisional diagnosis is urinary tract infection. It is her first admission to hospital.

4. What is dysuria? (1 marks)', 'Dysuria is pain, burning or discomfort when passing urine.', null, '[{"point": "Painful or burning urination (difficulty or discomfort when passing urine)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-case2', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Urinary tract infection
Ms Y, a 30-year-old female, is admitted with complaints of fever on and off with low back pain and dysuria. The treating physician has advised a routine urine analysis. Her provisional diagnosis is urinary tract infection. It is her first admission to hospital.

5. Discuss the risk factors for urinary tract infection. (10 marks)', '1. Female sex: the short female urethra lies close to the anus and vagina, so bowel bacteria reach the bladder easily. 2. Sexual activity, use of a diaphragm or spermicides, and poor perineal hygiene (wiping from back to front). 3. Urinary catheters and instrumentation (cystoscopy), which carry bacteria into the bladder - catheter-associated UTI. 4. Urinary stasis and obstruction: kidney or bladder stones, an enlarged prostate in men, pregnancy (dilated ureters, pressure of the uterus), neurogenic bladder, holding urine for long periods and low fluid intake. 5. Reduced host defences: diabetes mellitus (glucose in urine), immunosuppression, low oestrogen after menopause, congenital abnormalities and vesico-ureteric reflux, and previous UTIs.', null, '[{"point": "Female sex - short urethra near the anus/ vagina", "marks": 2}, {"point": "Sexual activity, spermicides/ diaphragm; poor perineal hygiene, wiping back to front", "marks": 2}, {"point": "Urinary catheter and instrumentation", "marks": 2}, {"point": "Obstruction/ stasis: stones, enlarged prostate, pregnancy, neurogenic bladder, incomplete emptying, holding urine/ low fluid intake", "marks": 2}, {"point": "Host factors: diabetes, immunosuppression, menopause (low oestrogen), congenital abnormalities/ reflux, previous UTI", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-case2', 5, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Urinary tract infection
Ms Y, a 30-year-old female, is admitted with complaints of fever on and off with low back pain and dysuria. The treating physician has advised a routine urine analysis. Her provisional diagnosis is urinary tract infection. It is her first admission to hospital.

6. What health education would you provide to Ms Y regarding the prevention of urinary tract infection? (10 marks)', '1. Drink plenty of fluids (about 2-3 litres a day unless restricted) and empty the bladder regularly, every 3-4 hours; do not hold urine. 2. Keep the perineal area clean: wipe from front to back after using the toilet, wash daily, wear clean, loose cotton underwear and change sanitary pads often during menstruation. 3. Pass urine before and after sexual intercourse and avoid spermicides, vaginal douches and perfumed soaps or sprays that irritate the urethra. 4. Take the full course of prescribed antibiotics even when she feels better, and return for follow-up and a repeat urine test. 5. Report early symptoms such as burning, frequency, fever or loin pain; avoid constipation and, if she has diabetes, keep blood sugar controlled.', null, '[{"point": "Drink plenty of fluids (2-3 L/day unless restricted) and pass urine frequently; do not hold urine", "marks": 2}, {"point": "Perineal hygiene: wipe front to back, wash daily, change pads/ underwear, cotton loose underwear", "marks": 2}, {"point": "Void before and after sexual intercourse; avoid spermicides/ irritant products, douches, perfumed soaps", "marks": 2}, {"point": "Complete the full course of antibiotics and attend follow-up/ repeat urine test", "marks": 2}, {"point": "Seek care early for symptoms (fever, dysuria, frequency, loin pain); manage diabetes/ constipation; menstrual hygiene", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-case2', 6, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Urinary tract infection
Ms Y, a 30-year-old female, is admitted with complaints of fever on and off with low back pain and dysuria. The treating physician has advised a routine urine analysis. Her provisional diagnosis is urinary tract infection. It is her first admission to hospital.

7. How would you prepare Ms Y for the routine urine analysis? (5 marks)', 'Explain the purpose and steps of the test in a language she understands and give privacy. Give her a clean (sterile for culture) labelled container and ask her not to touch its inside. Ask her to wash her hands and clean the vulva from front to back with water (or soap and water, then rinse), keeping the labia apart. Collect a midstream clean-catch specimen: pass the first part of the urine into the toilet, collect the middle part (about 10-30 mL) in the container, then finish in the toilet; an early morning specimen is preferred, and it should be collected before antibiotics are started. Close the lid tightly, note if she is menstruating, and send it to the laboratory at once.', null, '[{"point": "Explain purpose and procedure in her language, get cooperation/ consent, privacy", "marks": 1}, {"point": "Give a clean, sterile, labelled container; do not touch the inside", "marks": 1}, {"point": "Wash hands and clean the perineum/ vulva front to back with water/ soap (no antiseptic)", "marks": 1}, {"point": "Midstream clean-catch: pass first part into toilet, collect middle portion (about 10-30 mL), finish in toilet; preferably early morning sample, before antibiotics", "marks": 1.5}, {"point": "Close lid, label, avoid menstrual contamination (note if menstruating), send promptly", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-case2', 7, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Urinary tract infection
Ms Y, a 30-year-old female, is admitted with complaints of fever on and off with low back pain and dysuria. The treating physician has advised a routine urine analysis. Her provisional diagnosis is urinary tract infection. It is her first admission to hospital.

8. What are the nurse''s responsibilities in urine sample collection and transportation? (8 marks)', '1. Identify the patient correctly and label the container with her name, identification number, ward, date, time and type of specimen; complete the laboratory request form with clinical details and any antibiotics given. 2. Use the right container and technique - a sterile container for culture; teach clean-catch midstream collection, or collect from the sampling port of a catheter with aseptic technique (never from the drainage bag); collect enough urine and avoid contamination. 3. Send the specimen promptly - within 1-2 hours - or refrigerate it at 2-8 °C if delay is unavoidable, so bacteria do not multiply; transport it upright with the lid tightly closed in a sealed biohazard bag with the form in a separate pocket. 4. Follow infection prevention: wear gloves, perform hand hygiene and handle spills safely. 5. Document the collection, follow up the result and report abnormal results to the doctor.', null, '[{"point": "Correct identification and labelling (name, ID, ward, date, time, type of specimen) and complete request form", "marks": 2}, {"point": "Right technique/ container: sterile for culture, midstream or catheter port aseptically, adequate volume, no contamination", "marks": 2}, {"point": "Transport promptly - within 1-2 hours or refrigerate at 2-8 °C (up to 24 h); upright, sealed, biohazard bag", "marks": 2}, {"point": "Infection control: gloves, hand hygiene, safe handling of spills; document collection, follow up results and report abnormal results", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-case2', 8, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Urinary tract infection
Ms Y, a 30-year-old female, is admitted with complaints of fever on and off with low back pain and dysuria. The treating physician has advised a routine urine analysis. Her provisional diagnosis is urinary tract infection. It is her first admission to hospital.

9. Identify one nursing diagnosis and its interventions. (4 marks)', 'Nursing diagnosis: acute pain related to inflammation and infection of the urinary tract, as evidenced by dysuria and low back pain. Interventions: assess pain (site, severity) regularly; give prescribed antibiotics and analgesics/antipyretics on time and monitor their effect; encourage at least 2-3 litres of fluid a day to flush bacteria and dilute urine; apply warmth to the lower back or suprapubic area for comfort; encourage frequent voiding and good perineal hygiene; monitor temperature, urine output and appearance. (Hyperthermia related to infection, with appropriate interventions, is also accepted.)', null, '[{"point": "Diagnosis with related factor and evidence: acute pain/ impaired urinary elimination related to infection and bladder irritation as evidenced by dysuria, low back pain (or hyperthermia related to infection)", "marks": 1}, {"point": "Interventions with rationale (at least three): give antibiotics/ analgesics/ antipyretics as ordered, increase fluids, warm compress to lower back/ suprapubic area, monitor temperature/ pain/ urine, encourage frequent voiding, hygiene", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-case2', 9, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case Study 2: Urinary tract infection
Ms Y, a 30-year-old female, is admitted with complaints of fever on and off with low back pain and dysuria. The treating physician has advised a routine urine analysis. Her provisional diagnosis is urinary tract infection. It is her first admission to hospital.

10. Develop a post-hospital care plan for Ms Y. (5 marks)', 'Goal: Ms Y will complete treatment, remain free of symptoms and avoid another infection. Plan: 1. Medicines - take the full course of antibiotics at the right times, even when symptoms go; take only prescribed medicines. 2. Prevention - drink 2-3 litres of fluid a day, empty the bladder regularly and after intercourse, practise front-to-back hygiene and good menstrual hygiene. 3. Follow-up - attend the clinic and give a repeat urine test or culture after treatment, as advised. 4. Warning signs - return at once for fever, chills, loin pain, vomiting, blood in the urine or return of burning. 5. General - adequate rest and a nutritious diet; evaluation at follow-up: symptom-free with a clear urine test.', null, '[{"point": "Medication: complete full course of antibiotics, analgesics as advised, no self-medication", "marks": 1}, {"point": "Fluids and hygiene/ prevention practices (as taught), voiding habits", "marks": 1}, {"point": "Follow-up visit and repeat urine test/ culture after treatment", "marks": 1}, {"point": "Warning signs to report: fever, loin pain, vomiting, blood in urine, recurrence", "marks": 1}, {"point": "Lifestyle: rest, nutrition, sexual/ menstrual hygiene; evaluation of goals (symptom free, no recurrence)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Nursing", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nurse2012-case2', 10, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'On the first day after a total hip replacement, which finding should the nurse report to the surgeon immediately?', null, 'Sudden pain with shortening and rotation of the operated leg suggests dislocation of the prosthesis, an emergency; the others are expected after surgery.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mild swelling around the incision', false, 1), ('B', 'A small amount of serous drainage in the wound drain', false, 2), ('C', 'Sudden severe hip pain with the operated leg shortened and internally rotated', true, 3), ('D', 'Pain of 4/10 on moving in bed', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When a patient is received in the post-anaesthesia care unit after general anaesthesia, the nurse''s first priority is to assess', null, 'Airway and breathing come first (the ABC): anaesthetic drugs and the tongue can obstruct the airway and depress breathing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Airway patency and breathing', true, 1), ('B', 'Pain score', false, 2), ('C', 'The surgical dressing', false, 3), ('D', 'Urine output', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In most adults the spinal cord ends (conus medullaris) at the level of the', null, 'The adult spinal cord usually ends at about L1-L2, so lumbar puncture is done below it, at L3-L4 or L4-L5.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'S2 vertebra', false, 1), ('B', 'L4-L5 vertebrae', false, 2), ('C', 'T10 vertebra', false, 3), ('D', 'L1-L2 vertebrae', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
commit;

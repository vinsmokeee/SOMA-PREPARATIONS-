-- ME Paper III (Technical, Nursing): BCSE 2022, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'nursing', 'Nursing' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'nursing') is null then raise exception 'unknown specialisation nursing'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which assessment is most important for the nurse to prepare before advancing a client from liquid to solid food?', null, 'The client must be able to chew safely before solid food; bowel sounds were checked before starting liquids.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chewing ability', true, 1), ('B', 'Appetite', false, 2), ('C', 'Presence of bowel sounds', false, 3), ('D', 'Food preferences', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A client with a known history of panic disorder comes to the emergency room and requests the nurse, “Please help me. I think I’m having a heart attack.” What should the nurse do first?', null, 'Chest pain must be treated as cardiac until ruled out: check vital signs first.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Determine what triggered the pain.', false, 1), ('B', 'Identify the manifestations related to panic disorder.', false, 2), ('C', 'Encourage the client to use relaxation techniques.', false, 3), ('D', 'Check the client’s vital signs.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is the most accurate method for confirming the diagnosis of pulmonary tuberculosis?', null, 'A positive sputum culture for M. tuberculosis confirms the diagnosis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'History of hemoptysis', false, 1), ('B', 'A positive purified protein derivative test (PPD)', false, 2), ('C', 'A sputum culture positive for Mycobacterium tuberculosis', true, 3), ('D', 'A chest X-ray positive for lung lesions', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A client with diabetes mellitus has a blood glucose level of 644 mg/dl. Which type of acid-base imbalance is the client likely to develop?', null, 'Severe hyperglycaemia leads to diabetic ketoacidosis - metabolic acidosis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Respiratory acidosis', false, 1), ('B', 'Metabolic acidosis', true, 2), ('C', 'Respiratory alkalosis', false, 3), ('D', 'Metabolic alkalosis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse is measuring the fundal height on a client whose period of gestation is 37 weeks when the client complains of feeling light headed. What could be its most likely cause?', null, 'Supine hypotension: the gravid uterus compresses the inferior vena cava.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Compression of the vena cava', true, 1), ('B', 'A full bladder', false, 2), ('C', 'Anemia', false, 3), ('D', 'Fear', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following parameters should be assessed on a daily basis for a patient diagnosed with nephrotic syndrome?', null, 'Daily weight tracks fluid retention (oedema) in nephrotic syndrome.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Weight', true, 1), ('B', 'Activity tolerance', false, 2), ('C', 'Albumin', false, 3), ('D', 'Blood urea nitrogen level', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse is preparing to administer a cleansing enema. The nurse positions the client in the', null, 'Left lateral (Sims'') position with the right leg flexed follows the anatomy of the rectum and sigmoid colon.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'right lateral position with left leg flexed.', false, 1), ('B', 'dorsal recumbent.', false, 2), ('C', 'left lateral position with right leg flexed.', true, 3), ('D', 'supine position.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse is caring for a pregnant client with a history of Human Immunodeficiency Virus (HIV). Which of the following nursing diagnoses has the highest priority?', null, 'HIV weakens immunity, so risk for infection is the priority.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Activity intolerance', false, 1), ('B', 'Risk for infection', true, 2), ('C', 'Self-care deficit', false, 3), ('D', 'Imbalanced nutrition', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A client started on blood transfusion 30 minutes ago complains of breathing difficulty, itching and chest tightness. What should the nurse do first?', null, 'Signs of a transfusion reaction: stop the transfusion first, keep the line open with saline, then assess and call.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Recheck the blood compatibility', false, 1), ('B', 'Stop the transfusion', true, 2), ('C', 'Call the physician', false, 3), ('D', 'Check the vital signs', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A postpartum client has a nursing diagnosis of risk for infection. A goal has been developed that states: “The client will remain free of infection during her hospital stay.” Which assessment data would support that the goal has been met?', null, 'Absence of fever shows that the client is free of infection.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Absence of fever', true, 1), ('B', 'Presence of chills', false, 2), ('C', 'Abdominal tenderness', false, 3), ('D', 'Loss of appetite', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse is assessing an older client’s functional abilities and ability to perform Activities of Daily Living (ADLs). The nurse focuses the assessment on', null, 'ADLs are basic self-care tasks: bathing, dressing, toileting, feeding, ambulating.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the normal everyday routine in the home.', false, 1), ('B', 'self-care needs, such as toileting, feeding, and ambulating.', true, 2), ('C', 'ability to drive a car.', false, 3), ('D', 'ability to do light housework, heavy housework, and pay the bills.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse is preparing for suction on a client through a tracheostomy tube. Which protective items would the nurse wear to perform this procedure?', null, 'Suctioning can splash secretions: goggles, mask and sterile gloves (sterile technique).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mask, gown, and a cap', false, 1), ('B', 'Mask, sterile gloves, and a cap', false, 2), ('C', 'Goggles, mask, sterile gloves', true, 3), ('D', 'Gown, mask, and sterile gloves', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A client has a diagnosis of acute abdomen and the cause has not been determined. Which of the following orders should the nurse question at this time?', null, 'Narcotic analgesics may mask symptoms before the cause of an acute abdomen is found (traditional teaching).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Insertion of nasogastric tube', false, 1), ('B', 'Administration of narcotic analgesic', true, 2), ('C', 'Insertion of intravenous line', false, 3), ('D', 'Institution of an NPO diet status', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse is caring for a client experiencing hypertensive crisis. The physician tells the nurse that medication will be prescribed to help reduce both preload and afterload. The nurse anticipates that the physician will prescribe which of the following medication?', null, 'Sodium nitroprusside dilates both veins and arteries, lowering preload and afterload.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Morphine sulfate', false, 1), ('B', 'Furosemide', false, 2), ('C', 'Digoxin', false, 3), ('D', 'Nitroprusside sodium', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'It is best described as a systematic, rational method of planning and providing nursing care for individual, families, group and community:', null, 'The nursing process is the systematic, rational method of planning and giving care.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Implementation', false, 1), ('B', 'Diagnosis', false, 2), ('C', 'Nursing process', true, 3), ('D', 'Assessment', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse on duty identifies that a patient receiving chemotherapy has lost weight. Which is the best nursing intervention?', null, 'Antiemetics before meals control nausea so the patient can eat.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Explaining effect of chemotherapy', false, 1), ('B', 'Providing low carbohydrate meals', false, 2), ('C', 'Encouraging the intake of large meals', false, 3), ('D', 'Administering ordered antiemetics before meals', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse is caring for a 26-years-old male inpatient diagnosed with bipolar disorder and mania. What interventions should the nurse take?
1. Encourage group activities
2. Speak calmly and use slow interactions
3. Avoid arguing with the patient
4. Organize team sport activities for the patients', null, 'A manic patient needs a calm approach without argument; group and competitive activities overstimulate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2 only', false, 1), ('B', '1, 4', false, 2), ('C', '2, 3', true, 3), ('D', '3 only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 9-year-old boy is admitted to the Pediatric ward with a diagnosis of viral meningitis. He is experiencing a severe headache, a stiff neck, vomiting, photophobia and drowsiness. The nurse can make the patient comfortable by', null, 'Photophobia: a dim, quiet room reduces discomfort.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'encouraging him to drink fluids.', false, 1), ('B', 'teaching him deep breathing.', false, 2), ('C', 'closing the shades and dimming the lights.', true, 3), ('D', 'providing him with large and soft pillow.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse calls a physician with the concern that a patient has developed pulmonary embolism. Which of the following symptoms has the nurse MOST likely observed?', null, 'Sudden chest pain and breathlessness are typical of pulmonary embolism.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The patient suddenly complains of chest pain and shortness of breath.', true, 1), ('B', 'The patient has developed a wet cough and the nurse hears crackles on auscultation of lungs.', false, 2), ('C', 'The patient is somnolent with decreased response to the family.', false, 3), ('D', 'The patient has a fever, chills and loss of appetite.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a characteristic of reassuring fetal heart rate pattern?', null, 'Accelerations with fetal movement are reassuring; 170-180 bpm and variability over 25 bpm are not.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ominous periodic changes', false, 1), ('B', 'A fetal heart rate of 170-180bpm', false, 2), ('C', 'Acceleration of FHR with fetal movements', true, 3), ('D', 'A baseline variability of 25-35bpm', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The patient with suspected meningitis is admitted to the ward. The doctor is performing an assessment to determine meningeal irritation and spinal nerve root inflammation. A positive Kernig’s sign is charted if the nurse notes', null, 'Kernig''s sign: with hip and knee flexed, trying to extend the knee causes pain and resistance.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'dizziness when changing positions.', false, 1), ('B', 'pain when the head is turned to the left side.', false, 2), ('C', 'nuchal rigidity on flexion of the neck.', false, 3), ('D', 'pain on flexion of the hip and knee.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A priority goal of involuntary hospitalization of the severely mentally ill patient is', null, 'Involuntary admission aims first to protect the patient and others from harm.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 're-orientation to reality.', false, 1), ('B', 'return to independent functioning.', false, 2), ('C', 'elimination of symptoms.', false, 3), ('D', 'protection from harm to self and others.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'On admission to the Psychiatric ward, the patient is trembling and appears fearful. The nurse’s initial response should be to', null, 'Introduce yourself and stay with the frightened patient to build trust and reduce anxiety.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'introduce him/herself and accompany the patient to the room.', true, 1), ('B', 'give the patient orientation materials and review the rules and regulations.', false, 2), ('C', 'take the patient to the day room and introduce her to other patients.', false, 3), ('D', 'ask the nursing assistant to get the patient’s vital signs and complete admission procedure.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse is administering a shot of vitamin K to a 30-day old infant. Which of the following target areas is the most appropriate?', null, 'Vastus lateralis is the preferred IM site in infants.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vastus lateralis', true, 1), ('B', 'Gluteus Maximus', false, 2), ('C', 'Gluteus Minimus', false, 3), ('D', 'Vastus Medialis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is accurate pertaining to physical exercise and type 2 Diabetes Mellitus?', null, 'Regular exercise improves insulin sensitivity and can slow the progression of type 2 diabetes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Patients who take insulin engage in strenuous physical exercise might experience hyperglycemia', false, 1), ('B', 'A physical exercise can slow progression of type 2 diabetes mellitus', true, 2), ('C', 'Adjusting insulin regimen allows for safe participation in all forms of exercise', false, 3), ('D', 'Strenuous exercise is beneficial when blood glucose is high', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The principal goals of therapy for elderly patients who have poor glycemic control is/are', null, 'In elderly patients with poor control the goals are quality of life, fewer complications and better self-care.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'enhancing the quality of life.', false, 1), ('B', 'All of the above', true, 2), ('C', 'decreasing the chance of complications.', false, 3), ('D', 'improving self-care through education.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse would question an order to irrigate the ear canal in which of the following circumstances?', null, 'Ear irrigation is contraindicated when the tympanic membrane is perforated.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Otitis externa', false, 1), ('B', 'Hearing loss', false, 2), ('C', 'Ear pain', false, 3), ('D', 'Perforated tympanic membrane', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Nurse is assessing a patient admitted with second and third degree burns on face, arms and chest. Which finding indicates potential problem?', null, 'Urine output below 30 ml/hour (0.5 ml/kg/hour) shows inadequate fluid resuscitation in burns.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'White pulmonary secretions', false, 1), ('B', 'Rectal temperature of 100.6 °F (38 °C)', false, 2), ('C', 'Partial pressure of arterial oxygen (PaO2) value of 80mm Hg', false, 3), ('D', 'Urine output of 20ml/hour', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short answers for the following questions on Basic Life Support (BLS).

a) What are the two maneuvers used by the rescuers to maintain an open airway during the airway management? (2 marks)', 'a) Head tilt-chin lift, and jaw thrust (used when a cervical spine injury is suspected).', null, '[{"point": "Head tilt-chin lift; jaw thrust (without head extension if spinal injury suspected)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2022-s1', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short answers for the following questions on Basic Life Support (BLS).

b) List the characteristics of a high-quality CPR. (3 marks)', 'b) Push hard and fast: compressions at 100-120 per minute, at least 5 cm (not more than 6 cm) deep in adults, in the centre of the chest on a firm surface; allow full chest recoil after each compression; minimise interruptions (less than 10 seconds); avoid excessive ventilation (30:2 without an advanced airway, each breath over 1 second with visible chest rise); change the compressor every 2 minutes to avoid fatigue.', null, '[{"point": "Rate 100-120/min; depth at least 5 cm (5-6 cm) in adults; full chest recoil; minimal interruptions (<10 s); avoid excessive ventilation, 30:2; rotate compressor every 2 min, hard flat surface", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2022-s1', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Diagnosing is the second phase of the nursing process.

a) Define nursing diagnosis. (2 marks)', 'a) A nursing diagnosis is a clinical judgement about the human responses of an individual, family, group or community to actual or potential health problems or life processes; it provides the basis for selecting nursing interventions to achieve outcomes for which the nurse is accountable (NANDA International).', null, '[{"point": "A clinical judgement about the individual''s, family''s or community''s responses to actual or potential health problems/ life processes, giving the basis for nursing interventions for which the nurse is accountable (NANDA-I)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2022-s2', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Diagnosing is the second phase of the nursing process.

b) What are the three components of a nursing diagnosis label? (3 marks)', 'b) The PES format: (1) Problem - the diagnostic label, e.g. ''Acute pain''; (2) Etiology - the related factors, written ''related to ...'', e.g. ''related to surgical incision''; (3) Signs and symptoms (defining characteristics), written ''as evidenced by ...'', e.g. ''as evidenced by pain score 7/10 and guarding''.', null, '[{"point": "PES: Problem (diagnostic label), Etiology (related factors - ''related to''), Signs and symptoms/ defining characteristics (''as evidenced by'')", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2022-s2', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short answers for the questions on nasal irrigation.

a) What is nasal irrigation? (2 marks)', 'a) Nasal irrigation (nasal lavage/ douche) is the rinsing of the nasal cavity with a sterile isotonic or hypertonic saline solution, using a squeeze bottle, syringe or neti pot, so that the solution flows through one nostril and out of the other, washing away mucus, crusts, allergens and debris and moistening the mucosa.', null, '[{"point": "Rinsing/ flushing the nasal cavity with isotonic (or hypertonic) saline to wash out mucus, crusts, allergens and debris", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2022-s3', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short answers for the questions on nasal irrigation.

b) What are the indications of nasal irrigation? (3 marks)', 'b) Chronic and acute rhinosinusitis; allergic rhinitis; after nasal or sinus surgery (to clean crusts and blood clots and promote healing); atrophic rhinitis and nasal crusting or dryness; post-nasal drip and thick secretions; common cold; and removal of dust and irritants (occupational exposure).', null, '[{"point": "Any three: chronic/ acute rhinosinusitis, allergic rhinitis, after nasal/ sinus surgery (remove crusts), nasal crusting/ dryness (atrophic rhinitis), post-nasal drip, common cold, removal of irritants/ dust", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2022-s3', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer questions on pressure ulcer/injury.

a) Define pressure ulcer/injury. (1 mark)', 'a) A pressure ulcer (injury) is localised damage to the skin and/or underlying soft tissue, usually over a bony prominence or related to a medical device, resulting from intense or prolonged pressure, or pressure combined with shear (NPIAP).', null, '[{"point": "Localised damage to skin and/or underlying tissue, usually over a bony prominence (or under a device), from pressure or pressure with shear", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2022-s4', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer questions on pressure ulcer/injury.

b) Describe the stages of pressure ulcer. (4 marks)', 'b) Stage 1: intact skin with non-blanchable redness. Stage 2: partial-thickness loss of skin with exposed dermis - a shallow open ulcer with a pink wound bed or an intact/ ruptured serum-filled blister. Stage 3: full-thickness skin loss; subcutaneous fat may be visible, with slough or undermining, but no bone, tendon or muscle exposed. Stage 4: full-thickness skin and tissue loss with exposed or palpable bone, tendon, muscle or cartilage. Also: unstageable (base covered by slough or eschar) and deep tissue pressure injury (persistent deep red, maroon or purple discolouration).', null, '[{"point": "Stage 1 non-blanchable erythema of intact skin; Stage 2 partial-thickness skin loss with exposed dermis (shallow ulcer/ blister); Stage 3 full-thickness skin loss, fat visible, no bone/ tendon; Stage 4 full-thickness skin and tissue loss with exposed bone, tendon or muscle (also unstageable, deep tissue injury)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2022-s4', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I: Client Profile
Mr. Tshewang was admitted to medical unit of the hospital 3 days ago with pneumonia and heart failure. Upon admission, the client was having difficulty in breathing and had an elevated temperature and white blood cell count. Claforan IV was ordered to treat the pneumonia. His weight had increased by 6 pounds in 5 days preceding admission and he had significant swelling in his lower extremities. Mr. Tshewang was receiving IV furosemide twice a day. He became very short of breath while ambulating to the bathroom. To promote rest, an indwelling catheter was inserted. During the last 24 hours, his condition deteriorated and he was transferred to the intensive care unit (ICU).
Case study:
Mr. Tshewang was admitted to the ICU seven hours ago in septic shock. His last set of vital signs were BP 82/66, pulse 82, labored respiration of 32 per minute, temperature of 101.2 °F and his oxygen saturation is 90% on 6 liters of oxygen via mask. Mr. Tshewang''s skin is pale and moist, his radial pulse is fast and thready, capillary refill is 3 seconds, and he is complaining of nausea. The nurse auscultates crackles and wheezes in all lung fields and his bowel sound is hypoactive. Mr. Tshewang is restless and has difficulty answering questions at times because of slight confusion. The physician has ordered to monitor his urine output; his last hourly output was 18 ml.

1. Define shock. Discuss the potential causes of septic shock; and state at least three risk factors for developing septic shock. (10 marks)', 'Shock is a life-threatening state of circulatory failure in which tissue perfusion and oxygen delivery are not enough to meet cellular needs, leading to cell and organ dysfunction. Septic shock is sepsis with persistent hypotension that needs vasopressors to keep the MAP at or above 65 mmHg and a lactate above 2 mmol/L despite adequate fluids. Causes: infection by bacteria (gram-negative such as E. coli, Klebsiella, Pseudomonas; gram-positive such as Staphylococcus, Streptococcus), fungi or viruses, most often from pneumonia (as in Mr. Tshewang), urinary tract infection (including catheter-associated - he has an indwelling catheter), abdominal infections, wounds and infected IV lines. Risk factors: old age or infancy; weakened immunity and chronic illness (heart failure, diabetes, cancer, steroids); invasive devices such as urinary catheters, central lines and ventilators; recent surgery or long hospital stay; malnutrition.', null, '[{"point": "Definition: life-threatening circulatory failure - inadequate tissue perfusion and oxygen delivery for cellular needs; septic shock = sepsis with persistent hypotension needing vasopressors (MAP ≥65) and lactate >2 mmol/L despite fluids", "marks": 3}, {"point": "Causes: bacterial (gram-negative and gram-positive), fungal, viral infections - pneumonia, UTI/ catheter, abdominal, wound, IV lines/ invasive devices", "marks": 4}, {"point": "Three risk factors: extremes of age, immunosuppression/ chronic disease (diabetes, heart failure, cancer), invasive devices (catheter), recent surgery/ hospitalisation, malnutrition", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2022-case1', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I: Client Profile
Mr. Tshewang was admitted to medical unit of the hospital 3 days ago with pneumonia and heart failure. Upon admission, the client was having difficulty in breathing and had an elevated temperature and white blood cell count. Claforan IV was ordered to treat the pneumonia. His weight had increased by 6 pounds in 5 days preceding admission and he had significant swelling in his lower extremities. Mr. Tshewang was receiving IV furosemide twice a day. He became very short of breath while ambulating to the bathroom. To promote rest, an indwelling catheter was inserted. During the last 24 hours, his condition deteriorated and he was transferred to the intensive care unit (ICU).
Case study:
Mr. Tshewang was admitted to the ICU seven hours ago in septic shock. His last set of vital signs were BP 82/66, pulse 82, labored respiration of 32 per minute, temperature of 101.2 °F and his oxygen saturation is 90% on 6 liters of oxygen via mask. Mr. Tshewang''s skin is pale and moist, his radial pulse is fast and thready, capillary refill is 3 seconds, and he is complaining of nausea. The nurse auscultates crackles and wheezes in all lung fields and his bowel sound is hypoactive. Mr. Tshewang is restless and has difficulty answering questions at times because of slight confusion. The physician has ordered to monitor his urine output; his last hourly output was 18 ml.

2. Shock affects all body systems. Discuss the signs and symptoms the shock produces in the following systems: respiratory, cardiovascular, neurological, and hematological. (10 marks)', 'Respiratory: rapid, laboured breathing (RR 32), hypoxaemia (SpO2 90% on oxygen), crackles and wheezes; acute respiratory distress syndrome may develop; early respiratory alkalosis, later acidosis and respiratory failure. Cardiovascular: hypotension (82/66), narrow pulse pressure, tachycardia with a weak, thready pulse, capillary refill of 3 seconds or more, pale, cool and moist skin (early septic shock may be warm and flushed), arrhythmias and myocardial depression. Neurological: restlessness and anxiety, then confusion and difficulty answering questions (as in Mr. Tshewang), lethargy and finally coma, because of reduced cerebral perfusion. Haematological: raised (or very low) white cell count, low platelets, disseminated intravascular coagulation with bleeding from sites and microthrombi, anaemia and raised lactate.', null, '[{"point": "Respiratory: tachypnoea, laboured breathing, hypoxaemia (SpO2 90%), crackles, ARDS, respiratory alkalosis then acidosis", "marks": 2.5}, {"point": "Cardiovascular: hypotension, tachycardia, weak thready pulse, delayed capillary refill, narrow pulse pressure, cold clammy (or early warm) skin, arrhythmias", "marks": 2.5}, {"point": "Neurological: restlessness, anxiety, confusion, lethargy progressing to coma", "marks": 2.5}, {"point": "Haematological: leucocytosis/ leucopenia, thrombocytopenia, DIC (bleeding, clotting), raised lactate", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2022-case1', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I: Client Profile
Mr. Tshewang was admitted to medical unit of the hospital 3 days ago with pneumonia and heart failure. Upon admission, the client was having difficulty in breathing and had an elevated temperature and white blood cell count. Claforan IV was ordered to treat the pneumonia. His weight had increased by 6 pounds in 5 days preceding admission and he had significant swelling in his lower extremities. Mr. Tshewang was receiving IV furosemide twice a day. He became very short of breath while ambulating to the bathroom. To promote rest, an indwelling catheter was inserted. During the last 24 hours, his condition deteriorated and he was transferred to the intensive care unit (ICU).
Case study:
Mr. Tshewang was admitted to the ICU seven hours ago in septic shock. His last set of vital signs were BP 82/66, pulse 82, labored respiration of 32 per minute, temperature of 101.2 °F and his oxygen saturation is 90% on 6 liters of oxygen via mask. Mr. Tshewang''s skin is pale and moist, his radial pulse is fast and thready, capillary refill is 3 seconds, and he is complaining of nausea. The nurse auscultates crackles and wheezes in all lung fields and his bowel sound is hypoactive. Mr. Tshewang is restless and has difficulty answering questions at times because of slight confusion. The physician has ordered to monitor his urine output; his last hourly output was 18 ml.

3. The physician evaluating Mr. Tshewang asks the nurse to determine the pulse pressure. What is a pulse pressure? Discuss the complications of septic shock. (10 marks)', 'Pulse pressure is the difference between the systolic and diastolic blood pressure. For Mr. Tshewang: 82 - 66 = 16 mmHg, which is narrow (normal about 40 mmHg) and reflects a low stroke volume and vasoconstriction. Complications of septic shock: acute kidney injury (his urine output is only 18 ml/hour), acute respiratory distress syndrome and respiratory failure needing ventilation, disseminated intravascular coagulation, myocardial depression and arrhythmias, liver dysfunction (jaundice, coagulopathy), gastrointestinal ischaemia, stress ulcers and paralytic ileus (hypoactive bowel sounds), metabolic acidosis and hyperglycaemia, multiple organ dysfunction syndrome and death.', null, '[{"point": "Pulse pressure = systolic - diastolic BP; Mr Tshewang 82 - 66 = 16 mmHg (narrow; normal about 40) - low stroke volume", "marks": 3}, {"point": "Complications: acute kidney injury (urine 18 ml/h), ARDS/ respiratory failure, DIC, multiple organ dysfunction syndrome, myocardial dysfunction/ arrhythmias, liver failure, stress ulcer/ GI bleeding, hyperglycaemia, death", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2022-case1', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I: Client Profile
Mr. Tshewang was admitted to medical unit of the hospital 3 days ago with pneumonia and heart failure. Upon admission, the client was having difficulty in breathing and had an elevated temperature and white blood cell count. Claforan IV was ordered to treat the pneumonia. His weight had increased by 6 pounds in 5 days preceding admission and he had significant swelling in his lower extremities. Mr. Tshewang was receiving IV furosemide twice a day. He became very short of breath while ambulating to the bathroom. To promote rest, an indwelling catheter was inserted. During the last 24 hours, his condition deteriorated and he was transferred to the intensive care unit (ICU).
Case study:
Mr. Tshewang was admitted to the ICU seven hours ago in septic shock. His last set of vital signs were BP 82/66, pulse 82, labored respiration of 32 per minute, temperature of 101.2 °F and his oxygen saturation is 90% on 6 liters of oxygen via mask. Mr. Tshewang''s skin is pale and moist, his radial pulse is fast and thready, capillary refill is 3 seconds, and he is complaining of nausea. The nurse auscultates crackles and wheezes in all lung fields and his bowel sound is hypoactive. Mr. Tshewang is restless and has difficulty answering questions at times because of slight confusion. The physician has ordered to monitor his urine output; his last hourly output was 18 ml.

4. A dopamine drip has been ordered.
(i) Discuss what this medication is for, and side effects that the nurse must monitor. (5 marks)
(ii) The order reads 8 mcg/kg/min of dopamine. The nurse has prepared 800 mg in 500 ml of 0.9% NaCl. Mr. Tshewang''s weight is 60 kg. At what rate should the nurse program the IV pump to run (ml/hr)? (5 marks) (10 marks)', '(i) Dopamine is a catecholamine vasopressor and inotrope. In moderate to high doses it stimulates beta-1 receptors (stronger heart contraction, higher cardiac output) and alpha receptors (vasoconstriction), raising blood pressure and organ perfusion in shock once fluids have been given. The nurse monitors BP, heart rate and rhythm continuously (tachycardia, arrhythmias, hypertension), chest pain or ischaemia, headache, nausea and vomiting, urine output and peripheral perfusion, and the IV site for extravasation, which causes tissue necrosis (give through a central line; phentolamine is the antidote). It must not be stopped suddenly.
(ii) Dose per minute = 8 mcg × 60 kg = 480 mcg/min; per hour = 480 × 60 = 28,800 mcg = 28.8 mg/hour. Concentration = 800 mg ÷ 500 ml = 1.6 mg/ml. Rate = 28.8 ÷ 1.6 = 18 ml/hour.', null, '[{"point": "(i) Vasopressor/ inotrope (catecholamine): raises BP, cardiac output and perfusion in shock after fluids; side effects to monitor: tachycardia, arrhythmias, hypertension, chest pain/ ischaemia, nausea/ vomiting, headache, extravasation - tissue necrosis (give via central line, phentolamine), urine output", "marks": 5}, {"point": "(ii) 8 × 60 = 480 mcg/min = 28.8 mg/h; concentration 800/500 = 1.6 mg/ml; 28.8 ÷ 1.6 = 18 ml/h", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2022-case1', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I: Client Profile
Mr. Tshewang was admitted to medical unit of the hospital 3 days ago with pneumonia and heart failure. Upon admission, the client was having difficulty in breathing and had an elevated temperature and white blood cell count. Claforan IV was ordered to treat the pneumonia. His weight had increased by 6 pounds in 5 days preceding admission and he had significant swelling in his lower extremities. Mr. Tshewang was receiving IV furosemide twice a day. He became very short of breath while ambulating to the bathroom. To promote rest, an indwelling catheter was inserted. During the last 24 hours, his condition deteriorated and he was transferred to the intensive care unit (ICU).
Case study:
Mr. Tshewang was admitted to the ICU seven hours ago in septic shock. His last set of vital signs were BP 82/66, pulse 82, labored respiration of 32 per minute, temperature of 101.2 °F and his oxygen saturation is 90% on 6 liters of oxygen via mask. Mr. Tshewang''s skin is pale and moist, his radial pulse is fast and thready, capillary refill is 3 seconds, and he is complaining of nausea. The nurse auscultates crackles and wheezes in all lung fields and his bowel sound is hypoactive. Mr. Tshewang is restless and has difficulty answering questions at times because of slight confusion. The physician has ordered to monitor his urine output; his last hourly output was 18 ml.

5. List five priority nursing diagnoses for Mr. Tshewang. (10 marks)', '(1) Ineffective peripheral (and renal, cerebral) tissue perfusion related to septic vasodilation and low cardiac output, as evidenced by BP 82/66, thready pulse, capillary refill 3 s and urine 18 ml/hour. (2) Impaired gas exchange related to pneumonia and pulmonary congestion, as evidenced by SpO2 90% on 6 L, RR 32, crackles and wheezes. (3) Decreased cardiac output related to heart failure and septic myocardial depression. (4) Hyperthermia related to infection (101.2 °F). (5) Acute confusion and risk for injury related to cerebral hypoperfusion. Others: excess fluid volume (heart failure, oedema), risk for spread of infection (catheter), nausea and imbalanced nutrition, anxiety, activity intolerance.', null, '[{"point": "Five, 2 marks each, with related factor: ineffective tissue perfusion/ decreased cardiac output; impaired gas exchange/ ineffective breathing pattern; fluid volume imbalance (excess from heart failure/ deficient effective volume); hyperthermia; acute confusion/ risk for injury; risk for/ infection; impaired urinary elimination/ risk for kidney injury; nausea/ imbalanced nutrition; anxiety; activity intolerance", "marks": 10}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2022-case1', 5, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Deki, a 38-years-old female with POG of 36 weeks arrives to the Emergency department with severe headache. She says that her headache does not get relieved even after taking pain killers. She also informs the doctor that she keeps on seeing floaters and had 2 episodes of vomiting. On examination, patient has facial puffiness and some swelling in the feet. She also complains of pain in the upper abdomen.
The patient''s vital signs are as follows:
BP: 165/98 mmHg
PR: 104 b/min
RR: 32 t/min
SpO2: 96% in room air
The nurse instructs the patient to give urine sample.
15 minutes after arrival to Emergency department
After handing over the urine sample, patient gets into the bed. The patient develops seizure. The nurse calls for help and other nurses enter the room. They call patient''s name, apply oxygen and protect the patient. A nurse calls the doctor and explains that patient is having seizure.

1. Why is the patient advised to give urine sample? (5 marks)', 'Deki has high blood pressure (165/98), headache, visual disturbance, oedema and epigastric pain at 36 weeks - features of preeclampsia. The urine sample is tested for protein (dipstick, protein:creatinine ratio or 24-hour collection): proteinuria with hypertension after 20 weeks confirms preeclampsia and helps judge severity and kidney involvement. Urinalysis also checks for ketones (after vomiting), glucose and infection, and gives a baseline for monitoring.', null, '[{"point": "To test for proteinuria (dipstick ≥1+/ protein:creatinine ratio) - with BP ≥140/90 after 20 weeks it confirms preeclampsia", "marks": 3}, {"point": "Also severity/ other: urinalysis for infection, ketones (vomiting), glucose; baseline for monitoring output and renal function", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2022-case2', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Deki, a 38-years-old female with POG of 36 weeks arrives to the Emergency department with severe headache. She says that her headache does not get relieved even after taking pain killers. She also informs the doctor that she keeps on seeing floaters and had 2 episodes of vomiting. On examination, patient has facial puffiness and some swelling in the feet. She also complains of pain in the upper abdomen.
The patient''s vital signs are as follows:
BP: 165/98 mmHg
PR: 104 b/min
RR: 32 t/min
SpO2: 96% in room air
The nurse instructs the patient to give urine sample.
15 minutes after arrival to Emergency department
After handing over the urine sample, patient gets into the bed. The patient develops seizure. The nurse calls for help and other nurses enter the room. They call patient''s name, apply oxygen and protect the patient. A nurse calls the doctor and explains that patient is having seizure.

2. Why is the patient not advised intravenous fluid? (5 marks)', 'In preeclampsia the blood vessel lining is damaged, capillaries leak and plasma protein (oncotic pressure) is low, so extra intravenous fluid does not stay in the circulation but leaks into the tissues. This can cause pulmonary oedema (she already breathes at 32/min), cerebral oedema and worsening generalised oedema, even though the intravascular volume is low. Fluids are therefore restricted (total about 80 ml/hour or 1 ml/kg/hour) and intake and output are monitored strictly.', null, '[{"point": "Preeclampsia: endothelial damage, capillary leak and low plasma oncotic pressure - IV fluids move into tissues", "marks": 2}, {"point": "Risk of pulmonary oedema (RR 32 already), cerebral oedema, worsening oedema; fluids restricted (about 80 ml/h total), strict intake-output", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2022-case2', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Deki, a 38-years-old female with POG of 36 weeks arrives to the Emergency department with severe headache. She says that her headache does not get relieved even after taking pain killers. She also informs the doctor that she keeps on seeing floaters and had 2 episodes of vomiting. On examination, patient has facial puffiness and some swelling in the feet. She also complains of pain in the upper abdomen.
The patient''s vital signs are as follows:
BP: 165/98 mmHg
PR: 104 b/min
RR: 32 t/min
SpO2: 96% in room air
The nurse instructs the patient to give urine sample.
15 minutes after arrival to Emergency department
After handing over the urine sample, patient gets into the bed. The patient develops seizure. The nurse calls for help and other nurses enter the room. They call patient''s name, apply oxygen and protect the patient. A nurse calls the doctor and explains that patient is having seizure.

3. What happened to the patient after 15 minutes of arrival to the Emergency department? What is this condition known as? (4 marks)', 'Her severe preeclampsia progressed: cerebral vasospasm, oedema and irritation caused a generalised tonic-clonic seizure (convulsion). New-onset seizures in a woman with preeclampsia, with no other cause, is called eclampsia.', null, '[{"point": "She had a generalised (tonic-clonic) seizure/ convulsion due to cerebral irritation (vasospasm, oedema) from severe preeclampsia", "marks": 2}, {"point": "Condition: eclampsia (seizure in a woman with preeclampsia, not due to another cause)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2022-case2', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Deki, a 38-years-old female with POG of 36 weeks arrives to the Emergency department with severe headache. She says that her headache does not get relieved even after taking pain killers. She also informs the doctor that she keeps on seeing floaters and had 2 episodes of vomiting. On examination, patient has facial puffiness and some swelling in the feet. She also complains of pain in the upper abdomen.
The patient''s vital signs are as follows:
BP: 165/98 mmHg
PR: 104 b/min
RR: 32 t/min
SpO2: 96% in room air
The nurse instructs the patient to give urine sample.
15 minutes after arrival to Emergency department
After handing over the urine sample, patient gets into the bed. The patient develops seizure. The nurse calls for help and other nurses enter the room. They call patient''s name, apply oxygen and protect the patient. A nurse calls the doctor and explains that patient is having seizure.

4. What are the drugs of choice to prevent seizure and to treat high BP in pregnant women? (5 marks)', 'To prevent and treat seizures: magnesium sulphate is the drug of choice - e.g. 4 g IV loading dose over 15-20 minutes followed by 1 g/hour infusion (Zuspan), or the Pritchard IM regimen - monitoring patellar reflexes, respiratory rate and urine output, with calcium gluconate as the antidote for toxicity. To lower severe high BP: labetalol IV or oral, hydralazine IV, or oral immediate/ modified-release nifedipine; methyldopa is used for less severe or chronic hypertension. ACE inhibitors are avoided in pregnancy.', null, '[{"point": "Seizure prevention/ treatment: magnesium sulphate (e.g. Pritchard or Zuspan regimen; 4 g IV loading then maintenance), antidote calcium gluconate; monitor reflexes, RR, urine", "marks": 2.5}, {"point": "Antihypertensives: labetalol IV/ oral, hydralazine IV, nifedipine oral (methyldopa for chronic/ less severe)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2022-case2', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Deki, a 38-years-old female with POG of 36 weeks arrives to the Emergency department with severe headache. She says that her headache does not get relieved even after taking pain killers. She also informs the doctor that she keeps on seeing floaters and had 2 episodes of vomiting. On examination, patient has facial puffiness and some swelling in the feet. She also complains of pain in the upper abdomen.
The patient''s vital signs are as follows:
BP: 165/98 mmHg
PR: 104 b/min
RR: 32 t/min
SpO2: 96% in room air
The nurse instructs the patient to give urine sample.
15 minutes after arrival to Emergency department
After handing over the urine sample, patient gets into the bed. The patient develops seizure. The nurse calls for help and other nurses enter the room. They call patient''s name, apply oxygen and protect the patient. A nurse calls the doctor and explains that patient is having seizure.

5. Define the following.
(i) Preeclampsia (3 marks)
(ii) Eclampsia (3 marks) (6 marks)', '(i) Preeclampsia is a pregnancy-specific disorder of new-onset hypertension (BP 140/90 mmHg or more on two occasions) after 20 weeks of gestation with proteinuria, or, without proteinuria, with signs of maternal organ dysfunction - kidney, liver, neurological (headache, visual disturbance), haematological (low platelets) - or fetal growth restriction.
(ii) Eclampsia is the occurrence of new generalised tonic-clonic seizures in a woman with preeclampsia, before, during or after delivery, that cannot be attributed to another cause such as epilepsy.', null, '[{"point": "(i) New-onset hypertension (≥140/90 mmHg) after 20 weeks of gestation with proteinuria or other maternal organ dysfunction (renal, liver, neurological, haematological, uteroplacental)", "marks": 3}, {"point": "(ii) New-onset generalised tonic-clonic seizures in a woman with preeclampsia (antepartum, intrapartum or postpartum), not due to another cause", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2022-case2', 5, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Deki, a 38-years-old female with POG of 36 weeks arrives to the Emergency department with severe headache. She says that her headache does not get relieved even after taking pain killers. She also informs the doctor that she keeps on seeing floaters and had 2 episodes of vomiting. On examination, patient has facial puffiness and some swelling in the feet. She also complains of pain in the upper abdomen.
The patient''s vital signs are as follows:
BP: 165/98 mmHg
PR: 104 b/min
RR: 32 t/min
SpO2: 96% in room air
The nurse instructs the patient to give urine sample.
15 minutes after arrival to Emergency department
After handing over the urine sample, patient gets into the bed. The patient develops seizure. The nurse calls for help and other nurses enter the room. They call patient''s name, apply oxygen and protect the patient. A nurse calls the doctor and explains that patient is having seizure.

6. What are the risk factors of preeclampsia? (5 marks)', 'First pregnancy or a new partner; preeclampsia in a previous pregnancy; maternal age over 35 years (Deki is 38) or teenage pregnancy; multiple pregnancy (twins); pre-existing hypertension, diabetes, chronic kidney disease or autoimmune disease (antiphospholipid syndrome, lupus); obesity (BMI over 30); family history of preeclampsia; pregnancy by assisted reproduction; a long interval (over 10 years) between pregnancies; and molar pregnancy.', null, '[{"point": "Any five: first pregnancy/ new partner; previous preeclampsia; age >35 (Deki 38) or <18; multiple pregnancy; chronic hypertension, diabetes, kidney disease, autoimmune disease (APS, SLE); obesity; family history; IVF; long interval between pregnancies; molar pregnancy", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2022-case2', 6, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Deki, a 38-years-old female with POG of 36 weeks arrives to the Emergency department with severe headache. She says that her headache does not get relieved even after taking pain killers. She also informs the doctor that she keeps on seeing floaters and had 2 episodes of vomiting. On examination, patient has facial puffiness and some swelling in the feet. She also complains of pain in the upper abdomen.
The patient''s vital signs are as follows:
BP: 165/98 mmHg
PR: 104 b/min
RR: 32 t/min
SpO2: 96% in room air
The nurse instructs the patient to give urine sample.
15 minutes after arrival to Emergency department
After handing over the urine sample, patient gets into the bed. The patient develops seizure. The nurse calls for help and other nurses enter the room. They call patient''s name, apply oxygen and protect the patient. A nurse calls the doctor and explains that patient is having seizure.

7. What are the complications of preeclampsia? (5 marks)', 'Maternal: eclampsia; HELLP syndrome (haemolysis, elevated liver enzymes, low platelets); placental abruption; cerebral haemorrhage or stroke; pulmonary oedema; acute kidney injury; liver haematoma or rupture; disseminated intravascular coagulation; retinal detachment; long-term cardiovascular disease; maternal death. Fetal: intrauterine growth restriction, oligohydramnios, fetal distress (hypoxia), preterm birth (often iatrogenic) and stillbirth.', null, '[{"point": "Maternal: eclampsia, HELLP syndrome, placental abruption, stroke/ cerebral haemorrhage, pulmonary oedema, acute kidney injury, liver rupture, DIC, death", "marks": 3}, {"point": "Fetal: growth restriction, oligohydramnios, preterm birth, hypoxia/ fetal distress, stillbirth", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2022-case2', 7, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Deki, a 38-years-old female with POG of 36 weeks arrives to the Emergency department with severe headache. She says that her headache does not get relieved even after taking pain killers. She also informs the doctor that she keeps on seeing floaters and had 2 episodes of vomiting. On examination, patient has facial puffiness and some swelling in the feet. She also complains of pain in the upper abdomen.
The patient''s vital signs are as follows:
BP: 165/98 mmHg
PR: 104 b/min
RR: 32 t/min
SpO2: 96% in room air
The nurse instructs the patient to give urine sample.
15 minutes after arrival to Emergency department
After handing over the urine sample, patient gets into the bed. The patient develops seizure. The nurse calls for help and other nurses enter the room. They call patient''s name, apply oxygen and protect the patient. A nurse calls the doctor and explains that patient is having seizure.

8. What are the two nursing diagnoses for this patient? Develop a nursing care plan including goals and nursing interventions for one of the mentioned nursing diagnoses. Provide rationale against each nursing intervention. (15 marks)', 'Nursing diagnoses: (1) Risk for maternal injury (further seizures, falls, aspiration) related to cerebral irritability from eclampsia; (2) Risk for fetal injury (impaired fetal gas exchange) related to reduced uteroplacental perfusion and maternal seizures (also ineffective tissue perfusion, acute pain - headache, anxiety). Care plan for diagnosis 1. Goal: Deki will have no further seizures and no injury during hospital stay; airway stays clear; BP is kept below 160/110 (target about 140-150/90-100) within one hour. Interventions and rationale: place her on her left side and keep the airway clear with suction and oxygen ready - prevents aspiration and improves placental blood flow; keep the bed low with padded side rails and stay with her during a seizure - prevents falls and injury; give magnesium sulphate as ordered and check patellar reflexes, respiratory rate (at least 12/min) and urine output (at least 30 ml/hour) hourly, with calcium gluconate at hand - prevents seizures while detecting toxicity early; give antihypertensives as ordered and check BP every 15 minutes - lowers the risk of stroke and abruption; keep the room quiet with dim lights and group care - reduces stimuli that can trigger seizures; record strict intake and output and restrict fluids - prevents pulmonary oedema; monitor fetal heart continuously and prepare for delivery after stabilisation - delivery is the definitive treatment and protects the fetus; explain care to her and the family - reduces anxiety.', null, '[{"point": "Two diagnoses (2 each): risk for injury (maternal - seizures/ falls/ aspiration) related to cerebral irritability; risk for fetal injury/ impaired fetal gas exchange related to reduced placental perfusion; also ineffective tissue perfusion, excess fluid volume, acute pain (headache), anxiety", "marks": 4}, {"point": "Goals for one diagnosis (measurable, time-bound: no injury, no further seizure, BP <160/110/ target 140-150/90-100, airway patent)", "marks": 3}, {"point": "At least four interventions with rationale: seizure precautions (padded rails, low bed, suction and oxygen ready), left lateral position and airway, give magnesium sulphate and monitor toxicity (reflexes, RR ≥12, urine ≥30 ml/h, calcium gluconate ready), antihypertensives and BP every 15 min, quiet dim room, continuous fetal monitoring, strict intake-output, prepare for delivery", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Nursing", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2022-case2', 8, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A pregnant woman without known diabetes is usually screened for gestational diabetes with an oral glucose tolerance test at', null, 'Routine screening for gestational diabetes is done at 24-28 weeks, when insulin resistance rises.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '36-40 weeks', false, 1), ('B', '24-28 weeks', true, 2), ('C', '16-20 weeks', false, 3), ('D', '8-12 weeks', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to WHO, the whole procedure of handwashing with soap and water should take about', null, 'WHO: handwashing with soap and water takes 40-60 seconds; an alcohol hand rub takes 20-30 seconds.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '40-60 seconds', true, 1), ('B', '3 minutes', false, 2), ('C', '5-10 seconds', false, 3), ('D', '15 seconds', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
commit;

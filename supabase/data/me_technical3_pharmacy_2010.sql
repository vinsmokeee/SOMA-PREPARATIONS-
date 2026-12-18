-- ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'pharmacy', 'Pharmacy' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'pharmacy') is null then raise exception 'unknown specialisation pharmacy'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What diuretic therapeutic group does Mannitol belong?', null, 'Mannitol is filtered but not reabsorbed, holding water in the tubule: an osmotic diuretic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Osmotic diuretic', true, 1), ('B', 'Loop diuretic', false, 2), ('C', 'Potassium sparing diuretic', false, 3), ('D', 'Thiazide diuretic', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As per the national STI guideline the first line treatment for Gonorrhea is', null, 'WHO STI guidance: ceftriaxone (250 mg-1 g IM single dose, with azithromycin where resistance requires) is first line; penicillin and doxycycline are no longer reliable.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ceftriaxone', true, 1), ('B', 'Doxycycline', false, 2), ('C', 'Penicilin', false, 3), ('D', 'Erythromycin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following would be the most appropriate information to give the parent of a 2-year-old child who is to receive amoxicillin suspension for the treatment of acute otitis media?', null, 'Amoxicillin suspension must be shaken well to give an even dose; it can be taken with food.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Avoid dairy products while taking this medication.', false, 1), ('B', 'Avoid prolonged exposure to the sun.', false, 2), ('C', 'Doses must be taken on an empty stomach.', false, 3), ('D', 'Shake well before each dose.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The concept of preventing medication errors in the pharmacy is best characterized by a process that
i. Focuses on individuals.
ii. Establishes a disciplinary policy.
iii. Monitors errors over time.
iv. Reviews dispensing processes.', null, 'A systems approach monitors errors over time and reviews dispensing processes rather than blaming individuals.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'i and iii only', false, 1), ('B', 'ii and iv only', false, 2), ('C', 'iii and iv only', true, 3), ('D', 'i and ii only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'At a minimum, the adverse drug reaction monitoring and reporting program at a hospital should include which of the following?
1. Disseminating adverse drug reaction information for educational purposes
2. Reporting all adverse drug reactions to the DRA
3. Notifying the prescriber of any suspected adverse drug reaction
4. Informing the drug manufacturer of every adverse drug reaction', null, 'Minimum hospital ADR programme: notify the prescriber and share ADR information for education; reporting ''all'' ADRs to the regulator or manufacturer is not the minimum.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "flag", "issues": ["Uncertain: a fact in this answer could not be confirmed from a reliable source; the subject expert must check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2 and 3', false, 1), ('B', '1 and 3', true, 2), ('C', '2 and 4', false, 3), ('D', '1 and 4', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient who recently started taking atenolol comes into the pharmacy with a blood pressure of 132/78 mm Hg and a pulse of 54 beats per minute. Which of the following is the most appropriate action by the pharmacist?', null, 'A pulse of 54 on atenolol may be acceptable; ask about symptoms (orthostatic dizziness, exercise intolerance) before advising.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Advise the patient that these are normal values and not to worry.', false, 1), ('B', 'Call the physician and suggest that metoprolol might have a less pronounced effect on the patient''s heart rate.', false, 2), ('C', 'Ask the patient if he has noted any dizziness standing or decreased exercise tolerance.', true, 3), ('D', 'Advise the patient to discontinue atenolol immediately.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient has just been counseled on the appropriate use of her new prescription for isoniazid. Which of the following statements would verify that the patient has a good understanding of the possible side effects of this drug?', null, 'Flu-like symptoms, nausea and fatigue may signal isoniazid hepatitis; red urine is rifampicin.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '"I should report flu-like symptoms to my doctor."', true, 1), ('B', '"I need to wear sunscreen outside while I''m taking this drug."', false, 2), ('C', '"This medication can change the color of my urine to red."', false, 3), ('D', '"This medication can cause stiffness in my joints."', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A pharmacist is NOT required to initiate patient consultation when', null, 'Counselling is offered but a patient may decline it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The patient does not speak Dzongkha/English.', false, 1), ('B', 'The prescription is a refill, but the dose is changed.', false, 2), ('C', 'Appropriate auxiliary labels have been attached.', false, 3), ('D', 'The patient refuses consultation.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following should be used to assess the quality of care provided by a hospital pharmacist to patients receiving oral anticoagulation therapy?', null, 'Hospitalisation for GI bleeding is an outcome measure of anticoagulation care quality.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the number of patients seen per month', false, 1), ('B', 'the number of hospitalizations due to GI bleeding', true, 2), ('C', 'the number of people outside the hospital', false, 3), ('D', 'the number of patients with a warfarin rash', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient has been taking an opioid analgesic for the past three months for back pain resulting from a car accident. All of the following behaviors could be indicators of a developing addiction disorder, except:', null, 'Concern about side effects is normal behaviour, not a sign of addiction.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Incidents of lost prescriptions.', false, 1), ('B', 'Patient concerns regarding side effects.', true, 2), ('C', 'Frequent requests for early refills.', false, 3), ('D', 'Prescriptions from multiple physicians.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the most appropriate method for a pharmacist to recommend to patients for safe disposal of unused medications?', null, 'Return to a pharmacy take-back for safe disposal (incineration), not flushing or household waste.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'By gifting to friends and family', false, 1), ('B', 'Through the municipal waste collection system', false, 2), ('C', 'Through flushing to the local sewage system', false, 3), ('D', 'By return to the pharmacy', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following actions would not contribute to promoting a safe medication use system in a pharmacy?', null, 'Frequent rotation of staff through unfamiliar tasks increases error risk.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Offering developmental programs for staff education', false, 1), ('B', 'Rotating staff regularly to assume different responsibilities and tasks', true, 2), ('C', 'Attention to environmental conditions in the pharmacy', false, 3), ('D', 'Providing patients with information on medications', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a benefit of performing medication reconciliation activities in a hospital setting?', null, 'Medication reconciliation reduces errors and preventable ADRs and reveals non-adherence; it is not an inventory control tool.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reduction of inventory pilferage', true, 1), ('B', 'Reduction of preventable adverse effects', false, 2), ('C', 'Assessment of patient adherence to therapy', false, 3), ('D', 'Reduction of medication errors', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Factors that determine bioequivalence of two brands of a drug include:
1. The taste of the preparations.
2. The physical appearance of the preparations.
3. Pharmacokinetic parameters of the preparations.', null, 'Bioequivalence is judged on pharmacokinetics (AUC, Cmax, Tmax) within 80-125%.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1 only', false, 1), ('B', '1 and 2 only', false, 2), ('C', '2 and 3 only', false, 3), ('D', '3 only', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During a busy period in the pharmacy, a regular patient comes in for refills. Inadvertently, the vial he receives for atorvastatin contains atenolol instead. If this error is not identified and corrected, then what is the most likely effect to be experienced by this patient?', null, 'Atenolol lowers BP and heart rate, causing light-headedness.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Heartburn', false, 1), ('B', 'Blurry vision', false, 2), ('C', 'Lightheadedness', true, 3), ('D', 'Diarrhea', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Given that 30 g of a mild corticosteroid ointment covers the entire surface of any adult for one application, how much ointment (in grams) should be dispensed for an 23 year old patient who requires treatment on approximately 20% of his body with twice daily application for 14 days?', null, '20% of 30 g = 6 g per application x 2 per day x 14 days = 168 g.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '124 g', false, 1), ('B', '84 g', false, 2), ('C', '168 g', true, 3), ('D', '12 g', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A pharmacist is conducting public education sessions on the role of inhaled medications in patients with asthma. Which of the following is the most appropriate indicator of improved asthma control?', null, 'Fewer reliever doses per month shows better overall control (exercise pre-treatment is preventive use).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Decrease in the number of bronchodilator doses used per month.', true, 1), ('B', 'Decrease in the number of corticosteroid doses used per month.', false, 2), ('C', 'Decrease in the number of bronchodilator doses used prior to exercise.', false, 3), ('D', 'Increase in the number of bronchodilator prescriptions filled per month.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are appropriate suggestions for a pharmacist to give to a patient with allergic rhinitis (hay fever) from multiple environmental triggers, to minimize exposure to possible allergens, except:', null, 'Opening windows lets in pollen and outdoor allergens.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Wash bed linens regularly in hot water.', false, 1), ('B', 'Open windows to get fresh air into the home.', true, 2), ('C', 'Use mattress and pillow covers.', false, 3), ('D', 'Clean and vacuum on a regular basis.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ethical principle of veracity requires that pharmacists:', null, 'Veracity = truthfulness; autonomy, beneficence and non-maleficence are the others.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Act with honesty, without deception.', true, 1), ('B', 'Do good to patients, placing the benefit of the patient over other factors such as cost.', false, 2), ('C', 'Respect the rights of others to make choices.', false, 3), ('D', 'Avoid, remove or prevent harm.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All the following drugs are Beta-blockers except', null, 'Nifedipine is a dihydropyridine calcium channel blocker.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Carvedilol', false, 1), ('B', 'Propranolol', false, 2), ('C', 'Nifedipine', true, 3), ('D', 'Atenolol', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following drugs requires administration on an empty stomach?', null, 'Isoniazid absorption is reduced by food; take on an empty stomach.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Prednisone', false, 1), ('B', 'Naproxen', false, 2), ('C', 'Metformin', false, 3), ('D', 'Isoniazid', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hospitals or managed health-care organizations list drugs that have been approved for use on the basis of therapeutic and economic considerations. What is the common name of such a list of drugs?', null, 'A formulary is the approved list of medicines for an institution.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Investigational drug list.', false, 1), ('B', 'Controlled drug compendium.', false, 2), ('C', 'Formulary.', true, 3), ('D', 'Therapeutic compendium', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The maximum dose of Paracetamol within 24 hours is', null, 'Among the options, 60 mg/kg/day is the usual daily maximum for children (adults 4 g/day).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '60mg/kg', true, 1), ('B', '15mg/kg', false, 2), ('C', '40mg/kg', false, 3), ('D', '20mg/kg', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Diazepam 5mg tablet was prescribed as 1tab h.s, what will you advise to the patient?', null, 'h.s. (hora somni) = at bedtime.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'To take one tablet in the morning', false, 1), ('B', 'To take one tablet at bed time', true, 2), ('C', 'To take one tablet with meals', false, 3), ('D', 'To take one tablet after dinner', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not an anti-diabetic agent', null, 'Ketoconazole is an azole antifungal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Glibenclamide', false, 1), ('B', 'Ketoconazole', true, 2), ('C', 'Metformin', false, 3), ('D', 'Insulin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'There is potential for drug interaction to occur several weeks after the Amiodarone treatment is stopped because', null, 'Amiodarone''s very long half-life (about 50 days) keeps it active for weeks after stopping.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'it has no half life', false, 1), ('B', 'None of the above', false, 2), ('C', 'it has short half life', false, 3), ('D', 'it has long half life', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Mention at least five main inclusion criteria for the selection of drugs to be included in the Essential Drug List. (5 marks)', 'WHO criteria (used by Bhutan''s essential medicines committee): 1. Public health relevance - medicines for the priority diseases and conditions of the population, based on disease burden. 2. Efficacy - sound and adequate evidence of efficacy from clinical studies. 3. Safety - an acceptable benefit-risk profile in general use. 4. Comparative cost-effectiveness - the total cost of treatment, not just unit price, compared with alternatives; when two medicines are similar, choose the one with the best evidence, best pharmacokinetics, lowest cost and local availability. 5. Quality and stability - available in reliable quality and stable under the storage conditions of the country (heat, humidity), in suitable dosage forms. 6. Single-ingredient products preferred; fixed-dose combinations only when they are proven to give better efficacy, safety or adherence (e.g. TB 4FDC, ART). 7. Suitability for the health system - matched to the level of care (BHU, district, referral hospital), staff skills and diagnostic facilities. 8. Listed by international nonproprietary (generic) name, using the WHO Model List as reference.', null, '[{"point": "Relevance to public health/ disease burden (prevalence of diseases in Bhutan)", "marks": 1}, {"point": "Proven efficacy and safety (sound evidence)", "marks": 1}, {"point": "Comparative cost-effectiveness (total treatment cost)", "marks": 1}, {"point": "Quality, stability in storage, available dosage forms; single compounds preferred over fixed-dose combinations unless proven benefit", "marks": 1}, {"point": "Feasibility/ suitability for the health system: trained staff, diagnostic facilities, level of care; listed by generic (INN) name; WHO Model List as reference", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "flag", "issues": ["Source: WHO, Selection of essential medicines (criteria) https://www.who.int/groups/expert-committee-on-selection-and-use-of-essential-medicines/essential-medicines-lists", "Bhutan''s own NEML selection procedure could not be checked; the WHO criteria it follows are given.", "Uncertain: a fact in this answer could not be confirmed from a reliable source; the subject expert must check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Mention five criteria in good dispensing practice that will promote rationale use of Drugs (5 marks)', '1. Receive and read the prescription carefully: check the patient''s identity, prescriber, date, legibility and completeness; check dose, frequency, duration, interactions, contraindications and allergies, and clarify doubts with the prescriber (never guess). 2. Select and prepare correctly: pick the right medicine, strength and dosage form, check the expiry date and appearance, count or measure accurately using clean equipment (no touching tablets by hand), and dispense the correct quantity for the full course. 3. Label and pack properly: a clear label with the patient''s name, medicine name and strength, dose, frequency, duration, special instructions (e.g. ''after food'', ''shake well'') and date, in clean, suitable containers. 4. Counsel the patient: explain how and when to take the medicine, how long, expected side effects, what to avoid, storage, and check understanding by asking the patient to repeat. 5. Record and check: perform a final check (ideally by a second person), keep dispensing records/ registers (especially for controlled medicines), and work in a clean, organised dispensary with trained staff following standard operating procedures. Together these ensure the right patient gets the right medicine in the right dose for the right duration, which is rational use.', null, '[{"point": "Receive and validate the prescription (patient details, legibility, dose, interactions, allergies); clarify with prescriber", "marks": 1}, {"point": "Accurate selection and preparation: right drug, strength, dosage form, quantity; check expiry; count hygienically", "marks": 1}, {"point": "Proper labelling and packaging: name, strength, dose, frequency, duration, patient name, date, warnings", "marks": 1}, {"point": "Patient counselling and checking understanding; give information on use, side effects, storage", "marks": 1}, {"point": "Recording/ documentation, final check, good dispensing environment, trained staff, SOPs", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Mention at least four things that must be included in the prescription writing. (5 marks)', 'A complete prescription contains: 1. Prescriber''s name, qualification and registration number, address of the health facility and contact details, with signature (and stamp). 2. Date of the prescription. 3. Patient''s full name, age (and weight for children and when dose depends on weight), sex, and address or hospital registration number. 4. The diagnosis or indication. 5. The superscription ''Rx'' and, for each medicine, the generic (INN) name, strength and dosage form (e.g. amoxicillin 500 mg capsule), the dose, frequency, route and duration of treatment, and the total quantity to be supplied (written in words and figures for controlled drugs). 6. Instructions for the patient and warnings (e.g. take after food), and the number of refills if any. It must be legible, avoid error-prone abbreviations (write ''units'', not ''U''; no trailing zeros) and have any unused space crossed out.', null, '[{"point": "Prescriber details: name, qualification/ registration, address/ facility, signature; date", "marks": 1.5}, {"point": "Patient details: name, age (weight for children), sex, address/ registration number; diagnosis", "marks": 1}, {"point": "Medicine: generic name, strength, dosage form, dose, frequency, route, duration and/or total quantity", "marks": 2}, {"point": "Instructions/ warnings (e.g. before food), refills; legible writing, no unsafe abbreviations", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 1:
Mr. Sangay, 49/m was brought with c/o pain, swelling and sore left arm. His past medical history revealed Type II Diabetes mellitus, O/E afebrile, BP 140/90mm of Hg, pulse 90/min. Provisional diagnosis type II diabetes with diabetic foot and was admitted in the medical ward. He was prescribed the following drugs:
1. IVF-normal saline
2. Inj ceftraizone 1 g iv bd
3. Inj cloxacillin 500mg IV 6 hourly
4. Inj plain insulin on sliding scale
5. Vitamin C 500mg twice daily
6. Enapril 5 mg bd
7. Aspirin 75mg od
8. Amlodipine 5mg od
9. Tramadol 1cap sos
10. Tab Lasix 40mg od
He was advised to undertake the following tests:
CBC, HBA1C, FBS, PP, LFT, RFT, S.Creatinine, Urine CS/RE, USG abd, Funduscopy, ECG, X-ray LT. Arm.

a. What are the indications for the drugs above for Mr. Sangay? (Drug - Indication: Ceftraizone, Cloxacillin, plain insulin, Enalapril, Aspirin, Amlodipine, Tramadol) (8 marks)', 'Ceftriaxone - a third-generation cephalosporin for the bacterial infection (diabetic foot/ cellulitis of the left arm), covering Gram-negative bacilli and streptococci. Cloxacillin - an anti-staphylococcal penicillin for Staphylococcus aureus and streptococci, the main causes of skin and soft-tissue infection. Plain (soluble/ regular) insulin on a sliding scale - to control blood glucose during acute infection, when oral agents are unreliable and insulin needs change with stress. Enalapril - an ACE inhibitor for his raised BP (140/90) and kidney protection in diabetes. Aspirin 75 mg - antiplatelet for prevention of heart attack and stroke in a diabetic with hypertension (cardiovascular risk reduction). Amlodipine - a calcium channel blocker added to control hypertension. Tramadol - an opioid-like analgesic as needed for the pain of the infected, swollen arm. (Normal saline for hydration, vitamin C as a supplement for wound healing, and furosemide for fluid overload/ oedema or BP.)', null, '[{"point": "Ceftriaxone and cloxacillin: infected diabetic foot/ cellulitis of the arm - broad cover of Gram-negatives and staphylococci/ streptococci", "marks": 2.5}, {"point": "Plain (regular) insulin sliding scale: control of hyperglycaemia during acute infection/ admission", "marks": 1.5}, {"point": "Enalapril: hypertension, renal protection in diabetes; amlodipine: hypertension (add-on)", "marks": 2}, {"point": "Aspirin: cardiovascular (antiplatelet) prophylaxis in a diabetic with hypertension; tramadol: pain relief as needed", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2010-case1', 1, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 1:
Mr. Sangay, 49/m was brought with c/o pain, swelling and sore left arm. His past medical history revealed Type II Diabetes mellitus, O/E afebrile, BP 140/90mm of Hg, pulse 90/min. Provisional diagnosis type II diabetes with diabetic foot and was admitted in the medical ward. He was prescribed the following drugs:
1. IVF-normal saline
2. Inj ceftraizone 1 g iv bd
3. Inj cloxacillin 500mg IV 6 hourly
4. Inj plain insulin on sliding scale
5. Vitamin C 500mg twice daily
6. Enapril 5 mg bd
7. Aspirin 75mg od
8. Amlodipine 5mg od
9. Tramadol 1cap sos
10. Tab Lasix 40mg od
He was advised to undertake the following tests:
CBC, HBA1C, FBS, PP, LFT, RFT, S.Creatinine, Urine CS/RE, USG abd, Funduscopy, ECG, X-ray LT. Arm.

b. Describe the therapeutic group of the above drugs and explain their mechanism of action and the rationale for the use of each one of them in Mr. Sangay''s case (17 marks)', 'Ceftriaxone - third-generation cephalosporin (beta-lactam): binds penicillin-binding proteins and blocks transpeptidation (cross-linking) of peptidoglycan, so the cell wall weakens and bacteria lyse (bactericidal). Rationale: broad empirical cover, including Gram-negative organisms common in diabetic infections, long half-life allowing once- or twice-daily dosing. Cloxacillin - penicillinase-resistant (anti-staphylococcal) penicillin: same beta-lactam mechanism, but its bulky side chain resists staphylococcal beta-lactamase. Rationale: Staphylococcus aureus is the commonest cause of cellulitis/ abscess and diabetic foot infection, and ceftriaxone''s staphylococcal activity is weaker. Plain (soluble) insulin - short-acting human insulin (hormone): binds the insulin receptor tyrosine kinase, increasing GLUT4-mediated glucose uptake in muscle and fat, glycogen synthesis, and reducing hepatic glucose output, lipolysis and ketogenesis. Rationale: during infection glucose rises and oral agents are unsafe/ inadequate; sliding scale allows dose adjustment to frequent glucose readings and good control aids healing and fights infection. Enalapril - ACE inhibitor (prodrug converted to enalaprilat): inhibits angiotensin-converting enzyme, reducing angiotensin II (vasoconstriction, aldosterone release) and increasing bradykinin, giving vasodilation and less sodium/ water retention. Rationale: first-choice antihypertensive in diabetes - lowers BP and protects kidneys (reduces albuminuria). Aspirin - antiplatelet (NSAID): irreversibly acetylates platelet COX-1, preventing thromboxane A2 formation for the platelet''s life (7-10 days). Rationale: secondary/ high-risk prevention of MI and stroke in a diabetic with hypertension. Amlodipine - dihydropyridine calcium channel blocker: blocks L-type calcium channels in vascular smooth muscle, causing arteriolar dilatation and lower peripheral resistance. Rationale: additional BP control to reach the diabetic target (<130-140/80). Tramadol - centrally acting synthetic opioid analgesic: weak mu-receptor agonist (via its metabolite O-desmethyltramadol) and inhibits reuptake of noradrenaline and serotonin. Rationale: moderate pain from the swollen infected arm, used as needed, with less respiratory depression than morphine.', null, '[{"point": "Ceftriaxone: 3rd-gen cephalosporin, beta-lactam - binds PBPs, inhibits cell wall cross-linking, bactericidal; broad empirical Gram-negative cover, once/twice daily", "marks": 3}, {"point": "Cloxacillin: penicillinase-resistant penicillin - same mechanism, stable to staphylococcal beta-lactamase; covers S. aureus in skin infection", "marks": 2.5}, {"point": "Insulin: hormone - binds insulin receptor (tyrosine kinase), GLUT4 glucose uptake, glycogen/ protein/ fat synthesis, lowers glucose; flexible control in acute illness", "marks": 3}, {"point": "Enalapril: ACE inhibitor (prodrug → enalaprilat) - blocks angiotensin II formation and bradykinin breakdown, vasodilation, less aldosterone; renoprotective in diabetes", "marks": 3}, {"point": "Aspirin: antiplatelet NSAID - irreversibly acetylates COX-1, blocks thromboxane A2; CV prophylaxis", "marks": 2}, {"point": "Amlodipine: dihydropyridine CCB - blocks L-type Ca channels in arteriolar smooth muscle, vasodilation; additional BP control", "marks": 2}, {"point": "Tramadol: centrally acting opioid analgesic - weak mu agonist + inhibits noradrenaline/ serotonin reuptake; moderate pain", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 17,
    1836, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2010-case1', 2, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 10.5, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 1:
Mr. Sangay, 49/m was brought with c/o pain, swelling and sore left arm. His past medical history revealed Type II Diabetes mellitus, O/E afebrile, BP 140/90mm of Hg, pulse 90/min. Provisional diagnosis type II diabetes with diabetic foot and was admitted in the medical ward. He was prescribed the following drugs:
1. IVF-normal saline
2. Inj ceftraizone 1 g iv bd
3. Inj cloxacillin 500mg IV 6 hourly
4. Inj plain insulin on sliding scale
5. Vitamin C 500mg twice daily
6. Enapril 5 mg bd
7. Aspirin 75mg od
8. Amlodipine 5mg od
9. Tramadol 1cap sos
10. Tab Lasix 40mg od
He was advised to undertake the following tests:
CBC, HBA1C, FBS, PP, LFT, RFT, S.Creatinine, Urine CS/RE, USG abd, Funduscopy, ECG, X-ray LT. Arm.

c. Expand each test advised for Mr. Sangay and explain the reason why the tests were done? (13 marks)', 'CBC - complete blood count: raised white cell count shows infection and its response to antibiotics; haemoglobin (anaemia) and platelets. HbA1c - glycated haemoglobin: average blood glucose over the past 2-3 months, showing long-term control. FBS - fasting blood sugar and PP - post-prandial (2-hour after meal) blood sugar: current glucose control and guidance for the insulin sliding scale. LFT - liver function tests (bilirubin, ALT, AST, ALP, albumin): baseline before drugs, liver disease, nutritional status. RFT - renal function tests (urea, electrolytes) and S. creatinine - serum creatinine: diabetic nephropathy, dehydration, potassium before an ACE inhibitor and furosemide, and dose adjustment of drugs. Urine CS/RE - culture and sensitivity/ routine examination: urinary infection, glucose, ketones (ketoacidosis), protein/ albumin (nephropathy). USG abd - ultrasonography of the abdomen: kidney size and structure, hidden collections or other sources of infection. Funduscopy - examination of the retina for diabetic and hypertensive retinopathy. ECG - electrocardiogram: silent ischaemia, left ventricular hypertrophy from hypertension, arrhythmia, and effects of potassium. X-ray LT arm - X-ray of the left arm: soft-tissue gas, foreign body, and bone involvement (osteomyelitis).', null, '[{"point": "CBC - complete blood count (WBC for infection, Hb, platelets); HbA1c - glycated haemoglobin (3-month glucose control); FBS - fasting blood sugar; PP - post-prandial blood sugar (current control, insulin dosing)", "marks": 4}, {"point": "LFT - liver function tests (baseline, drug metabolism); RFT - renal function tests and S. creatinine (nephropathy, drug doses - ceftriaxone, enalapril, furosemide, electrolytes K+)", "marks": 3}, {"point": "Urine CS/RE - culture & sensitivity/ routine examination (UTI, glucose, ketones, protein); USG abd - ultrasonography of abdomen (kidneys, other foci)", "marks": 3}, {"point": "Funduscopy (diabetic/ hypertensive retinopathy); ECG - electrocardiogram (ischaemia, LVH, hyperkalaemia); X-ray left arm (osteomyelitis, gas, foreign body)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 13,
    1404, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2010-case1', 3, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 1:
Mr. Sangay, 49/m was brought with c/o pain, swelling and sore left arm. His past medical history revealed Type II Diabetes mellitus, O/E afebrile, BP 140/90mm of Hg, pulse 90/min. Provisional diagnosis type II diabetes with diabetic foot and was admitted in the medical ward. He was prescribed the following drugs:
1. IVF-normal saline
2. Inj ceftraizone 1 g iv bd
3. Inj cloxacillin 500mg IV 6 hourly
4. Inj plain insulin on sliding scale
5. Vitamin C 500mg twice daily
6. Enapril 5 mg bd
7. Aspirin 75mg od
8. Amlodipine 5mg od
9. Tramadol 1cap sos
10. Tab Lasix 40mg od
He was advised to undertake the following tests:
CBC, HBA1C, FBS, PP, LFT, RFT, S.Creatinine, Urine CS/RE, USG abd, Funduscopy, ECG, X-ray LT. Arm.

d. What are the different types of diabetes and explain the differences in their therapeutic management? (6 marks)', 'Types (WHO/ ADA): Type 1 diabetes - autoimmune destruction of pancreatic beta cells causing absolute insulin deficiency, usually in children and young adults, prone to ketoacidosis; Type 2 diabetes - insulin resistance with relative insulin deficiency, usually adults with obesity, the commonest type; Gestational diabetes - glucose intolerance first recognised in pregnancy; Other specific types - monogenic (MODY), diseases of the pancreas (pancreatitis, cystic fibrosis), endocrine disorders and drug-induced (corticosteroids, thiazides). Management differences: Type 1 needs insulin from diagnosis for life (basal-bolus regimen or premixed twice daily, or pump), with carbohydrate counting, self-monitoring and education about hypoglycaemia and sick days; oral agents do not work alone. Type 2 starts with diet, exercise and weight loss, then metformin, adding other oral or injectable agents (sulfonylurea, DPP-4 inhibitor, SGLT2 inhibitor, GLP-1 agonist, pioglitazone) and insulin when control fails or in acute illness (as in Mr. Sangay); BP, lipids and CVD risk are treated too. Gestational diabetes is managed with diet and exercise, then insulin (metformin or glibenclamide in some guidelines), tight targets, and screening after delivery. Secondary diabetes is managed by treating the cause plus glucose-lowering therapy.', null, '[{"point": "Types: type 1 (autoimmune beta-cell destruction, absolute insulin deficiency), type 2 (insulin resistance + relative deficiency), gestational diabetes, other specific types (MODY, pancreatic, drug-induced - steroids)", "marks": 2}, {"point": "Management: type 1 - insulin for life (basal-bolus/ pump) + diet, monitoring; type 2 - lifestyle, then oral agents (metformin, sulfonylureas, DPP-4, SGLT2...), insulin when needed; gestational - diet, insulin (metformin) and postpartum screening; secondary - treat cause", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2010-case1', 4, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 1:
Mr. Sangay, 49/m was brought with c/o pain, swelling and sore left arm. His past medical history revealed Type II Diabetes mellitus, O/E afebrile, BP 140/90mm of Hg, pulse 90/min. Provisional diagnosis type II diabetes with diabetic foot and was admitted in the medical ward. He was prescribed the following drugs:
1. IVF-normal saline
2. Inj ceftraizone 1 g iv bd
3. Inj cloxacillin 500mg IV 6 hourly
4. Inj plain insulin on sliding scale
5. Vitamin C 500mg twice daily
6. Enapril 5 mg bd
7. Aspirin 75mg od
8. Amlodipine 5mg od
9. Tramadol 1cap sos
10. Tab Lasix 40mg od
He was advised to undertake the following tests:
CBC, HBA1C, FBS, PP, LFT, RFT, S.Creatinine, Urine CS/RE, USG abd, Funduscopy, ECG, X-ray LT. Arm.

f. Write one major side effect of Amlodipine, Enalapril, Cloxacillin, Tramadol, Ceftraizone and Insulin? (6 marks)', 'Amlodipine - peripheral (ankle) oedema; also flushing and headache. Enalapril - persistent dry cough (bradykinin); also hyperkalaemia, angioedema and first-dose hypotension. Cloxacillin - hypersensitivity reactions from rash to anaphylaxis (cross-allergy with other penicillins); also cholestatic jaundice. Tramadol - nausea, dizziness and constipation; serious - seizures, serotonin syndrome with SSRIs, dependence. Ceftriaxone - hypersensitivity, antibiotic-associated diarrhoea (Clostridioides difficile), biliary pseudolithiasis; must not be mixed with calcium-containing solutions. Insulin - hypoglycaemia (sweating, tremor, confusion); also weight gain and lipodystrophy at injection sites.', null, '[{"point": "Amlodipine: ankle (peripheral) oedema/ flushing, headache", "marks": 1}, {"point": "Enalapril: dry cough (also hyperkalaemia, angioedema, first-dose hypotension)", "marks": 1}, {"point": "Cloxacillin: hypersensitivity/ anaphylaxis (also GI upset, cholestatic jaundice)", "marks": 1}, {"point": "Tramadol: nausea, dizziness, constipation; seizures, serotonin syndrome, dependence", "marks": 1}, {"point": "Ceftriaxone: hypersensitivity, diarrhoea/ C. difficile, biliary sludge; calcium precipitation", "marks": 1}, {"point": "Insulin: hypoglycaemia (also weight gain, lipodystrophy)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2010-case1', 5, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY II:
Phuntsho is a 48 year old male with a long standing history of psoriasis. Over the last month, a topical corticosteroid has been prescribed for the psoriatic lesions on his face. This site (his face) has not been affected previously. He seeks a refill of the topical corticosteroid prescription.

a. What are the side effects which the pharmacist should monitor Phuntsho, when looking for the effects of excessive topical corticosteroid use? Explain the two common side effects of excessive use of topical corticosteroids and describe their symptoms (12 marks)', 'Effects to monitor in excessive topical steroid use: local - skin atrophy and thinning, striae, telangiectasia, purpura and easy bruising, steroid acne, perioral dermatitis and steroid rosacea (especially on the face), hypopigmentation, hypertrichosis, delayed wound healing, spread or masking of fungal, bacterial or viral infection (tinea incognito), contact allergy, and on stopping a potent steroid, rebound flare or conversion to unstable/ pustular psoriasis; near the eyes - raised intraocular pressure (glaucoma) and cataract; systemic (large areas, potent agents, occlusion) - adrenal (HPA axis) suppression and Cushing''s syndrome, hyperglycaemia, growth retardation in children. Two common effects: (1) Skin atrophy - steroids reduce fibroblast collagen synthesis and epidermal cell turnover; the skin becomes thin, shiny, wrinkled and fragile, almost transparent with visible small blood vessels (telangiectasia), develops stretch marks (striae) and bruises or tears easily; on the face changes may be permanent. (2) Steroid-induced rosacea/ perioral dermatitis - persistent facial redness with small papules and pustules around the mouth, nose and eyes, burning or stinging, and a rebound worsening each time the steroid is stopped, which leads patients to keep applying it (topical steroid dependence).', null, '[{"point": "Local side effects to monitor: skin atrophy/ thinning, striae, telangiectasia, purpura/ easy bruising, perioral dermatitis, steroid rosacea, acneiform eruptions, hypopigmentation, hypertrichosis, masking/ worsening infection (tinea incognito), rebound/ pustular psoriasis on stopping, glaucoma/ cataract near eyes; systemic: HPA suppression, Cushing''s", "marks": 4}, {"point": "Skin atrophy: thin, shiny, fragile, transparent skin with visible vessels (telangiectasia), striae, easy bruising, slow wound healing - face especially vulnerable", "marks": 4}, {"point": "Steroid-induced rosacea/ perioral dermatitis (facial): redness, papules and pustules around mouth/ nose/ eyes, burning; rebound flare when stopped (topical steroid dependence)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2010-case2', 1, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY II:
Phuntsho is a 48 year old male with a long standing history of psoriasis. Over the last month, a topical corticosteroid has been prescribed for the psoriatic lesions on his face. This site (his face) has not been affected previously. He seeks a refill of the topical corticosteroid prescription.

b. What is the treatment goal of psoriasis therapy for Phuntsho?
c. What are the body areas for which only low potency topical corticosteroids should be recommended? (4 marks)', 'b. Psoriasis is chronic and cannot be cured, so the goal is to control it: reduce or clear the plaques, scaling and itching, achieve long remissions with fewer flares, improve quality of life, and do so with the fewest side effects - in Phuntsho''s case avoiding steroid damage to the facial skin by using the lowest effective potency for short periods. c. Only low-potency steroids (e.g. hydrocortisone 1%) are used on thin or occluded skin: the face (especially eyelids), flexures and skin folds (axillae, groin, under the breasts), genital and perianal areas, and the skin of infants and young children; these areas absorb steroids more and atrophy quickly.', null, '[{"point": "b. Control (not cure): clear or reduce plaques, scaling, itching; long remissions; improve quality of life; minimise adverse effects - avoid steroid damage on face", "marks": 2}, {"point": "c. Face, eyelids, flexures/ skin folds (axillae, groin, under breasts), genitals/ perianal area, and infants/ children (thin skin)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2010-case2', 2, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY II:
Phuntsho is a 48 year old male with a long standing history of psoriasis. Over the last month, a topical corticosteroid has been prescribed for the psoriatic lesions on his face. This site (his face) has not been affected previously. He seeks a refill of the topical corticosteroid prescription.

d. List five anti-inflammatory drugs on the Essential drug list of Bhutan. Explain their mode of action and major side effects? (15 marks)', 'Examples from the essential list (the current NEML should be checked): ibuprofen, diclofenac, aspirin (acetylsalicylic acid), indomethacin (NSAIDs), and prednisolone, hydrocortisone, dexamethasone or betamethasone (corticosteroids). Mode of action: NSAIDs inhibit the cyclo-oxygenase enzymes (COX-1 and COX-2) that convert arachidonic acid to prostaglandins and thromboxane, so they reduce inflammation, pain and fever; aspirin acetylates COX irreversibly (also antiplatelet), while ibuprofen, diclofenac and indomethacin inhibit it reversibly. Corticosteroids enter cells and bind the cytoplasmic glucocorticoid receptor; the complex moves to the nucleus and changes gene transcription - it induces lipocortin (annexin-1), which inhibits phospholipase A2 and so blocks production of both prostaglandins and leukotrienes, and suppresses cytokines (IL-1, TNF), COX-2 and the migration and function of white cells, giving powerful anti-inflammatory and immunosuppressive effects. Major side effects: NSAIDs - dyspepsia, peptic ulceration and GI bleeding, kidney impairment, sodium and water retention with raised BP and worsening heart failure, bronchospasm in aspirin-sensitive asthma, increased cardiovascular risk (diclofenac), headache with indomethacin; aspirin - Reye''s syndrome in children under 16, bleeding, salicylism in overdose. Systemic corticosteroids - hyperglycaemia, hypertension, osteoporosis and fractures, weight gain and Cushingoid features, increased infections, peptic ulcer (with NSAIDs), mood changes, myopathy, cataract and glaucoma, skin thinning, and adrenal suppression (do not stop suddenly).', null, '[{"point": "Five drugs, e.g. ibuprofen, diclofenac, aspirin, indomethacin (NSAIDs); prednisolone/ hydrocortisone/ dexamethasone/ betamethasone (corticosteroids)", "marks": 5}, {"point": "NSAIDs: inhibit COX-1/ COX-2 → less prostaglandin synthesis (anti-inflammatory, analgesic, antipyretic); aspirin irreversible; corticosteroids: bind glucocorticoid receptor, alter gene transcription, induce lipocortin (inhibit phospholipase A2), suppress cytokines and immune cells", "marks": 5}, {"point": "Side effects: NSAIDs - gastric irritation/ ulcer/ bleeding, renal impairment, fluid retention/ hypertension, bronchospasm, CV risk; aspirin - Reye''s syndrome in children, bleeding; corticosteroids - hyperglycaemia, osteoporosis, infection, Cushingoid features, adrenal suppression, peptic ulcer, hypertension, myopathy, cataract", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "flag", "issues": ["Uncertain: a fact in this answer could not be confirmed from a reliable source; the subject expert must check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2010-case2', 3, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY II:
Phuntsho is a 48 year old male with a long standing history of psoriasis. Over the last month, a topical corticosteroid has been prescribed for the psoriatic lesions on his face. This site (his face) has not been affected previously. He seeks a refill of the topical corticosteroid prescription.

e. Can Phuntsho''s psoriasis possibly be treated with coal tar products? What are the advantages and disadvantages of coal tar products over topical corticosteroids? (6 marks)', 'Yes, coal tar preparations are an established treatment for chronic plaque psoriasis (e.g. coal tar solution or crude coal tar in ointments, creams, pastes and shampoos), though on the face they must be used with care or low strength because of irritation. Advantages over topical steroids: they do not cause skin atrophy, striae or telangiectasia; no tachyphylaxis or rebound flare on stopping; remissions after clearance tend to be longer; they are cheap and safe for long-term use; they reduce scaling and itching (anti-inflammatory, antiproliferative). Disadvantages: messy and unpleasant smell, stain skin, hair, clothes and bedding; may irritate the skin or cause folliculitis and acne; photosensitivity (avoid strong sunlight); slower response than potent steroids; poor patient acceptance and adherence; not suitable for acute, inflamed or pustular psoriasis, or flexures.', null, '[{"point": "Yes - coal tar (crude coal tar/ coal tar solution in ointments, shampoos) is effective for chronic plaque psoriasis; caution on the face (irritation)", "marks": 1.5}, {"point": "Advantages: no skin atrophy/ telangiectasia, no rebound or tachyphylaxis, longer remissions, cheap, safe for long-term use, anti-scaling/ antipruritic", "marks": 2.5}, {"point": "Disadvantages: messy, smells, stains skin/ clothes/ hair, irritation/ folliculitis, photosensitivity, slower onset, poor cosmetic acceptance; avoid on face/ flexures/ inflamed skin", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2010-case2', 4, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY II:
Phuntsho is a 48 year old male with a long standing history of psoriasis. Over the last month, a topical corticosteroid has been prescribed for the psoriatic lesions on his face. This site (his face) has not been affected previously. He seeks a refill of the topical corticosteroid prescription.

f. What are the counseling points for someone on Betamethasone? What are its contra-indications? What are its side effects?
g. Name two agents on EDL used as soothing agents of inflammatory skins and state their doses (13 marks)', 'f. Betamethasone valerate 0.1% (a potent topical steroid) - counselling: apply a thin layer only to the affected plaques, once or twice daily (one fingertip unit covers about two adult palms), and rub in gently; wash hands afterwards; do not use on the face, skin folds or genitals unless the doctor specifically says so, and never near the eyes; do not cover with dressings unless told; use for the shortest time (usually not more than 2-4 weeks continuously), then reduce gradually rather than stopping suddenly; use an emollient as well; report thinning, redness, spots or signs of infection; do not share. Contraindications: untreated bacterial, fungal or viral skin infections (impetigo, tinea, herpes, chickenpox), scabies, acne vulgaris, rosacea and perioral dermatitis, ulcerated skin, hypersensitivity to the product; caution in widespread plaque psoriasis (rebound/ pustular psoriasis) and in infants. Side effects: skin atrophy, striae, telangiectasia, purpura, perioral dermatitis and rosacea, acneiform eruption, hypopigmentation, hypertrichosis, worsening of infection, contact dermatitis, and with extensive use adrenal suppression and Cushing''s syndrome. g. Soothing agents (check the current NEML): calamine lotion - shake well and apply to the affected skin 2-3 times a day or as required; zinc oxide (cream/ ointment, e.g. 15%) - apply 2-3 times a day or after each nappy change; also emollients such as aqueous cream, white soft paraffin or liquid paraffin - apply liberally and as often as needed, and use as a soap substitute.', null, '[{"point": "f. Counselling: apply thinly (fingertip unit) once or twice daily to affected area only, wash hands, not on face/ flexures unless advised, do not cover/ occlude, shortest duration, taper not stop abruptly, report thinning/ infection; contraindications: untreated bacterial, fungal or viral skin infections (impetigo, tinea, herpes, scabies), acne, rosacea, perioral dermatitis, hypersensitivity, widespread plaque psoriasis (rebound); side effects as above (atrophy, striae, telangiectasia, rosacea, HPA suppression)", "marks": 8}, {"point": "g. e.g. calamine lotion - apply 2-3 times daily/ as needed; zinc oxide cream/ ointment - apply 2-3 times daily; emollients such as aqueous cream/ liquid paraffin/ white soft paraffin - apply liberally and often", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 13,
    1404, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "flag", "issues": ["Uncertain: a fact in this answer could not be confirmed from a reliable source; the subject expert must check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "source": {"title": "CSCE 2010 Main Examination, Technical Paper III, Pharmacy", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2010-case2', 5, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Giving clarithromycin to a patient taking simvastatin mainly increases the risk of', null, 'Clarithromycin strongly inhibits CYP3A4, raising simvastatin levels; stop the statin during the course or use azithromycin.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'hyperkalaemia', false, 1), ('B', 'loss of antibiotic effect', false, 2), ('C', 'hypoglycaemia', false, 3), ('D', 'myopathy and rhabdomyolysis', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Amoxicillin suspension 250 mg/5 mL is prescribed 375 mg three times daily for 7 days. What volume is needed?', null, '375 mg = 7.5 mL per dose x 3 doses x 7 days = 157.5 mL.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '157.5 mL', true, 1), ('B', '210 mL', false, 2), ('C', '105 mL', false, 3), ('D', '52.5 mL', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the WHO Certification Scheme, which document confirms that a medicine is authorised for sale in the exporting country?', null, 'The CPP, issued by the exporting country''s regulator, confirms marketing authorisation and GMP status; a certificate of analysis covers only one batch.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Import permit', false, 1), ('B', 'Material Safety Data Sheet', false, 2), ('C', 'Certificate of Pharmaceutical Product (CPP)', true, 3), ('D', 'Certificate of Analysis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a Type A (augmented, dose-related) adverse drug reaction?', null, 'Type A reactions are predictable extensions of the drug''s action; the others are Type B (bizarre, not dose-related).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): CSCE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stevens-Johnson syndrome with carbamazepine', false, 1), ('B', 'Bleeding with warfarin', true, 2), ('C', 'Aplastic anaemia with chloramphenicol', false, 3), ('D', 'Anaphylaxis with penicillin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
update public.questions set flagged = true, flag_note = 'Uncertain fact: the subject expert must check the answer before publishing.' where id in (select id from me_q where key in ('M5', 'S3', 'C2Q3', 'C2Q5'));
insert into public.question_appearances (question_id, year, note) select q.id, 2010, 'Also asked in CSCE 2010 Main Examination, Technical Paper III, Pharmacy (2010 MCQ 22)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2011' and strpos(q.stem, 'An example of a major drug-drug interaction would be:') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2010, 'Also asked in CSCE 2010 Main Examination, Technical Paper III, Pharmacy (2010 MCQ 25)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2011' and strpos(q.stem, 'To dispense an order calling for: prednisone 5 mg, one t.i.d. X 3') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2010, 'Also asked in CSCE 2010 Main Examination, Technical Paper III, Pharmacy (2010 SAQ i)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2011' and strpos(q.stem, 'What do you understand by Pharmacovigilance? List down its importance') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2010, 'Also asked in CSCE 2010 Main Examination, Technical Paper III, Pharmacy (2010 SAQ ii)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2011' and strpos(q.stem, 'List down the objective of the Essential Drugs program') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2010, 'Also asked in CSCE 2010 Main Examination, Technical Paper III, Pharmacy (2010 Case 1 part e)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2018' and strpos(q.stem, 'Describe the types of insulin preparations commercially available based on the onset and') > 0 on conflict do nothing;
commit;

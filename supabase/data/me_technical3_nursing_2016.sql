-- ME Paper III (Technical, Nursing): BCSE 2016, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'nursing', 'Nursing' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'nursing') is null then raise exception 'unknown specialisation nursing'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Nurses must function within the nurses'' Code of Ethics. The Code of Ethics is a set of formal guidelines for governing professional action and it assists the nurse in', null, 'A code of ethics guides the nurse''s professional judgement and decision-making in ethical problems (it does not allow care to be compromised).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'socialising with patients and their relatives.', false, 1), ('B', 'None of the above.', false, 2), ('C', 'problem solving where judgment is required.', true, 3), ('D', 'compromising patient care during time constraint.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following factors contributes to susceptibility to infections?', null, 'Poor nutrition weakens immunity (protein, vitamins, zinc) and skin integrity, so nutritional status is a direct host factor in susceptibility to infection.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Literacy status', false, 1), ('B', 'Economic status', false, 2), ('C', 'Nutritional status', true, 3), ('D', 'Social status', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A second year nursing student has just suffered a needle stick injury while working with an HIV-positive (AIDS) patient. Which of the following is the most important action that the nursing student should take?', null, 'After first aid (wash the wound with soap and water), the key step is to report and start post-exposure prophylaxis with antiretroviral drugs as soon as possible, ideally within 2 hours and no later than 72 hours.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Start prophylactic pentamidine treatment', false, 1), ('B', 'Start prophylactic ART treatment', true, 2), ('C', 'Seek counselling', false, 3), ('D', 'Immediately see a social worker', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'After injection of these drugs, the site should not be massaged.', null, 'Heparin sites are not massaged (bruising/ haematoma); insulin sites are not massaged (it changes the rate of absorption).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dexamethasone and Heparin', false, 1), ('B', 'Heparin and Insulin', true, 2), ('C', 'Ranitidine and Dexamethasone', false, 3), ('D', 'Insulin and Ranitidine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A COPD patient on oxygen therapy should be monitored for', null, 'In COPD with chronic CO2 retention, high-flow oxygen can reduce the hypoxic drive and worsen ventilation-perfusion mismatch, raising CO2 - CO2 narcosis (drowsiness, confusion). Oxygen is titrated to a target saturation of 88-92%.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Both a & b are wrong', false, 1), ('B', 'Both a & b are correct', false, 2), ('C', 'Oxygen narcosis', false, 3), ('D', 'Carbon dioxide narcosis', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A thirty-five-year-old male has been an insulin-dependent diabetic for five years and now is unable to urinate. Which of the following would you most likely suspect?', null, 'Diabetic autonomic neuropathy affects the bladder nerves (neurogenic bladder), causing urinary retention.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Somatic neuropathy', false, 1), ('B', 'Atherosclerosis', false, 2), ('C', 'Diabetic nephropathy', false, 3), ('D', 'Autonomic neuropathy', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse is putting together a presentation on meningitis. Which of the following microorganisms has not been linked to meningitis in humans?', null, 'Clostridioides (Clostridium) difficile causes antibiotic-associated diarrhoea and colitis, not meningitis; the other three are the classic causes of bacterial meningitis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'S. pneumoniae', false, 1), ('B', 'N. meningitidis', false, 2), ('C', 'C. difficile', true, 3), ('D', 'H. influenzae', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A frail 87-year-old female has recently been admitted to the hospital with increased confusion and falls over the last 2 weeks. She is also noted to have a mild left hemiparesis. Which of the following tests is most likely to be performed?', null, 'New confusion, falls and a one-sided weakness in an elderly person suggest an intracranial lesion such as a chronic subdural haematoma or stroke, so a CT scan of the head is done.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'FBC (full blood count)', false, 1), ('B', 'CT scan', true, 2), ('C', 'ECG (electrocardiogram)', false, 3), ('D', 'Thyroid function tests', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During blood transfusion, what must the nurse monitor for as a possible transfusion reaction?', null, 'The most dangerous transfusion reaction is the acute haemolytic reaction (ABO incompatibility): fever, chills, back pain, hypotension, dark urine - stop the transfusion at once.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Inflammatory reaction', false, 1), ('B', 'Haemolytic reaction', true, 2), ('C', 'Leucocyte reaction', false, 3), ('D', 'Resistance reaction', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse is making rounds taking vital signs. Which of the following sets of vital signs is abnormal?', null, 'A heart rate of 105/min is above the normal range for a 13-year-old (about 60-100/min); the other sets are within normal ranges for their ages.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '13-year-old female – 105 b.p.m., 22 resp/min, 105/60 mmHg', true, 1), ('B', '5-year-old male – 102 b.p.m., 24 resp/min, 90/65 mmHg', false, 2), ('C', '6-year-old female – 100 b.p.m., 26 resp/min, 90/70 mmHg', false, 3), ('D', '11-year-old male – 90 b.p.m., 22 resp/min, 100/70 mmHg', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient''s chart indicates a history of hyperkalaemia. Which of the following would you not expect to see if this condition were acute?', null, 'Acute hyperkalaemia causes muscle weakness, paraesthesias, bradycardia and arrhythmias; migraine is not a feature.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Migraines', true, 1), ('B', 'Decreased heart rate', false, 2), ('C', 'Paraesthesias', false, 3), ('D', 'Muscle weakness of the extremities', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'You are taking the history of a 14-year-old girl who has a body mass index (BMI) of 18. The girl reports inability to eat, induced vomiting and severe constipation. Which of the following would you most likely suspect?', null, 'Low BMI (18), refusal/ inability to eat, self-induced vomiting and constipation in an adolescent girl suggest anorexia nervosa (binge-purge type); in bulimia the weight is usually normal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bulimia', false, 1), ('B', 'Anorexia nervosa', true, 2), ('C', 'Systemic sclerosis', false, 3), ('D', 'Multiple sclerosis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The chain of infection contains all these components EXCEPT:', null, 'The chain of infection: infectious agent, reservoir, portal of exit, mode of transmission, portal of entry, susceptible host. Natural defences are not a link (they break the chain).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Susceptible host', false, 1), ('B', 'Reservoir', false, 2), ('C', 'Body''s natural defences', true, 3), ('D', 'Mode of transmission', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Even though the nurse may obtain the patient''s signature on a form, obtaining informed consent is the responsibility of the', null, 'The physician (or the person doing the procedure) must explain the procedure, risks and alternatives and obtain informed consent; the nurse''s signature only witnesses the patient''s signature.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Physician', true, 1), ('B', 'Student nurse', false, 2), ('C', 'Supervising nurse', false, 3), ('D', 'Patient', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient''s family member says to the nurse, “The doctor said he will provide palliative care. What does that mean?” The nurse''s correct reply is:', null, 'Palliative care relieves pain and other symptoms and improves quality of life for patients with serious illness and their families; it is not limited to the last months and does not aim at cure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '“The goal of palliative care is to effect a cure of a serious illness or a disease.”', false, 1), ('B', '“Palliative care is given to those who have less than 3 months to live.”', false, 2), ('C', '“Palliative care means the patient and family take a more active role in caring for the patient.”', false, 3), ('D', '“Palliative care aims to relieve or reduce the symptoms of a disease.”', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse is obligated to follow a physician''s order unless', null, 'A nurse must question and not carry out an order that is wrong, against hospital policy or harmful to the patient; verbal or illegible orders are clarified, not simply refused.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the order is an error, violates hospital policy, or would be detrimental to the patient.', true, 1), ('B', 'the order has not been transcribed.', false, 2), ('C', 'the physician''s order is illegible.', false, 3), ('D', 'the order is a verbal order.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the FIRST priority in preventing infections when providing care for a patient?', null, 'Hand hygiene is the single most important measure to prevent the spread of infection; gloves, gowns and goggles are added according to the risk.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hand washing', true, 1), ('B', 'Using a barrier between a patient and the nurse', false, 2), ('C', 'Wearing gloves', false, 3), ('D', 'Wearing gowns and goggles', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A child is 5 years old and has been recently admitted into the hospital. According to Erikson, which of the following stages is the child in?', null, 'Erikson: initiative vs guilt is the preschool stage (about 3-6 years).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Intimacy vs. isolation', false, 1), ('B', 'Initiative vs. guilt', true, 2), ('C', 'Trust vs. mistrust', false, 3), ('D', 'Autonomy vs. shame', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse assesses a prolonged late deceleration of the fetal heart rate while the patient is receiving oxytocin IV to stimulate labour. The priority nursing intervention would be to', null, 'Prolonged late decelerations show uteroplacental insufficiency; oxytocin increases contractions, so it is stopped first, then the woman is turned to the left side, given oxygen and IV fluids, and the doctor informed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'turn the patient to the left', false, 1), ('B', 'change the fluid to Ringer''s Lactate', false, 2), ('C', 'increase the IV rate', false, 3), ('D', 'turn off the infusion', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse writes an expected outcome statement in measurable terms. An example is', null, 'An outcome must be measurable and observable: a pain score below 4 on a 0-10 scale can be measured; ''less pain'' and ''pain free'' are vague.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Patient will have less pain.', false, 1), ('B', 'Patient will be pain free.', false, 2), ('C', 'Patient will take pain medication every 4 hours around the clock.', false, 3), ('D', 'Patient will report pain acuity less than 4 on a scale of 0-10.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'After assessing the patient, the nurse formulates the following diagnoses. Place them in order of priority, with the most important (classified as high) listed first: 1. Constipation; 2. Anticipated grieving; 3. Ineffective airway clearance; 4. Ineffective tissue perfusion.', null, 'Airway first (3), then circulation/ tissue perfusion (4), then the other physiological need (constipation, 1), and the psychosocial need (anticipated grieving, 2) last: 3, 4, 1, 2.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3, 4, 1, 2', true, 1), ('B', '1, 3, 2, 4', false, 2), ('C', '4, 3, 2, 1', false, 3), ('D', '3, 4, 2, 1', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse is administering blood to a patient who has a low haemoglobin count. The patient asks how long red blood cells last in his body. The correct response is', null, 'Red blood cells live about 120 days before they are removed by the spleen and liver.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The life span of red blood cells is 120 days.', true, 1), ('B', 'The life span of red blood cells is 60 days.', false, 2), ('C', 'The life span of red blood cells is 90 days.', false, 3), ('D', 'The life span of red blood cells is 45 days.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short answers on the nursing process.

a) What is the nursing process? (2 marks)', 'a) The nursing process is a systematic, scientific problem-solving method that nurses use to identify a patient''s health needs and to plan, give and evaluate individualised care. It is patient-centred, goal-directed, cyclic and continuous, based on critical thinking, and it provides a framework for documentation and accountability.', null, '[{"point": "A systematic, scientific, problem-solving method used by nurses to plan and give individualised, holistic patient care", "marks": 1}, {"point": "Features: patient-centred, goal-directed, cyclic/ continuous, uses critical thinking, evaluated and documented", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-s1', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short answers on the nursing process.

b) Explain briefly the steps of the nursing process. (3 marks)', 'b) Steps of the nursing process:
1. Assessment - collecting, organising, validating and recording data about the patient (subjective data from the patient''s history and objective data from observation, examination and investigations).
2. Nursing diagnosis - analysing the data to identify the patient''s actual or potential (risk) health problems, written as nursing diagnoses (e.g. ''Acute pain related to surgical incision'').
3. Planning - setting priorities, writing measurable goals/ expected outcomes and choosing nursing interventions; the written nursing care plan.
4. Implementation - carrying out the planned interventions, involving the patient and family, and documenting the care given.
5. Evaluation - measuring the patient''s response against the expected outcomes and deciding whether to continue, change or end the plan; the process starts again with reassessment.', null, '[{"point": "Assessment (collect and organise subjective and objective data) and diagnosis (identify actual/ risk problems - nursing diagnoses)", "marks": 1}, {"point": "Planning (set priorities, goals/ expected outcomes, choose interventions - care plan) and implementation (carry out the interventions, document)", "marks": 1}, {"point": "Evaluation (compare the patient''s response with the expected outcomes; continue, modify or end the plan)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-s1', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'During the course of nursing interventions, the nurse on duty observed Mr. Karma Dorji praying quietly on his bed after he was informed of his disease condition (advanced colon cancer). The nurse also observed him instructing his son to visit temples and monasteries on his behalf.

a) What is the stage of grief Mr. Karma Dorji is going through? Give reasons. (2.5 marks)', 'a) Mr. Karma Dorji is in the bargaining stage of grief (Kübler-Ross''s five stages: denial, anger, bargaining, depression and acceptance). After learning that he has advanced colon cancer, he is praying and asking his son to visit temples and monasteries on his behalf - he is trying, through prayer and religious merit, to ''make a deal'' with God or a higher power to postpone death, gain more time or be cured.', null, '[{"point": "Bargaining stage (Kübler-Ross)", "marks": 1.5}, {"point": "Reason: he tries to postpone death/ gain more time through prayer and religious offerings (bargaining with God/ a higher power) after hearing of advanced cancer", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-s2', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'During the course of nursing interventions, the nurse on duty observed Mr. Karma Dorji praying quietly on his bed after he was informed of his disease condition (advanced colon cancer). The nurse also observed him instructing his son to visit temples and monasteries on his behalf.

b) What is the appropriate nursing intervention for him? (2.5 marks)', 'b) Nursing interventions:
1. Spend time with him, listen actively and encourage him to talk about his feelings, fears and hopes; do not judge the bargaining or give false reassurance.
2. Respect and support his spiritual and religious beliefs: provide privacy and a quiet time for prayer, help arrange a visit by a lama or religious person, and allow religious objects at the bedside.
3. Give honest, simple information about his condition and treatment when he is ready, together with the doctor.
4. Involve his family in his care and support them in their own grief.
5. Relieve pain and other symptoms so that he is comfortable, and refer him for palliative care and counselling; watch for depression as he moves to the next stage.', null, '[{"point": "Listen actively and allow him to express feelings and fears; accept his behaviour without false reassurance or judgement; stay with him/ be available", "marks": 1}, {"point": "Respect and support his spiritual/ religious practices (privacy for prayer, arrange visits by a lama/ religious person, involve family); give honest information; control symptoms; involve family and refer for palliative/ counselling support", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-s2', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following.

a) Placenta praevia (2.5 marks)', 'a) Placenta praevia is a condition in which the placenta is implanted partly or wholly in the lower uterine segment, so that it lies over or close to the internal os of the cervix, in front of the presenting part. As the lower segment stretches in late pregnancy, the placenta separates and causes painless, recurrent, bright red vaginal bleeding, usually in the third trimester. It is graded by how much of the os is covered: low-lying, marginal, partial and complete (or minor and major placenta praevia).', null, '[{"point": "Placenta implanted wholly or partly in the lower uterine segment, over or near the internal os (in front of the presenting part)", "marks": 1.5}, {"point": "Presents as painless, recurrent, bright red vaginal bleeding in the later part of pregnancy; degrees/ types: low-lying, marginal, partial, complete (major/ minor)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-s3', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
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
  values ('ME', 'short_answer', 'Define the following.

b) Abruptio placentae (2.5 marks)', 'b) Abruptio placentae (placental abruption, accidental haemorrhage) is the premature separation of a normally situated placenta from the uterine wall after about 20 weeks (28 weeks in some texts) of pregnancy and before the birth of the baby. It causes bleeding that may be revealed (visible vaginal bleeding), concealed (blood trapped behind the placenta) or mixed, with abdominal pain, a tender, hard uterus, signs of shock and fetal distress or death. Risk factors include hypertension and pre-eclampsia, abdominal trauma, smoking, cocaine use and a previous abruption.', null, '[{"point": "Premature separation of a normally situated placenta from the uterine wall after 20 (28) weeks of pregnancy and before delivery of the baby", "marks": 1.5}, {"point": "Presents with painful bleeding (revealed, concealed or mixed), tender hard uterus, fetal distress; risk factors: hypertension/ pre-eclampsia, trauma, smoking", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-s3', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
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
  values ('ME', 'short_answer', 'Explain the responsibility of nurses for the following.

a) Prevention of fall injury (1.5 marks)', 'a) Prevention of fall injury: assess every patient''s risk of falling on admission and regularly (e.g. with the Morse Fall Scale), especially the elderly, sedated, confused or weak; keep the bed at the lowest level with brakes on and side rails up where needed; keep the call bell, spectacles and personal items within reach; ensure good lighting, dry and clutter-free floors and non-slip footwear; help patients to walk and to the toilet; review drugs that cause drowsiness or low blood pressure; teach patients and families; report and document any fall.', null, '[{"point": "Assess fall risk on admission and regularly (e.g. Morse scale); safe environment - bed low and brakes on, side rails, call bell and items within reach, lighting, dry floors, non-slip footwear; assist and supervise mobility; review drugs; educate patient/ family", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-s4', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the responsibility of nurses for the following.

b) Foley''s catheterisation (1.5 marks)', 'b) Foley''s catheterisation: confirm the order and the indication; explain the procedure, get consent and provide privacy; use strict aseptic technique and the smallest suitable catheter; inflate the balloon correctly; secure the catheter to the thigh; keep a closed drainage system with the bag below the bladder and off the floor; give daily catheter and perineal care and encourage fluids; monitor urine output, colour and signs of infection; remove the catheter as soon as it is no longer needed; document the procedure and output.', null, '[{"point": "Check order, explain and get consent, privacy; strict aseptic technique, correct size; secure the catheter, closed drainage, bag below bladder level; catheter and perineal care, fluid intake, monitor output and signs of infection; remove as early as possible; document", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-s4', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the responsibility of nurses for the following.

c) Medication (2 marks)', 'c) Medication: follow the ''rights'' of medication administration - right patient, right drug, right dose, right route, right time, right documentation (also right reason and response); check allergies; know the action, dose range, side effects and interactions of the drug; prepare and give drugs safely and never give a drug prepared by someone else; observe and report adverse reactions; teach the patient about the drug; question any order that is unclear or wrong; store drugs (especially controlled drugs) safely; record the drug at once and report any medication error.', null, '[{"point": "Follow the rights of medication administration (right patient, drug, dose, route, time, documentation) and check allergies", "marks": 1}, {"point": "Know the drug''s action, side effects and contraindications; monitor and report reactions; educate the patient; question unclear/ wrong orders; store drugs safely; document; report errors", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-s4', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Patient profile: 22-year-old Ms. Pema Lhaden was admitted to the Orthopaedic Ward after a hit-and-run motor accident. She is the only daughter of Mr. Langa, who owns a hardware shop. Ms. Lhaden had just graduated from India and was preparing for the RCSC examination before the incident.
Scenario: Ms. Pema Lhaden was admitted to the Orthopaedic Ward from the Operation Theatre after surgery for a fractured right femur. While hospitalised, the patient developed several pressure ulcers, one severe enough to cause her left leg to be amputated. Mr. Langa approached the Bhutan Medical and Health Council (BMHC) with a written complaint of breach of duty on the part of the Orthopaedic nurses. Examining the records, the investigation team determined that the patient was turned 14 times and should have been turned 120 times. The nurses were charged with medical negligence. Most cases will be judged on the basis of “if it was not documented, it was not done”.

1. What is medical negligence? (5 marks)', 'Medical (professional) negligence is the failure of a doctor, nurse or other health professional to provide the standard of care that a reasonably competent and careful professional with the same training would provide in the same situation, causing harm to the patient. It may be an act (doing something wrongly) or an omission (failing to do what should be done).
To prove negligence, four elements must be shown:
1. Duty - the nurse owed a duty of care to the patient (a nurse-patient relationship existed).
2. Breach of duty - the nurse failed to meet the standard of care (e.g. did not turn the patient as required).
3. Harm - the patient suffered injury or damage (pressure ulcers and amputation).
4. Causation - the harm was a direct result of the breach.
In this case the duty to reposition Ms. Pema two-hourly (about 120 turns) was breached (only 14 recorded), and the resulting pressure ulcers led to amputation, so all four elements appear to be present.', null, '[{"point": "Failure of a health professional to give the standard of care that a reasonably skilled and careful professional would give in the same situation (an act or omission)", "marks": 2}, {"point": "Elements: duty of care owed; breach of that duty; harm/ injury to the patient; the breach caused the harm (causation)", "marks": 2}, {"point": "Examples: failure to turn/ monitor, medication errors, failure to report changes - applied to this case", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-case1', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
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
Patient profile: 22-year-old Ms. Pema Lhaden was admitted to the Orthopaedic Ward after a hit-and-run motor accident. She is the only daughter of Mr. Langa, who owns a hardware shop. Ms. Lhaden had just graduated from India and was preparing for the RCSC examination before the incident.
Scenario: Ms. Pema Lhaden was admitted to the Orthopaedic Ward from the Operation Theatre after surgery for a fractured right femur. While hospitalised, the patient developed several pressure ulcers, one severe enough to cause her left leg to be amputated. Mr. Langa approached the Bhutan Medical and Health Council (BMHC) with a written complaint of breach of duty on the part of the Orthopaedic nurses. Examining the records, the investigation team determined that the patient was turned 14 times and should have been turned 120 times. The nurses were charged with medical negligence. Most cases will be judged on the basis of “if it was not documented, it was not done”.

2. Explain patient safety. (5 marks)', 'Patient safety is the prevention of errors and avoidable harm to patients while they receive health care; WHO describes it as reducing the risk of unnecessary harm associated with health care to an acceptable minimum. It is a basic right of every patient and a core duty of every nurse.
Important areas of patient safety:
1. Correct patient identification and clear communication, including handover between shifts.
2. Safe medication practice (rights of drug administration).
3. Infection prevention - hand hygiene, asepsis.
4. Prevention of falls and pressure ulcers through risk assessment and care plans.
5. Safe surgery (WHO Surgical Safety Checklist) and safe blood transfusion.
6. A safety culture - reporting incidents and near misses without blame, learning from them, teamwork, standard protocols and involving patients and families in their care.
In Ms. Pema''s case, failure of pressure-ulcer prevention was a serious patient-safety event.', null, '[{"point": "Definition: prevention of errors and avoidable harm to patients during health care (WHO: reducing the risk of unnecessary harm to an acceptable minimum)", "marks": 2}, {"point": "Key areas: hand hygiene/ infection prevention, safe medication, prevention of falls and pressure ulcers, correct patient identification, safe surgery, communication/ handover", "marks": 2}, {"point": "Safety culture: reporting and learning from incidents, teamwork, standard protocols, involving patients", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-case1', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Patient profile: 22-year-old Ms. Pema Lhaden was admitted to the Orthopaedic Ward after a hit-and-run motor accident. She is the only daughter of Mr. Langa, who owns a hardware shop. Ms. Lhaden had just graduated from India and was preparing for the RCSC examination before the incident.
Scenario: Ms. Pema Lhaden was admitted to the Orthopaedic Ward from the Operation Theatre after surgery for a fractured right femur. While hospitalised, the patient developed several pressure ulcers, one severe enough to cause her left leg to be amputated. Mr. Langa approached the Bhutan Medical and Health Council (BMHC) with a written complaint of breach of duty on the part of the Orthopaedic nurses. Examining the records, the investigation team determined that the patient was turned 14 times and should have been turned 120 times. The nurses were charged with medical negligence. Most cases will be judged on the basis of “if it was not documented, it was not done”.

3. Should the hospital administration take action against the Orthopaedic nurses for medical negligence? Justify your answer. (10 marks)', 'Yes - action is justified, but it must be fair and must also fix the system.
Why action is justified:
1. The nurses had a clear duty of care to an immobile post-operative patient, whose risk of pressure ulcers is high.
2. The records show only 14 turns instead of about 120 - a serious breach of the standard of care, and under the principle ''if it was not documented, it was not done'', the nurses cannot show that the care was given.
3. Serious, permanent harm resulted (pressure ulcers and amputation of the left leg), directly linked to the breach.
4. Accountability protects patients, maintains public trust in nursing and upholds professional standards.
How it should be done:
5. A fair, transparent investigation (due process): hear the nurses, examine records, staffing levels, workload, availability of pressure-relieving equipment, supervision and orders, to decide individual and supervisory responsibility.
6. Professional misconduct is dealt with by the BMHC, the regulatory body for health professionals, while the hospital takes administrative action according to its rules; action should be proportionate - counselling, retraining, written warning, suspension or referral for licensing action.
7. System improvements must follow, because negligence often has system causes: adequate staffing, pressure-ulcer risk assessment (e.g. Braden scale) and turning charts, pressure-relieving mattresses, clear protocols, documentation audits and in-service training.
8. The patient and family should receive an honest explanation, an apology, support and rehabilitation.', null, '[{"point": "Yes, accountability is needed: the nurses owed a duty of care; turning 14 of 120 times is a clear breach; harm (pressure ulcers, amputation) followed - negligence appears proven", "marks": 3}, {"point": "But follow due process: fair investigation, hear the nurses, check the records, staffing, workload, equipment (pressure-relieving mattresses), supervision and systems; refer professional misconduct to the BMHC", "marks": 3}, {"point": "Action in proportion: counselling, retraining, warning, suspension or referral for licensing action depending on findings; individual and supervisory responsibility", "marks": 2}, {"point": "System action as well: staffing, protocols, risk assessment tools, documentation, audit, training - to prevent recurrence; support/ compensation for the patient", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-case1', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Patient profile: 22-year-old Ms. Pema Lhaden was admitted to the Orthopaedic Ward after a hit-and-run motor accident. She is the only daughter of Mr. Langa, who owns a hardware shop. Ms. Lhaden had just graduated from India and was preparing for the RCSC examination before the incident.
Scenario: Ms. Pema Lhaden was admitted to the Orthopaedic Ward from the Operation Theatre after surgery for a fractured right femur. While hospitalised, the patient developed several pressure ulcers, one severe enough to cause her left leg to be amputated. Mr. Langa approached the Bhutan Medical and Health Council (BMHC) with a written complaint of breach of duty on the part of the Orthopaedic nurses. Examining the records, the investigation team determined that the patient was turned 14 times and should have been turned 120 times. The nurses were charged with medical negligence. Most cases will be judged on the basis of “if it was not documented, it was not done”.

4. Why is documentation so important? (5 marks)', '1. Legal evidence - the patient record is a legal document; it proves what care was given and when. In court or an inquiry, care that is not recorded is taken as not given (''if it was not documented, it was not done''). Good records protect both the patient and the nurse.
2. Communication - it passes information between nurses, doctors and other staff across shifts, ensuring continuity and coordination of care.
3. Planning and evaluation of care - it shows the patient''s progress and response, helping to change the care plan.
4. Accountability and professional standards - it shows that the nurse met the standard of care.
5. Quality assurance and audit - records are reviewed to improve the quality and safety of care.
6. Research, education, statistics and planning of health services, and for insurance or billing where relevant.
Records must be accurate, complete, timely, legible, objective, dated, timed and signed.', null, '[{"point": "Legal record: evidence of care given; protects patient and nurse; ''not documented = not done''", "marks": 2}, {"point": "Communication and continuity of care among the team; basis for planning and evaluation", "marks": 2}, {"point": "Quality assurance/ audit, accountability, research, education, statistics/ billing", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-case1', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Patient profile: 22-year-old Ms. Pema Lhaden was admitted to the Orthopaedic Ward after a hit-and-run motor accident. She is the only daughter of Mr. Langa, who owns a hardware shop. Ms. Lhaden had just graduated from India and was preparing for the RCSC examination before the incident.
Scenario: Ms. Pema Lhaden was admitted to the Orthopaedic Ward from the Operation Theatre after surgery for a fractured right femur. While hospitalised, the patient developed several pressure ulcers, one severe enough to cause her left leg to be amputated. Mr. Langa approached the Bhutan Medical and Health Council (BMHC) with a written complaint of breach of duty on the part of the Orthopaedic nurses. Examining the records, the investigation team determined that the patient was turned 14 times and should have been turned 120 times. The nurses were charged with medical negligence. Most cases will be judged on the basis of “if it was not documented, it was not done”.

5. If you were to attend to Ms. Pema Lhaden as a nurse, what actions would you take to change this case scenario? (10 marks)', '1. Risk assessment - on admission and at least daily, assess her pressure-ulcer risk with the Braden or Norton scale (she is immobile after femur surgery and in pain, so her risk is high), and plan care.
2. Skin inspection - inspect the skin at least every shift, especially over the sacrum, heels, hips, elbows and back of the head; record and report any redness that does not fade.
3. Repositioning - change her position at least every 2 hours (more often if needed), following the orthopaedic instructions for the fracture, using a turning schedule; use the 30-degree tilt, lift rather than drag to avoid shear and friction.
4. Pressure-relieving devices - an alternating-pressure or foam mattress, pillows between the knees, heel offloading; avoid long periods sitting.
5. Skin care - keep the skin clean, dry and moisturised, manage sweating and incontinence promptly, keep sheets dry and wrinkle-free; do not massage reddened bony areas.
6. Nutrition and fluids - adequate protein, calories, vitamins and fluids; involve the dietitian.
7. Early mobilisation - with the physiotherapist, as allowed after surgery; pain control so she can move.
8. Documentation - record every turn, skin assessment and intervention on the chart at the time it is done.
9. Communication and teamwork - clear handover, report early skin changes to the doctor, ask for extra staff or equipment when needed, and involve and teach her family to help with care and to report problems.
With these actions the ulcers could have been prevented or detected early and treated, avoiding amputation and the negligence complaint.', null, '[{"point": "Assess pressure-ulcer risk on admission and regularly (Braden/ Norton scale), skin inspection every shift, especially bony prominences", "marks": 2}, {"point": "Reposition at least every 2 hours (turning chart), within limits of the fracture/ orthopaedic orders; pressure-relieving mattress, pillows, heel protection; avoid shearing/ friction", "marks": 3}, {"point": "Skin care: keep skin clean and dry, manage moisture/ incontinence, no massage of reddened areas; nutrition and hydration (protein, calories, fluids); early mobilisation and physiotherapy", "marks": 2.5}, {"point": "Document every turn and finding; report early changes; involve and teach the family; handover and teamwork; escalate staffing/ equipment problems", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-case1', 5, null, null, (select id from public.specialisations where code = 'nursing'), null)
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
Patient profile: 22-year-old Ms. Pema Lhaden was admitted to the Orthopaedic Ward after a hit-and-run motor accident. She is the only daughter of Mr. Langa, who owns a hardware shop. Ms. Lhaden had just graduated from India and was preparing for the RCSC examination before the incident.
Scenario: Ms. Pema Lhaden was admitted to the Orthopaedic Ward from the Operation Theatre after surgery for a fractured right femur. While hospitalised, the patient developed several pressure ulcers, one severe enough to cause her left leg to be amputated. Mr. Langa approached the Bhutan Medical and Health Council (BMHC) with a written complaint of breach of duty on the part of the Orthopaedic nurses. Examining the records, the investigation team determined that the patient was turned 14 times and should have been turned 120 times. The nurses were charged with medical negligence. Most cases will be judged on the basis of “if it was not documented, it was not done”.

6. What are the factors that contribute to the development of pressure ulcers? (5 marks)', 'Extrinsic (external) factors:
1. Pressure - prolonged pressure over bony prominences (the main cause), compressing blood vessels.
2. Shearing force - when the skin stays still and deeper tissues slide (e.g. sliding down in bed).
3. Friction - rubbing of skin against sheets when dragged.
4. Moisture - sweat, urine and faeces soften the skin and make it break down easily.
Intrinsic (patient) factors:
5. Immobility and inactivity (fractures, paralysis, sedation, coma, pain).
6. Reduced sensation (spinal injury, neuropathy) so the patient does not feel discomfort.
7. Poor nutrition and dehydration, low protein (albumin), anaemia.
8. Poor circulation and low blood pressure, diabetes, smoking, oedema.
9. Old age (thin, fragile skin), obesity or emaciation, fever and infection.
10. Decreased consciousness or confusion; incontinence.', null, '[{"point": "Main (extrinsic) factors: prolonged pressure, shearing forces, friction, moisture (sweat, incontinence)", "marks": 2.5}, {"point": "Intrinsic factors: immobility/ reduced sensation, poor nutrition and dehydration, old age, poor circulation/ anaemia, diabetes, low BP, fever, decreased consciousness/ sedation, oedema", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-case1', 6, null, null, (select id from public.specialisations where code = 'nursing'), null)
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
  values ('ME', 'passage', 'Case 1
Patient profile: 22-year-old Ms. Pema Lhaden was admitted to the Orthopaedic Ward after a hit-and-run motor accident. She is the only daughter of Mr. Langa, who owns a hardware shop. Ms. Lhaden had just graduated from India and was preparing for the RCSC examination before the incident.
Scenario: Ms. Pema Lhaden was admitted to the Orthopaedic Ward from the Operation Theatre after surgery for a fractured right femur. While hospitalised, the patient developed several pressure ulcers, one severe enough to cause her left leg to be amputated. Mr. Langa approached the Bhutan Medical and Health Council (BMHC) with a written complaint of breach of duty on the part of the Orthopaedic nurses. Examining the records, the investigation team determined that the patient was turned 14 times and should have been turned 120 times. The nurses were charged with medical negligence. Most cases will be judged on the basis of “if it was not documented, it was not done”.

7. State the at-risk individuals needing pressure ulcer preventive measures. (5 marks)', 'Individuals at risk who need preventive measures include:
1. Bedridden or chair-bound patients - after fractures and orthopaedic surgery (like Ms. Pema), long operations and other surgery.
2. Patients in intensive care, unconscious, sedated or under anaesthesia for long periods.
3. People with paralysis or loss of sensation - spinal cord injury, stroke, multiple sclerosis, diabetic neuropathy.
4. Elderly and frail people, especially those in long-term care.
5. Malnourished or dehydrated patients, and those with low albumin or anaemia.
6. Patients with urinary or faecal incontinence or heavy sweating.
7. Patients with poor circulation - diabetes, peripheral vascular disease, heart failure, shock.
8. Very thin (cachectic) or obese patients, and terminally ill patients.
9. Critically ill neonates and children, and patients with casts, splints or other devices pressing on the skin.', null, '[{"point": "Immobile/ bedridden or chair-bound people: fractures, orthopaedic and post-operative patients, ICU and unconscious patients, paralysis/ spinal cord injury, stroke", "marks": 2.5}, {"point": "Elderly/ frail, malnourished or dehydrated, incontinent, diabetic or with poor circulation, sedated, obese or very thin, terminally ill; neonates/ critically ill children", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-case1', 7, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Patient profile: 22-year-old Ms. Pema Lhaden was admitted to the Orthopaedic Ward after a hit-and-run motor accident. She is the only daughter of Mr. Langa, who owns a hardware shop. Ms. Lhaden had just graduated from India and was preparing for the RCSC examination before the incident.
Scenario: Ms. Pema Lhaden was admitted to the Orthopaedic Ward from the Operation Theatre after surgery for a fractured right femur. While hospitalised, the patient developed several pressure ulcers, one severe enough to cause her left leg to be amputated. Mr. Langa approached the Bhutan Medical and Health Council (BMHC) with a written complaint of breach of duty on the part of the Orthopaedic nurses. Examining the records, the investigation team determined that the patient was turned 14 times and should have been turned 120 times. The nurses were charged with medical negligence. Most cases will be judged on the basis of “if it was not documented, it was not done”.

8. Explain the formation of a pressure ulcer. (5 marks)', 'A pressure ulcer forms when soft tissue is compressed between a bony prominence and an external surface for a long time:
1. Pressure on the skin over the bone (sacrum, heels, hips) is greater than the pressure in the capillaries (about 32 mmHg), so the small blood vessels collapse.
2. Blood flow to the tissue falls (ischaemia); the cells receive less oxygen and nutrients and waste products build up.
3. If the pressure is relieved early, the area becomes red and then recovers (reactive hyperaemia). If it continues, the cells die (necrosis), deeper tissues (muscle, fat) being damaged first because they are more sensitive.
4. Shearing forces stretch and tear the blood vessels, friction removes the top layer of skin, and moisture softens the skin, all speeding the damage.
5. The damage shows as stages: stage 1 - non-blanchable redness of intact skin; stage 2 - partial-thickness skin loss (blister, shallow ulcer); stage 3 - full-thickness skin loss into fat; stage 4 - full-thickness loss with exposed muscle, tendon or bone; plus unstageable ulcers and deep tissue injury.
6. Infection of the necrotic tissue can spread to bone (osteomyelitis) and blood (sepsis), which in severe cases - as with Ms. Pema - can lead to amputation.', null, '[{"point": "Sustained pressure over a bony prominence exceeds capillary pressure (about 32 mmHg) and compresses blood vessels → reduced blood flow (ischaemia) and hypoxia of tissues", "marks": 2}, {"point": "Accumulation of waste products, cell death (necrosis); shear and friction add damage; moisture weakens skin", "marks": 1.5}, {"point": "Progression through stages: non-blanchable redness (stage 1) → partial-thickness skin loss (2) → full-thickness skin loss (3) → exposed muscle/ bone (4); deep tissue injury", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-case1', 8, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 50-year-old man is admitted to the Medical Ward for treatment of hypertension. He is obese and weighs around 80 kg. On admission, he appeared anxious and asked the nurse, “Why am I here?” His vital signs are BP 130/110 mmHg, pulse 90/min and respiration 20/min. The physician has asked for blood tests for CBC, LFT and RFT with serum electrolytes, and fasting and postprandial blood sugar. The medications advised are Tab. Nifedipine 20 mg sublingual stat and Tab. Esidrex 25 mg OD.

1. State the definition of hypertension. (3 marks)', 'Hypertension is a persistent elevation of the blood pressure in the systemic arteries, defined (WHO, JNC 7, ESH) as a systolic blood pressure of 140 mmHg or more and/ or a diastolic blood pressure of 90 mmHg or more, confirmed by repeated measurements on two or more separate occasions. (The 2017 ACC/AHA guideline uses a lower threshold of 130/80 mmHg.) This patient''s BP of 130/110 mmHg is hypertensive because of the high diastolic pressure.', null, '[{"point": "Persistently raised blood pressure in the arteries: systolic ≥ 140 mmHg and/ or diastolic ≥ 90 mmHg (WHO/ JNC 7), measured on two or more occasions", "marks": 2}, {"point": "Note: ACC/AHA 2017 uses ≥ 130/80 mmHg; this patient''s diastolic 110 mmHg is clearly hypertensive", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-case2', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 50-year-old man is admitted to the Medical Ward for treatment of hypertension. He is obese and weighs around 80 kg. On admission, he appeared anxious and asked the nurse, “Why am I here?” His vital signs are BP 130/110 mmHg, pulse 90/min and respiration 20/min. The physician has asked for blood tests for CBC, LFT and RFT with serum electrolytes, and fasting and postprandial blood sugar. The medications advised are Tab. Nifedipine 20 mg sublingual stat and Tab. Esidrex 25 mg OD.

2. Write down the different classifications of hypertension. (6 marks)', '1. By cause:
- Primary (essential) hypertension - about 90-95% of cases; no single identifiable cause; linked to genetics, age, obesity, salt and lifestyle.
- Secondary hypertension - due to an identifiable cause: kidney disease, renal artery stenosis, endocrine disorders (Cushing''s, phaeochromocytoma, hyperaldosteronism, thyroid disease), drugs (oral contraceptives, steroids, NSAIDs), pregnancy (pre-eclampsia), coarctation of the aorta, sleep apnoea.
2. By level of blood pressure (JNC 7, adults):
- Normal: < 120 and < 80 mmHg
- Prehypertension: 120-139 or 80-89 mmHg
- Stage 1: 140-159 or 90-99 mmHg
- Stage 2: ≥ 160 or ≥ 100 mmHg
(ESH/ WHO: grade 1 140-159/90-99, grade 2 160-179/100-109, grade 3 ≥ 180/≥ 110; ACC/AHA 2017: elevated 120-129/< 80, stage 1 130-139/80-89, stage 2 ≥ 140/≥ 90.) This patient (diastolic 110) is stage 2 (grade 3 by diastolic pressure).
3. Other types: isolated systolic hypertension (common in the elderly), hypertensive crisis - urgency (very high BP without organ damage) and emergency/ malignant hypertension (with acute organ damage), white-coat hypertension and resistant hypertension.', null, '[{"point": "By cause: primary (essential, about 90-95%, no single cause) and secondary (due to kidney disease, endocrine causes, drugs, pregnancy, coarctation)", "marks": 2}, {"point": "By level (JNC 7): normal < 120/< 80; prehypertension 120-139/ 80-89; stage 1 140-159/ 90-99; stage 2 ≥ 160/ ≥ 100 mmHg (or ESH/ WHO grades 1-3, or ACC/AHA 2017 stages)", "marks": 3}, {"point": "Other: isolated systolic hypertension; hypertensive urgency/ emergency (malignant hypertension); white-coat/ resistant hypertension", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-case2', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 50-year-old man is admitted to the Medical Ward for treatment of hypertension. He is obese and weighs around 80 kg. On admission, he appeared anxious and asked the nurse, “Why am I here?” His vital signs are BP 130/110 mmHg, pulse 90/min and respiration 20/min. The physician has asked for blood tests for CBC, LFT and RFT with serum electrolytes, and fasting and postprandial blood sugar. The medications advised are Tab. Nifedipine 20 mg sublingual stat and Tab. Esidrex 25 mg OD.

3. Explain the rationale of these investigations: (i) LFT, (ii) RFT, (iii) CBC. (6 marks)', '(i) Liver function tests (LFT): give a baseline before starting long-term drugs that are metabolised by the liver; detect liver disease, fatty liver (common in obesity) or alcohol-related damage, since alcohol is a risk factor for hypertension; and help in choosing and monitoring drugs.
(ii) Renal function tests (RFT) with serum electrolytes: hypertension damages the kidneys, and kidney disease is a common cause of secondary hypertension, so urea and creatinine show kidney function and target-organ damage. Sodium and potassium give a baseline before diuretics such as Esidrex (hydrochlorothiazide), which can cause low potassium and sodium; a low potassium may also suggest hyperaldosteronism.
(iii) Complete blood count (CBC): a general baseline; detects anaemia, infection, or polycythaemia (a high haematocrit increases blood viscosity and blood pressure) and helps assess overall health before treatment.', null, '[{"point": "(i) LFT: baseline liver function before starting drugs metabolised by the liver; detect liver disease, fatty liver/ alcohol use linked with obesity and hypertension", "marks": 2}, {"point": "(ii) RFT with electrolytes: kidney damage from hypertension or kidney disease as a cause (secondary hypertension); baseline creatinine, urea, potassium/ sodium before diuretics (thiazides cause low K, Na)", "marks": 2}, {"point": "(iii) CBC: baseline; anaemia, infection, polycythaemia (raised haematocrit can raise BP); general health assessment", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-case2', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 50-year-old man is admitted to the Medical Ward for treatment of hypertension. He is obese and weighs around 80 kg. On admission, he appeared anxious and asked the nurse, “Why am I here?” His vital signs are BP 130/110 mmHg, pulse 90/min and respiration 20/min. The physician has asked for blood tests for CBC, LFT and RFT with serum electrolytes, and fasting and postprandial blood sugar. The medications advised are Tab. Nifedipine 20 mg sublingual stat and Tab. Esidrex 25 mg OD.

4. Discuss the risk factors for hypertension. (12 marks)', 'Non-modifiable risk factors
1. Age - blood pressure rises with age as arteries stiffen; the risk increases after about 40-50 years (this patient is 50).
2. Family history and genetics - hypertension runs in families.
3. Sex - more common in men before middle age; in women risk rises after menopause.
4. Ethnicity - some populations have higher rates.
Modifiable (lifestyle) risk factors
5. Overweight and obesity - like this patient; extra weight raises cardiac output and peripheral resistance.
6. High salt intake - e.g. salty foods, salted butter tea (suja), pickles, processed and dried foods; salt causes water retention.
7. Unhealthy diet - high in saturated fat and low in fruit, vegetables and potassium.
8. Physical inactivity - sedentary lifestyle and desk jobs.
9. Alcohol - heavy drinking (including local ara) raises blood pressure.
10. Tobacco - smoking and chewing tobacco (and doma/ betel nut use) damage blood vessels.
11. Stress - chronic psychological stress and poor sleep.
Medical conditions and other causes
12. Diabetes mellitus and high blood cholesterol (atherosclerosis).
13. Chronic kidney disease, endocrine disorders and sleep apnoea.
14. Drugs - oral contraceptives, corticosteroids, NSAIDs, decongestants.
15. Pregnancy (pregnancy-induced hypertension).
Controlling the modifiable factors (weight loss, low-salt diet, exercise, stopping tobacco and alcohol, stress management) is the basis of prevention and treatment.', null, '[{"point": "Non-modifiable: age (risk rises after 40-50), family history/ genetics, sex (men more before menopause), ethnicity", "marks": 3}, {"point": "Modifiable lifestyle: obesity/ overweight (this patient), high salt intake (e.g. salt and butter tea, dried/ processed foods), low fruit and vegetable intake, high fat diet", "marks": 3}, {"point": "Physical inactivity, alcohol use, tobacco use/ smoking and chewing (doma), stress", "marks": 3}, {"point": "Medical: diabetes, high cholesterol, kidney disease, sleep apnoea, drugs (contraceptive pills, steroids, NSAIDs), pregnancy", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-case2', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 50-year-old man is admitted to the Medical Ward for treatment of hypertension. He is obese and weighs around 80 kg. On admission, he appeared anxious and asked the nurse, “Why am I here?” His vital signs are BP 130/110 mmHg, pulse 90/min and respiration 20/min. The physician has asked for blood tests for CBC, LFT and RFT with serum electrolytes, and fasting and postprandial blood sugar. The medications advised are Tab. Nifedipine 20 mg sublingual stat and Tab. Esidrex 25 mg OD.

5. State the clinical manifestations of uncontrolled hypertension. (2 marks)', 'Uncontrolled hypertension is often silent (''the silent killer''), but it may cause: headache (often occipital and in the morning), dizziness, blurred vision, nosebleeds, palpitations, fatigue, anxiety and flushing. With target-organ damage: chest pain and breathlessness (left ventricular hypertrophy, heart failure, myocardial infarction), confusion, weakness or speech problems (stroke, hypertensive encephalopathy), reduced urine output and oedema (kidney damage), and visual loss (hypertensive retinopathy).', null, '[{"point": "Often no symptoms (''silent killer''); headache (morning, occipital), dizziness, blurred vision, nosebleed, palpitations, fatigue", "marks": 1}, {"point": "Target-organ signs: chest pain, breathlessness (heart failure), confusion/ weakness (stroke), reduced urine/ oedema (kidney damage), retinopathy", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-case2', 5, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 50-year-old man is admitted to the Medical Ward for treatment of hypertension. He is obese and weighs around 80 kg. On admission, he appeared anxious and asked the nurse, “Why am I here?” His vital signs are BP 130/110 mmHg, pulse 90/min and respiration 20/min. The physician has asked for blood tests for CBC, LFT and RFT with serum electrolytes, and fasting and postprandial blood sugar. The medications advised are Tab. Nifedipine 20 mg sublingual stat and Tab. Esidrex 25 mg OD.

6. What will be the three priority nursing diagnoses for this patient? (6 marks)', '1. Risk for decreased cardiac output (or ineffective cerebral/ renal tissue perfusion) related to increased peripheral vascular resistance and raised blood pressure.
2. Anxiety related to sudden hospital admission, unfamiliar environment and uncertainty about his condition, as shown by his anxious look and the question ''Why am I here?''
3. Deficient knowledge about hypertension, its treatment and lifestyle changes, related to lack of information - as shown by his question.
(Other acceptable diagnoses: Imbalanced nutrition: more than body requirements related to excess intake and inactivity, as shown by obesity; Risk for injury (falls) related to dizziness or a sudden fall in BP after nifedipine.)', null, '[{"point": "Risk for decreased cardiac output/ ineffective tissue perfusion related to increased vascular resistance (high BP)", "marks": 2}, {"point": "Anxiety related to hospital admission and lack of knowledge of the illness (''Why am I here?'')", "marks": 2}, {"point": "Deficient knowledge about hypertension and its management; or Imbalanced nutrition: more than body requirements related to excess intake/ inactivity (obesity); or Risk for injury (dizziness, sudden fall in BP)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-case2', 6, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 50-year-old man is admitted to the Medical Ward for treatment of hypertension. He is obese and weighs around 80 kg. On admission, he appeared anxious and asked the nurse, “Why am I here?” His vital signs are BP 130/110 mmHg, pulse 90/min and respiration 20/min. The physician has asked for blood tests for CBC, LFT and RFT with serum electrolytes, and fasting and postprandial blood sugar. The medications advised are Tab. Nifedipine 20 mg sublingual stat and Tab. Esidrex 25 mg OD.

7. Develop a nursing care plan for one of these nursing diagnoses. (8 marks)', 'Example - Nursing diagnosis: Anxiety related to hospital admission and lack of knowledge of his condition, as evidenced by an anxious appearance and the question ''Why am I here?''
Assessment: subjective - ''Why am I here?''; objective - anxious look, pulse 90/min, BP 130/110 mmHg.
Goal: within 24 hours the patient will say he feels less anxious, explain in his own words why he was admitted and appear calm, with pulse and BP falling towards normal.
Interventions and rationale:
1. Build rapport; greet him, introduce yourself and orient him to the ward - a trusting relationship reduces fear.
2. Explain simply why he has been admitted (high blood pressure that needs control and tests), the purpose of each investigation and medicine - knowledge reduces anxiety and improves cooperation.
3. Encourage him to express his worries and answer questions honestly - ventilation of feelings reduces stress.
4. Provide a calm, quiet environment, limit unnecessary disturbance and allow family support - reduces sympathetic stimulation and BP.
5. Teach relaxation: slow deep breathing, rest - lowers anxiety and BP.
6. Give medicines as ordered and monitor BP, pulse and response - shows progress, detects a sudden fall in BP.
7. Begin teaching about lifestyle (salt, weight, exercise, tobacco, alcohol) when he is ready.
Evaluation: the patient states he understands why he is in hospital, appears relaxed, sleeps well, and his pulse and BP are lower; goal met (or the plan is revised).', null, '[{"point": "Assessment data (subjective/ objective) and the nursing diagnosis stated correctly", "marks": 1.5}, {"point": "Goal/ expected outcomes, measurable and time-bound (e.g. BP reduced towards target, patient explains his condition, reports reduced anxiety)", "marks": 2}, {"point": "Nursing interventions with rationale (at least 4-5 appropriate actions)", "marks": 3}, {"point": "Evaluation criteria linked to the outcomes", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-case2', 7, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 50-year-old man is admitted to the Medical Ward for treatment of hypertension. He is obese and weighs around 80 kg. On admission, he appeared anxious and asked the nurse, “Why am I here?” His vital signs are BP 130/110 mmHg, pulse 90/min and respiration 20/min. The physician has asked for blood tests for CBC, LFT and RFT with serum electrolytes, and fasting and postprandial blood sugar. The medications advised are Tab. Nifedipine 20 mg sublingual stat and Tab. Esidrex 25 mg OD.

8. State the actions and the nursing considerations for the following: (i) Tab. Esidrex, (ii) Tab. Nifedipine. (6 marks)', '(i) Tab. Esidrex (hydrochlorothiazide) 25 mg OD
Action: a thiazide diuretic; it inhibits the reabsorption of sodium and chloride in the distal convoluted tubule, so more sodium and water are excreted; blood volume falls at first, and in the long term peripheral resistance falls, lowering blood pressure.
Nursing considerations: give in the morning to avoid night-time urination; record BP, intake and output and daily weight; monitor serum potassium, sodium and magnesium (risk of hypokalaemia - watch for muscle weakness, cramps, irregular pulse), blood sugar and uric acid (may rise - care in diabetes and gout); encourage potassium-rich foods (banana, oranges, potatoes) unless restricted; warn about dizziness on standing (rise slowly); watch for allergic reactions (sulphonamide-type drug).
(ii) Tab. Nifedipine 20 mg
Action: a calcium channel blocker (dihydropyridine); it blocks the entry of calcium into the smooth muscle of the arteries, causing vasodilatation and reduced peripheral resistance, so blood pressure falls.
Nursing considerations: check BP and pulse before and after giving it (it can cause reflex tachycardia and a sharp fall in BP); watch for headache, flushing, dizziness, palpitations and ankle oedema; ask the patient to rise slowly and keep him in bed after the dose; avoid grapefruit juice; long-acting tablets must be swallowed whole. Sublingual or immediate-release nifedipine for a quick fall in BP is no longer recommended, because a sudden, uncontrolled drop can cause stroke, myocardial infarction or death; with no signs of organ damage, BP should be lowered gradually - the nurse should clarify such an order with the physician.', null, '[{"point": "(i) Esidrex (hydrochlorothiazide) - thiazide diuretic: blocks sodium (and chloride) reabsorption in the distal tubule → more sodium and water excreted, lower blood volume and BP", "marks": 1.5}, {"point": "(i) Considerations: give in the morning; monitor BP, intake/ output, weight; check electrolytes (low K, Na, Mg), blood sugar and uric acid (can rise); encourage potassium-rich foods; watch for dizziness/ postural hypotension", "marks": 1.5}, {"point": "(ii) Nifedipine - calcium channel blocker: blocks calcium entry into vascular smooth muscle → vasodilatation, lower peripheral resistance and BP", "marks": 1.5}, {"point": "(ii) Considerations: monitor BP and pulse (reflex tachycardia), headache, flushing, ankle oedema, dizziness; rise slowly; avoid grapefruit; sublingual/ immediate-release nifedipine is no longer recommended (sudden fall in BP - stroke/ MI risk) - clarify the order with the doctor", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-case2', 8, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
A 50-year-old man is admitted to the Medical Ward for treatment of hypertension. He is obese and weighs around 80 kg. On admission, he appeared anxious and asked the nurse, “Why am I here?” His vital signs are BP 130/110 mmHg, pulse 90/min and respiration 20/min. The physician has asked for blood tests for CBC, LFT and RFT with serum electrolytes, and fasting and postprandial blood sugar. The medications advised are Tab. Nifedipine 20 mg sublingual stat and Tab. Esidrex 25 mg OD.

9. Why do you think the physician has advised fasting and postprandial blood sugar? (1 marks)', 'To screen for diabetes mellitus: diabetes is common in obese, hypertensive patients of this age, the two together greatly increase the risk of heart, kidney and eye damage, and the result affects the choice of drugs (thiazides such as Esidrex can raise blood sugar), so a baseline fasting and postprandial sugar is needed.', null, '[{"point": "To screen for diabetes mellitus (common with obesity and hypertension; raises cardiovascular risk and affects drug choice; thiazides can raise blood sugar) - baseline", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Nursing", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2016-case2', 9, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main purpose of health education given by the nurse to a patient is to', null, 'Patient education promotes health, prevents illness, helps recovery and coping, and makes the patient an active partner in care (better compliance with treatment).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'shorten the time the nurse spends with the patient', false, 1), ('B', 'replace the treatment prescribed by the doctor', false, 2), ('C', 'help the patient gain knowledge and skills to take part in his own care and maintain or improve his health', true, 3), ('D', 'make the patient depend on the nurse for all decisions', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'To prevent damage to the tracheal wall, the cuff pressure of an endotracheal or tracheostomy tube in an adult is usually kept at', null, 'A cuff pressure of about 20-30 cm H₂O seals the airway; higher pressures reduce blood flow to the tracheal mucosa (ischaemia, stenosis), lower pressures allow aspiration.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '60-80 cm H₂O', false, 1), ('B', '5-10 cm H₂O', false, 2), ('C', '40-50 cm H₂O', false, 3), ('D', '20-30 cm H₂O', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An infant with a large ventricular septal defect is developing heart failure. Which sign is the nurse most likely to observe?', null, 'Infants in heart failure tire and sweat while feeding, breathe fast and have a fast heart rate, so they feed poorly and fail to gain weight.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A low white blood cell count', false, 1), ('B', 'High blood pressure in the arms only', false, 2), ('C', 'Fast breathing and sweating during feeds, with poor weight gain', true, 3), ('D', 'Slow pulse rate and rapid weight gain from good feeding', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For an adult receiving oxygen through a simple face mask, the usual flow rate is', null, 'A simple face mask is run at about 5-10 L/min (oxygen about 35-55%); flows below 5 L/min are avoided because exhaled carbon dioxide may be rebreathed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.5-1 L/min', false, 1), ('B', '20-30 L/min', false, 2), ('C', '1-4 L/min', false, 3), ('D', '5-10 L/min', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During a sterile dressing change, the correct way to remove the soiled dressing is to', null, 'Clean gloves are enough to remove the soiled dressing; after removing them, hand hygiene is done and sterile gloves or instruments are used for cleaning and dressing the wound.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'wear clean (non-sterile) gloves, discard them with the dressing and perform hand hygiene before putting on sterile gloves', true, 1), ('B', 'remove it with bare hands and then put on sterile gloves', false, 2), ('C', 'wear sterile gloves and keep the same gloves on to clean and dress the wound', false, 3), ('D', 'remove it with sterile forceps without any gloves or hand hygiene', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a patient with a head injury, which position helps to reduce intracranial pressure?', null, 'Raising the head about 30 degrees with the neck straight helps venous drainage from the brain; neck flexion or rotation and head-down positions raise intracranial pressure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Trendelenburg position (head down)', false, 1), ('B', 'Flat on the back with the head turned to one side', false, 2), ('C', 'Head of the bed raised about 30 degrees with the head and neck in a neutral (straight) position', true, 3), ('D', 'Prone position with the neck flexed', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a dying patient, Cheyne-Stokes respiration is best described as', null, 'Cheyne-Stokes breathing is a cyclic waxing and waning of breathing with periods of apnoea; it is common as death approaches.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'continuous slow and regular breathing at 12 breaths per minute', false, 1), ('B', 'cycles of breathing that become deeper and faster, then shallower, followed by a period of apnoea', true, 2), ('C', 'a high-pitched sound on inspiration', false, 3), ('D', 'regular, deep and rapid breathing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
commit;

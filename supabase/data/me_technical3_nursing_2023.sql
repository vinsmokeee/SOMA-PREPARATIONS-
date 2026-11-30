-- ME Paper III (Technical, Nursing): BCSE 2023, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'nursing', 'Nursing' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'nursing') is null then raise exception 'unknown specialisation nursing'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mrs. Lhamo has been admitted in the hospital due to edema of her thighs. One of her medications was Furosemide 40 mg tablets to be administered once daily. What should be done prior to administering Furosemide?', null, 'Furosemide lowers BP: check it and withhold if hypotensive.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Check patient’s blood pressure and withhold Furosemide if it is low.', true, 1), ('B', 'Swab patients wound and sent the sample to laboratory.', false, 2), ('C', 'Check patients ‘pupils and withhold Furosemide if it is contracted.', false, 3), ('D', 'Assess each of the patient’s thigh by measuring it’s girth.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mr. Dorji, a COPD patient is to be discharged from the hospital. As a nurse, which of the following interventions will you encourage him to prevent the progression of disease?', null, 'Stopping smoking is the most effective way to slow COPD.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Coughing exercise', false, 1), ('B', 'Oxygen therapy', false, 2), ('C', 'Cessation of smoking', true, 3), ('D', 'Breathing exercises', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mr. Yonten, the son of Dema went to the station to see the nurse as she was complaining of severe pain in her pressure ulcer. What will be your initial action?', null, 'Severe pain needs immediate assessment of the patient.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Inform him that you will come as soon as you can', false, 1), ('B', 'Find the nurse in charge', false, 2), ('C', 'Go immediately to see the patient', true, 3), ('D', 'Check analgesia on the chart', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dema has also been prescribed some medications for her gout. Which of the following health teaching will you advise her to do?', null, 'Plenty of fluids helps excrete uric acid.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Increase fluid intake 2-3 litres per day', true, 1), ('B', 'Avoid Paracetamol', false, 2), ('C', 'Avoid dairy products', false, 3), ('D', 'Have enough sunshine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The nurse assists a patient with advance emphysema to the bathroom. The patient becomes extremely short of breath while returning to bed. The nurse should', null, 'Pursed-lip breathing reduces air trapping and dyspnoea.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'encourage pursed-lip breathing.', true, 1), ('B', 'increase his nasal oxygen to 6L/min.', false, 2), ('C', 'have him breathe into a paper bag.', false, 3), ('D', 'place him in lateral Sim’s position.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient who is diagnosed with COPD and was sent home with an oxygen prescription at 2 litres per minute. Upon the visit of the nurse, she has observed that patient is dyspneic, anxious and panicking. What would the nurse’s most immediate nursing action to relieve dyspnea?', null, 'Calm coaching of controlled breathing first; increasing O₂ in COPD risks CO₂ retention.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Increase oxygen rate', false, 1), ('B', 'Tell the patient to calm down in a loud voice.', false, 2), ('C', 'Call emergency department for the ambulance', false, 3), ('D', 'Calmly instruct the patient to do deep breathing', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A wheeze is commonly heard on auscultation in which of the following conditions?', null, 'Wheeze is typical of acute asthma (airway narrowing).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Acute asthma', true, 1), ('B', 'Pulmonary edema', false, 2), ('C', 'Pneumothorax', false, 3), ('D', 'Pleural effusion', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient is prescribed Levothyroxine medication. Which of the following teaching should the nurse provide?', null, 'Levothyroxine on an empty stomach, 30-60 min before breakfast.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Take medication one hour before meal', true, 1), ('B', 'Take medication with food', false, 2), ('C', 'Can take medication either before or after meal', false, 3), ('D', 'Take medication after meal', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A confused patient’s relative is requesting the nurse for fitting bed rail similar to what they have it in their house. What will the nurse do?', null, 'Bed rails need a risk assessment (entrapment, falls) by a competent person.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Put patient’s bed on the floor', false, 1), ('B', 'Let a competent person assess the risk and consider other factors before fixing a bed rail', true, 2), ('C', 'Ignore the relative', false, 3), ('D', 'Ensure a bed rail is fixed', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Misoprostol can be used through', null, 'Misoprostol can be given sublingually or vaginally (also orally).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vaginal', false, 1), ('B', 'None of the above', false, 2), ('C', 'Sublingual', false, 3), ('D', 'Both (a) and (b)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The overproduction of which hormone causes chloasma (melasma) in pregnancy?', null, 'Melanocyte-stimulating hormone (with oestrogen/ progesterone) causes chloasma.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Thyroid Stimulating Hormone', false, 1), ('B', 'Melanocyte Stimulating Hormone', true, 2), ('C', 'Gonadotrophin Stimulating Hormone', false, 3), ('D', 'Corticotrophin Hormone', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Compression-ventilation ratio during CPR on adult victim is', null, '30:2 for adults.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15:1', false, 1), ('B', '30:1', false, 2), ('C', '15:2', false, 3), ('D', '30:2', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Absence of bowel sounds and abdominal distention after abdominal surgery indicates', null, 'Paralytic ileus.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Intussusception', false, 1), ('B', 'Hemorrhage', false, 2), ('C', 'Flatulence', false, 3), ('D', 'Paralytic ileus', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Unwanted but unavoidable pharmacodynamics effects of a drug at the therapeutic dose is', null, 'Side effects.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Side effects', true, 1), ('B', 'Toxic effects', false, 2), ('C', 'Idiosyncrasy', false, 3), ('D', 'Hypersensitivity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Cauliflower-like warts on the external genitals are signs of', null, 'Genital warts (condylomata acuminata) are caused by HPV.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gonorrhea', false, 1), ('B', 'Human papilloma virus', true, 2), ('C', 'Syphilis', false, 3), ('D', 'Genital herpes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following antitubercular drugs causes red-orange discoloration of urine?', null, 'Rifampicin colours body fluids orange-red.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ethambutol', false, 1), ('B', 'Rifampicin', true, 2), ('C', 'Streptomycin', false, 3), ('D', 'Isoniazid', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Cushings triad is a sign indicative of', null, 'Hypertension (wide pulse pressure), bradycardia and irregular breathing indicate raised ICP.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Severe burns', false, 1), ('B', 'Glucocorticoid over activity', false, 2), ('C', 'Stress and trauma', false, 3), ('D', 'Increased ICP', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which finding would make the nurse suspect endometritis in a postpartum client?', null, 'Fever >38 °C from day 3 suggests endometritis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Breast engorgement', false, 1), ('B', 'Lochia rubra on postpartum day 2', false, 2), ('C', 'Fever over 38°C, beginning postpartum day 3', true, 3), ('D', 'Raised WBC count', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which complication is most likely to be associated with twin pregnancy?', null, 'Anaemia is common in twin pregnancy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gestational diabetes', false, 1), ('B', 'Maternal anemia', true, 2), ('C', 'Hemorrhoids', false, 3), ('D', 'Post-term labor', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a hallmark sign characteristic of pemphigus?', null, 'Nikolsky''s sign.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Homan’s sign', false, 1), ('B', 'Nikolsky’s sign', true, 2), ('C', 'Tousseau’s sign', false, 3), ('D', 'Chvostek’s sign', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A client’s nasogastric tube stops draining. Which appropriate action should the nurse take?', null, 'Irrigate the tube (per order) to restore patency.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Clamp the tube', false, 1), ('B', 'Pull the tube out approximately 2 inches', false, 2), ('C', 'Irrigate the tube', true, 3), ('D', 'Replace the tube', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is isotonic solution?', null, '5% dextrose in water is isotonic in the bag (it becomes hypotonic once glucose is metabolised).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10% dextrose in water', false, 1), ('B', '5% dextrose in 0.9% normal saline', false, 2), ('C', '5% dextrose in water', true, 3), ('D', '0.45% normal saline', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The effectiveness of tracheostomy suctioning is determined by', null, 'Clear breath sounds show effective suctioning.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Breath sounds', true, 1), ('B', 'Respiratory rate', false, 2), ('C', 'SPO2 level', false, 3), ('D', 'Capillary refill', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following neurological signs is the sensitive indicator of neurological status in an acute head injury?', null, 'Level of consciousness is the most sensitive indicator.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Motor function', false, 1), ('B', 'Sensory function', false, 2), ('C', 'Vital signs', false, 3), ('D', 'Level of consciousness', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A nurse is caring for a client with carbon monoxide poisoning from a suicide attempt. The nurse ensures which most-needed service is put in place for the client?', null, 'A suicide attempt needs a psychiatric consultation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Occupational therapy', false, 1), ('B', 'Psychiatric consult', true, 2), ('C', 'Neurological consult', false, 3), ('D', 'Pulmonary rehabilitation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short answers for the following questions on Healthcare Associated Infections (HCAIs).

a) Define Healthcare Associated Infections (HCAIs) and list down two of the HCAIs. (2 marks)', 'a) HCAIs are infections that a patient acquires while receiving health care (in hospital or other facility) that were not present or incubating at admission - usually appearing 48 hours or more after admission or soon after discharge. Examples: catheter-associated urinary tract infection, surgical site infection (also ventilator-associated pneumonia, central line bloodstream infection).', null, '[{"point": "Infection acquired while receiving care in a health facility, not present/ incubating on admission (appearing ≥48 h after admission or after discharge); e.g. CAUTI, CLABSI, VAP, surgical site infection, C. difficile", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2023-s1', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short answers for the following questions on Healthcare Associated Infections (HCAIs).

b) List down the risk factors for acquiring HCAIs. (3 marks)', 'b) Patient factors: very young or old age, weakened immunity (diabetes, cancer, steroids), malnutrition, severe illness, long hospital stay. Care factors: invasive devices (urinary catheters, IV and central lines, ventilators), surgery and wounds, poor hand hygiene, inadequate sterilisation and cleaning, overcrowding and understaffing, and overuse of antibiotics (resistant organisms).', null, '[{"point": "Patient: extremes of age, immunosuppression, chronic disease, malnutrition, long stay; invasive devices (catheters, lines, ventilators), surgery; poor hand hygiene, overcrowding, antibiotic misuse, poor environmental cleaning", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2023-s1', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer questions on Visual Acuity.

a) Define visual acuity and name the tool used for assessing Visual Acuity. (3 marks)', 'a) Visual acuity is the sharpness or clarity of vision - the ability of the eye to distinguish fine detail at a given distance. It is assessed with a Snellen chart at 6 metres (also LogMAR, tumbling E or Landolt C charts for those who cannot read).', null, '[{"point": "Sharpness/ clarity of vision - ability to see fine detail at a distance; Snellen chart (also LogMAR, E chart, Landolt C)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2023-s2', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer questions on Visual Acuity.

b) What does a Visual Acuity of 6/60 mean? (2 marks)', 'b) The person can read at 6 metres what a person with normal vision can read at 60 metres - usually only the top letter of the chart; this is severe visual impairment.', null, '[{"point": "Person sees at 6 m what a normal eye sees at 60 m - severe visual impairment (only the top letter); (blindness threshold <3/60)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2023-s2', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on Nursing Process.

a) List the five phases of nursing process. (1 mark)', 'a) Assessment, nursing diagnosis, planning, implementation and evaluation.', null, '[{"point": "Assessment, diagnosis, planning, implementation, evaluation", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2023-s3', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on Nursing Process.

b) Differentiate between objective and subjective data with examples. (2 marks)', 'b) Subjective data are what the patient (or family) tells you - feelings and symptoms that cannot be measured, e.g. ''I have a headache'', nausea, anxiety. Objective data are observed or measured by the nurse - e.g. BP 150/90, temperature 38.5 °C, a 3 cm wound, laboratory results.', null, '[{"point": "Subjective: what the patient says/ feels (pain, nausea - ''I feel dizzy''); objective: observed/ measured by nurse (BP, temperature, wound size, lab results)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2023-s3', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following questions on Nursing Process.

c) Describe the methods of data collection in nursing assessment. (2 marks)', 'c) Interview/ nursing history (talking with the patient and family), observation, physical examination (inspection, palpation, percussion, auscultation, vital signs), and review of medical records, laboratory and diagnostic reports and information from other health team members.', null, '[{"point": "Interview/ health history, observation, physical examination (inspection, palpation, percussion, auscultation), review of records/ diagnostic results, family/ other health team", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2023-s3', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short answers for the questions on medications.

a) Define the following terms: (i) Pharmacodynamics (ii) Drug half-life (iii) Biotransformation. (3 marks)', 'a) (i) Pharmacodynamics is the study of what a drug does to the body - its mechanism of action and effects at receptors and tissues. (ii) Drug half-life is the time taken for the plasma concentration (or amount in the body) of a drug to fall by half. (iii) Biotransformation is the chemical alteration of a drug in the body (mainly by liver enzymes) into metabolites, usually more water-soluble for excretion.', null, '[{"point": "Pharmacodynamics - what the drug does to the body (mechanism, effects); half-life - time for plasma concentration to fall by half; biotransformation - chemical alteration (metabolism) of a drug, mainly in liver, into metabolites", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2023-s4', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short answers for the questions on medications.

b) Identify the sites of intradermal and intramuscular injections. (2 marks)', 'b) Intradermal: inner surface of the forearm (e.g. Mantoux test), upper back below the scapula, and the upper arm over the deltoid insertion (BCG). Intramuscular: deltoid, vastus lateralis (preferred in infants), ventrogluteal and dorsogluteal sites (also rectus femoris).', null, '[{"point": "Intradermal: inner forearm, upper back below scapula, upper arm (BCG - deltoid insertion); IM: deltoid, vastus lateralis, ventrogluteal, dorsogluteal (rectus femoris)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2023-s4', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Mr. Pempa is a 71-year-old male with a history of type 2 diabetes for the past 15 years. He has a sedentary lifestyle and a BMI of 32. Mr. Pempa has a history of poor glycemic control with frequent episodes of hyperglycemia and occasional non-adherence to his diabetic medications due to forgetfulness. He presents to the clinic with a complaint of a non-healing ulcer on his left foot for the past 2 weeks. Upon assessment, Mr. Pempa''s vital signs are: BP 136/84 mmHg, HR 74 beats per minute, RR 22 breaths per minute, and temperature 98.2 °F.
He appears anxious and in mild distress due to the pain from the foot ulcer. His left foot is swollen, erythematous, and warm to the touch, with a deep, irregularly-shaped ulcer measuring approximately 2.5 cm x 4 cm on the plantar surface. There is purulent drainage with a foul odor, and the surrounding skin is macerated. Mr. Pempa has diminished sensation in his left foot and a weak dorsalis pedis pulse. His laboratory results show an elevated fasting blood glucose level of 220 mg/dL and a hemoglobin A1C level of 8.5%.

1. What are the risk factors for the development of diabetic foot ulcer in Mr. Pempa? What are the signs and symptoms of the diabetic foot ulcer in Mr. Pempa? (10 marks)', 'Risk factors: diabetes for 15 years with poor glycaemic control (fasting glucose 220 mg/dL, HbA1c 8.5%) and missed medicines; peripheral neuropathy (diminished sensation, so injuries go unnoticed); peripheral arterial disease (weak dorsalis pedis pulse, poor healing); obesity (BMI 32) and sedentary lifestyle increasing pressure and poor circulation; older age (71). Signs and symptoms: a deep, irregular 2.5 × 4 cm ulcer on the plantar surface for 2 weeks; swelling, redness and warmth (cellulitis/ infection); purulent, foul-smelling discharge; macerated surrounding skin; pain and distress; reduced sensation and weak pulse.', null, '[{"point": "Risk factors: long-standing diabetes (15 years), poor glycaemic control (HbA1c 8.5%, FBG 220), peripheral neuropathy (diminished sensation), peripheral arterial disease (weak dorsalis pedis), obesity (BMI 32), sedentary life, age 71, non-adherence", "marks": 5}, {"point": "Signs and symptoms: deep plantar ulcer 2.5 × 4 cm, swelling, erythema, warmth, purulent foul-smelling drainage, macerated skin, pain, reduced sensation, weak pulse, anxiety", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2023-case1', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Mr. Pempa is a 71-year-old male with a history of type 2 diabetes for the past 15 years. He has a sedentary lifestyle and a BMI of 32. Mr. Pempa has a history of poor glycemic control with frequent episodes of hyperglycemia and occasional non-adherence to his diabetic medications due to forgetfulness. He presents to the clinic with a complaint of a non-healing ulcer on his left foot for the past 2 weeks. Upon assessment, Mr. Pempa''s vital signs are: BP 136/84 mmHg, HR 74 beats per minute, RR 22 breaths per minute, and temperature 98.2 °F.
He appears anxious and in mild distress due to the pain from the foot ulcer. His left foot is swollen, erythematous, and warm to the touch, with a deep, irregularly-shaped ulcer measuring approximately 2.5 cm x 4 cm on the plantar surface. There is purulent drainage with a foul odor, and the surrounding skin is macerated. Mr. Pempa has diminished sensation in his left foot and a weak dorsalis pedis pulse. His laboratory results show an elevated fasting blood glucose level of 220 mg/dL and a hemoglobin A1C level of 8.5%.

2. What other assessments should the nurse prioritize for Mr. Pempa''s diabetic foot ulcer management? Describe how they will be assessed. (10 marks)', 'Wound assessment: measure length, width and depth, look at the wound bed (granulation, slough, necrosis), amount and type of exudate, odour, edges and surrounding skin, probe to bone, photograph and grade (e.g. Wagner). Neurological: 10 g monofilament and tuning fork sensation testing. Vascular: palpate dorsalis pedis and posterior tibial pulses, capillary refill, skin colour and temperature, ankle-brachial index or Doppler. Infection: temperature and vital signs, white cell count, CRP, wound swab or tissue culture, foot X-ray for osteomyelitis. Blood glucose monitoring (before meals and at bedtime) and HbA1c. Also pain score, nutritional status, footwear and mobility, the other foot, knowledge and adherence (forgetfulness), and anxiety.', null, '[{"point": "Wound assessment: size, depth, base, exudate, odour, edges, probe to bone, photos, grading (Wagner)", "marks": 3}, {"point": "Neurovascular: monofilament/ vibration sensation; pulses, capillary refill, ABI/ Doppler", "marks": 3}, {"point": "Infection/ systemic: temperature, WBC, CRP, wound culture, X-ray for osteomyelitis; glycaemic monitoring (blood glucose chart)", "marks": 2}, {"point": "Pain score, nutrition, mobility/ footwear, knowledge and adherence, psychosocial (anxiety), other foot", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2023-case1', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Mr. Pempa is a 71-year-old male with a history of type 2 diabetes for the past 15 years. He has a sedentary lifestyle and a BMI of 32. Mr. Pempa has a history of poor glycemic control with frequent episodes of hyperglycemia and occasional non-adherence to his diabetic medications due to forgetfulness. He presents to the clinic with a complaint of a non-healing ulcer on his left foot for the past 2 weeks. Upon assessment, Mr. Pempa''s vital signs are: BP 136/84 mmHg, HR 74 beats per minute, RR 22 breaths per minute, and temperature 98.2 °F.
He appears anxious and in mild distress due to the pain from the foot ulcer. His left foot is swollen, erythematous, and warm to the touch, with a deep, irregularly-shaped ulcer measuring approximately 2.5 cm x 4 cm on the plantar surface. There is purulent drainage with a foul odor, and the surrounding skin is macerated. Mr. Pempa has diminished sensation in his left foot and a weak dorsalis pedis pulse. His laboratory results show an elevated fasting blood glucose level of 220 mg/dL and a hemoglobin A1C level of 8.5%.

3. List five nursing diagnoses for Mr. Pempa''s diabetic foot ulcer management. (5 marks)', '(1) Impaired tissue integrity related to diabetic neuropathy and infection, as evidenced by a deep plantar ulcer. (2) Infection (risk of spreading infection/ sepsis) related to hyperglycaemia and open wound. (3) Acute pain related to infected foot ulcer. (4) Ineffective peripheral tissue perfusion related to peripheral arterial disease (weak pulse). (5) Risk for unstable blood glucose / ineffective health management related to forgetfulness and non-adherence (also anxiety and impaired mobility).', null, '[{"point": "Five (1 each), e.g.: impaired skin/ tissue integrity; risk for spread of infection/ infection; acute pain; ineffective peripheral tissue perfusion; unstable blood glucose level; impaired physical mobility; deficient knowledge/ ineffective health management; anxiety", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2023-case1', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Mr. Pempa is a 71-year-old male with a history of type 2 diabetes for the past 15 years. He has a sedentary lifestyle and a BMI of 32. Mr. Pempa has a history of poor glycemic control with frequent episodes of hyperglycemia and occasional non-adherence to his diabetic medications due to forgetfulness. He presents to the clinic with a complaint of a non-healing ulcer on his left foot for the past 2 weeks. Upon assessment, Mr. Pempa''s vital signs are: BP 136/84 mmHg, HR 74 beats per minute, RR 22 breaths per minute, and temperature 98.2 °F.
He appears anxious and in mild distress due to the pain from the foot ulcer. His left foot is swollen, erythematous, and warm to the touch, with a deep, irregularly-shaped ulcer measuring approximately 2.5 cm x 4 cm on the plantar surface. There is purulent drainage with a foul odor, and the surrounding skin is macerated. Mr. Pempa has diminished sensation in his left foot and a weak dorsalis pedis pulse. His laboratory results show an elevated fasting blood glucose level of 220 mg/dL and a hemoglobin A1C level of 8.5%.

4. What nursing interventions would be appropriate for Mr. Pempa''s diabetic foot ulcer management? (5 marks)', 'Perform aseptic wound care with appropriate moist dressings as ordered, keeping surrounding skin dry; assist with debridement; off-load the foot (bed rest, no weight bearing, cast or special shoe); give antibiotics and insulin/ oral agents as prescribed and monitor blood glucose; monitor vital signs and signs of spreading infection or sepsis; manage pain; position and protect the foot, check the other foot; ensure good nutrition (protein, controlled carbohydrate); set up medicine reminders (pill box, family help); reassure and support the patient; coordinate referrals.', null, '[{"point": "Wound care: aseptic dressing, moist wound healing, assist debridement, manage exudate/ maceration; off-loading (rest, no weight-bearing, special footwear)", "marks": 2}, {"point": "Give antibiotics/ insulin as ordered, monitor blood glucose, vital signs and signs of sepsis; pain relief", "marks": 2}, {"point": "Elevate/ positioning, nutrition, reminders for medicines, psychological support, referrals", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2023-case1', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Mr. Pempa is a 71-year-old male with a history of type 2 diabetes for the past 15 years. He has a sedentary lifestyle and a BMI of 32. Mr. Pempa has a history of poor glycemic control with frequent episodes of hyperglycemia and occasional non-adherence to his diabetic medications due to forgetfulness. He presents to the clinic with a complaint of a non-healing ulcer on his left foot for the past 2 weeks. Upon assessment, Mr. Pempa''s vital signs are: BP 136/84 mmHg, HR 74 beats per minute, RR 22 breaths per minute, and temperature 98.2 °F.
He appears anxious and in mild distress due to the pain from the foot ulcer. His left foot is swollen, erythematous, and warm to the touch, with a deep, irregularly-shaped ulcer measuring approximately 2.5 cm x 4 cm on the plantar surface. There is purulent drainage with a foul odor, and the surrounding skin is macerated. Mr. Pempa has diminished sensation in his left foot and a weak dorsalis pedis pulse. His laboratory results show an elevated fasting blood glucose level of 220 mg/dL and a hemoglobin A1C level of 8.5%.

5. What patient education should the nurse provide to Mr. Pempa regarding diabetic foot ulcer management? (10 marks)', 'Control blood sugar: take medicines regularly using a pill box, phone alarm or family help; follow a diabetic diet; check glucose at home; attend follow-up. Daily foot care: inspect both feet every day (use a mirror or ask family) for cuts, blisters and redness; wash in lukewarm water and dry carefully, especially between the toes; moisturise dry skin but not between toes; cut nails straight across; never walk barefoot; wear well-fitting shoes and clean socks and check inside shoes; avoid hot water bottles. Ulcer care: keep the dressing clean and dry, follow off-loading advice, report increasing redness, swelling, pain, discharge, fever or smell immediately. Lifestyle: weight reduction, safe physical activity as advised, no smoking; regular foot, eye and kidney check-ups.', null, '[{"point": "Glycaemic control: medicine adherence (reminders), diet, glucose monitoring, follow-up", "marks": 3}, {"point": "Daily foot care: inspect feet (mirror/ family), wash and dry between toes, moisturise (not between toes), nail care, never walk barefoot, proper footwear/ socks, avoid heat pads", "marks": 4}, {"point": "Wound care and off-loading at home, recognise signs of infection and seek help early, stop smoking, weight loss/ activity, regular podiatry/ eye/ kidney checks", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2023-case1', 5, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Mr. Pempa is a 71-year-old male with a history of type 2 diabetes for the past 15 years. He has a sedentary lifestyle and a BMI of 32. Mr. Pempa has a history of poor glycemic control with frequent episodes of hyperglycemia and occasional non-adherence to his diabetic medications due to forgetfulness. He presents to the clinic with a complaint of a non-healing ulcer on his left foot for the past 2 weeks. Upon assessment, Mr. Pempa''s vital signs are: BP 136/84 mmHg, HR 74 beats per minute, RR 22 breaths per minute, and temperature 98.2 °F.
He appears anxious and in mild distress due to the pain from the foot ulcer. His left foot is swollen, erythematous, and warm to the touch, with a deep, irregularly-shaped ulcer measuring approximately 2.5 cm x 4 cm on the plantar surface. There is purulent drainage with a foul odor, and the surrounding skin is macerated. Mr. Pempa has diminished sensation in his left foot and a weak dorsalis pedis pulse. His laboratory results show an elevated fasting blood glucose level of 220 mg/dL and a hemoglobin A1C level of 8.5%.

6. What interdisciplinary team members may be involved in Mr. Pempa''s diabetic foot ulcer management? Describe their role in management of Mr. Pempa''s diabetic foot ulcer. (10 marks)', 'Physician/ endocrinologist: optimises diabetes control (insulin adjustment), treats infection and other conditions. Surgeon (general, vascular, orthopaedic): wound debridement, drainage, revascularisation for poor circulation, and amputation if needed. Nurse and wound care specialist: dressings, monitoring, coordinating care and education. Podiatrist/ orthotist: off-loading devices, footwear and foot care. Dietitian: meal plan for glucose control and weight loss with enough protein for healing. Physiotherapist: safe mobility and exercise, gait aids. Pharmacist: medicine review, simplifying regimens and adherence aids. Diabetes educator, counsellor/ social worker and the family: self-management, anxiety and support at home.', null, '[{"point": "Physician/ endocrinologist - diabetes and medical management, antibiotics", "marks": 2}, {"point": "Surgeon (general/ vascular/ orthopaedic) - debridement, revascularisation, amputation if needed", "marks": 2}, {"point": "Nurse/ wound care nurse - dressings, monitoring, education", "marks": 2}, {"point": "Podiatrist/ orthotist - off-loading, footwear; dietitian - diet plan; physiotherapist - mobility/ exercise; pharmacist - medicines/ adherence; diabetes educator, social worker/ counsellor, family", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2023-case1', 6, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. Leki, a 62-year-old male, presents to the Emergency Department (ED) on the evening of 8th August 2023 with urinary hesitancy, burning sensation and a fever at home of 101.6 °F. His wife states "he just doesn''t seem like himself". Upon further assessment, Mr. Leki is weak, his face is flushed, his skin is warm and dry. He is oriented to person and place, but stated that the year is 1990. His vitals were: BP 99/60 mmHg, HR 92 bpm and regular, RR 28/min, SpO2 93% (room air), Temp 38.9 °C. The treating doctor orders blood tests, urine tests and prescribes 1 litre of Normal Saline bolus (stat) and injection Vancomycin 1500 mg (stat).
All blood and urine tests are completed and the nurse initiates the fluid bolus. She is still waiting for the Vancomycin to arrive from the pharmacy. She notices that the patient is drowsier. He is now only oriented to self and feels warmer. Repeat vital signs: BP 86/50 mmHg, MAP 62 mmHg, HR 108 bpm, RR 36/min, SpO2 88% (room air), Temp 39.3 °C. The urine sample is cloudy with sediment and is sent to the laboratory. Lab results: WBC 22,000/mcL, lactic acid 3.6 mmol/L, pH 7.22, pCO2 30 mmHg, HCO3 16 mEq/L, pO2 64 mmHg.
Mr. Leki responds well to the first litre of fluids, and antibiotics are initiated within an hour of arrival. The treating physician places an arterial line and central line to initiate vasopressors and orders a norepinephrine infusion titrated to keep MAP > 65 mmHg. The patient is transferred to ICU. After 2 days in the ICU, following norepinephrine and a total of two litres of Normal Saline, his blood pressure is stable, MAP 67 mmHg; he is alert and oriented to person, place and time. His blood and urine cultures were positive for bacterial growth. He has received multiple doses of Vancomycin and antibiotics targeted to the specific infection, is being weaned off vasopressors and is transferred out of the ICU.

1. What is, physiologically, going on with Mr Leki? (10 marks)', 'Mr Leki has a urinary tract infection (cloudy urine, hesitancy, burning) that has spread to the blood - urosepsis - progressing to septic shock. The infection triggers a dysregulated inflammatory response: cytokines cause widespread vasodilation and capillary leak, so effective circulating volume falls, giving hypotension (BP 86/50, MAP 62) and compensatory tachycardia. Poor tissue perfusion forces anaerobic metabolism, raising lactate (3.6 mmol/L) and causing metabolic acidosis (pH 7.22, HCO3 16); he breathes fast (RR 36) to blow off CO2 (pCO2 30 - respiratory compensation). Lung involvement and shunting lower oxygen (SpO2 88%, pO2 64). Reduced brain perfusion and toxins cause confusion and drowsiness; fever and WBC 22,000 show the immune response. Hypotension needing vasopressors despite fluids with lactate over 2 defines septic shock.', null, '[{"point": "Urinary tract infection (urosepsis) progressing to sepsis and septic shock: dysregulated host response to infection", "marks": 3}, {"point": "Inflammatory mediators → vasodilation, capillary leak, relative hypovolaemia → hypotension (MAP 62), tachycardia; tissue hypoperfusion → anaerobic metabolism, lactate 3.6", "marks": 4}, {"point": "Metabolic acidosis (pH 7.22, HCO3 16) with respiratory compensation (pCO2 30, RR 36); hypoxaemia; altered mental status (septic encephalopathy), fever, leucocytosis", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2023-case2', 1, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. Leki, a 62-year-old male, presents to the Emergency Department (ED) on the evening of 8th August 2023 with urinary hesitancy, burning sensation and a fever at home of 101.6 °F. His wife states "he just doesn''t seem like himself". Upon further assessment, Mr. Leki is weak, his face is flushed, his skin is warm and dry. He is oriented to person and place, but stated that the year is 1990. His vitals were: BP 99/60 mmHg, HR 92 bpm and regular, RR 28/min, SpO2 93% (room air), Temp 38.9 °C. The treating doctor orders blood tests, urine tests and prescribes 1 litre of Normal Saline bolus (stat) and injection Vancomycin 1500 mg (stat).
All blood and urine tests are completed and the nurse initiates the fluid bolus. She is still waiting for the Vancomycin to arrive from the pharmacy. She notices that the patient is drowsier. He is now only oriented to self and feels warmer. Repeat vital signs: BP 86/50 mmHg, MAP 62 mmHg, HR 108 bpm, RR 36/min, SpO2 88% (room air), Temp 39.3 °C. The urine sample is cloudy with sediment and is sent to the laboratory. Lab results: WBC 22,000/mcL, lactic acid 3.6 mmol/L, pH 7.22, pCO2 30 mmHg, HCO3 16 mEq/L, pO2 64 mmHg.
Mr. Leki responds well to the first litre of fluids, and antibiotics are initiated within an hour of arrival. The treating physician places an arterial line and central line to initiate vasopressors and orders a norepinephrine infusion titrated to keep MAP > 65 mmHg. The patient is transferred to ICU. After 2 days in the ICU, following norepinephrine and a total of two litres of Normal Saline, his blood pressure is stable, MAP 67 mmHg; he is alert and oriented to person, place and time. His blood and urine cultures were positive for bacterial growth. He has received multiple doses of Vancomycin and antibiotics targeted to the specific infection, is being weaned off vasopressors and is transferred out of the ICU.

2. What does it mean to titrate an infusion to keep MAP > 65? (3 marks)', 'Titrating means adjusting the infusion rate of norepinephrine up or down in small steps, according to continuous arterial-line readings, so that the mean arterial pressure stays above 65 mmHg - the minimum pressure needed to perfuse vital organs (brain, kidneys, heart) - using the lowest effective dose and following the prescribed range.', null, '[{"point": "Adjust (increase/ decrease) the norepinephrine infusion rate stepwise according to frequent/ continuous MAP readings (arterial line) to maintain MAP above 65 mmHg - the minimum for organ perfusion - while avoiding excess", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2023-case2', 2, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. Leki, a 62-year-old male, presents to the Emergency Department (ED) on the evening of 8th August 2023 with urinary hesitancy, burning sensation and a fever at home of 101.6 °F. His wife states "he just doesn''t seem like himself". Upon further assessment, Mr. Leki is weak, his face is flushed, his skin is warm and dry. He is oriented to person and place, but stated that the year is 1990. His vitals were: BP 99/60 mmHg, HR 92 bpm and regular, RR 28/min, SpO2 93% (room air), Temp 38.9 °C. The treating doctor orders blood tests, urine tests and prescribes 1 litre of Normal Saline bolus (stat) and injection Vancomycin 1500 mg (stat).
All blood and urine tests are completed and the nurse initiates the fluid bolus. She is still waiting for the Vancomycin to arrive from the pharmacy. She notices that the patient is drowsier. He is now only oriented to self and feels warmer. Repeat vital signs: BP 86/50 mmHg, MAP 62 mmHg, HR 108 bpm, RR 36/min, SpO2 88% (room air), Temp 39.3 °C. The urine sample is cloudy with sediment and is sent to the laboratory. Lab results: WBC 22,000/mcL, lactic acid 3.6 mmol/L, pH 7.22, pCO2 30 mmHg, HCO3 16 mEq/L, pO2 64 mmHg.
Mr. Leki responds well to the first litre of fluids, and antibiotics are initiated within an hour of arrival. The treating physician places an arterial line and central line to initiate vasopressors and orders a norepinephrine infusion titrated to keep MAP > 65 mmHg. The patient is transferred to ICU. After 2 days in the ICU, following norepinephrine and a total of two litres of Normal Saline, his blood pressure is stable, MAP 67 mmHg; he is alert and oriented to person, place and time. His blood and urine cultures were positive for bacterial growth. He has received multiple doses of Vancomycin and antibiotics targeted to the specific infection, is being weaned off vasopressors and is transferred out of the ICU.

3. How is MAP calculated? (2 marks)', 'MAP = diastolic pressure + one-third of the pulse pressure, i.e. MAP = (SBP + 2 × DBP)/3. For Mr Leki: (86 + 2 × 50)/3 = 186/3 = 62 mmHg.', null, '[{"point": "MAP = DBP + 1/3 (SBP - DBP) or (SBP + 2 × DBP)/3; e.g. (86 + 100)/3 = 62 mmHg", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2023-case2', 3, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. Leki, a 62-year-old male, presents to the Emergency Department (ED) on the evening of 8th August 2023 with urinary hesitancy, burning sensation and a fever at home of 101.6 °F. His wife states "he just doesn''t seem like himself". Upon further assessment, Mr. Leki is weak, his face is flushed, his skin is warm and dry. He is oriented to person and place, but stated that the year is 1990. His vitals were: BP 99/60 mmHg, HR 92 bpm and regular, RR 28/min, SpO2 93% (room air), Temp 38.9 °C. The treating doctor orders blood tests, urine tests and prescribes 1 litre of Normal Saline bolus (stat) and injection Vancomycin 1500 mg (stat).
All blood and urine tests are completed and the nurse initiates the fluid bolus. She is still waiting for the Vancomycin to arrive from the pharmacy. She notices that the patient is drowsier. He is now only oriented to self and feels warmer. Repeat vital signs: BP 86/50 mmHg, MAP 62 mmHg, HR 108 bpm, RR 36/min, SpO2 88% (room air), Temp 39.3 °C. The urine sample is cloudy with sediment and is sent to the laboratory. Lab results: WBC 22,000/mcL, lactic acid 3.6 mmol/L, pH 7.22, pCO2 30 mmHg, HCO3 16 mEq/L, pO2 64 mmHg.
Mr. Leki responds well to the first litre of fluids, and antibiotics are initiated within an hour of arrival. The treating physician places an arterial line and central line to initiate vasopressors and orders a norepinephrine infusion titrated to keep MAP > 65 mmHg. The patient is transferred to ICU. After 2 days in the ICU, following norepinephrine and a total of two litres of Normal Saline, his blood pressure is stable, MAP 67 mmHg; he is alert and oriented to person, place and time. His blood and urine cultures were positive for bacterial growth. He has received multiple doses of Vancomycin and antibiotics targeted to the specific infection, is being weaned off vasopressors and is transferred out of the ICU.

4. What is a central line/central venous catheter and where is it placed? (5 marks)', 'A central venous catheter is a long, thin, flexible tube inserted into a large central vein so that its tip lies in the superior vena cava near the right atrium (or the inferior vena cava for femoral lines). It is inserted, under sterile conditions and often ultrasound guidance, through the internal jugular, subclavian or femoral vein, or peripherally through the basilic/ cephalic vein of the arm (PICC); tip position is confirmed by chest X-ray.', null, '[{"point": "Catheter inserted into a large central vein with tip in the superior vena cava/ cavo-atrial junction (or IVC)", "marks": 2}, {"point": "Insertion sites: internal jugular, subclavian, femoral veins; PICC via basilic/ cephalic vein; confirm position with X-ray", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2023-case2', 4, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. Leki, a 62-year-old male, presents to the Emergency Department (ED) on the evening of 8th August 2023 with urinary hesitancy, burning sensation and a fever at home of 101.6 °F. His wife states "he just doesn''t seem like himself". Upon further assessment, Mr. Leki is weak, his face is flushed, his skin is warm and dry. He is oriented to person and place, but stated that the year is 1990. His vitals were: BP 99/60 mmHg, HR 92 bpm and regular, RR 28/min, SpO2 93% (room air), Temp 38.9 °C. The treating doctor orders blood tests, urine tests and prescribes 1 litre of Normal Saline bolus (stat) and injection Vancomycin 1500 mg (stat).
All blood and urine tests are completed and the nurse initiates the fluid bolus. She is still waiting for the Vancomycin to arrive from the pharmacy. She notices that the patient is drowsier. He is now only oriented to self and feels warmer. Repeat vital signs: BP 86/50 mmHg, MAP 62 mmHg, HR 108 bpm, RR 36/min, SpO2 88% (room air), Temp 39.3 °C. The urine sample is cloudy with sediment and is sent to the laboratory. Lab results: WBC 22,000/mcL, lactic acid 3.6 mmol/L, pH 7.22, pCO2 30 mmHg, HCO3 16 mEq/L, pO2 64 mmHg.
Mr. Leki responds well to the first litre of fluids, and antibiotics are initiated within an hour of arrival. The treating physician places an arterial line and central line to initiate vasopressors and orders a norepinephrine infusion titrated to keep MAP > 65 mmHg. The patient is transferred to ICU. After 2 days in the ICU, following norepinephrine and a total of two litres of Normal Saline, his blood pressure is stable, MAP 67 mmHg; he is alert and oriented to person, place and time. His blood and urine cultures were positive for bacterial growth. He has received multiple doses of Vancomycin and antibiotics targeted to the specific infection, is being weaned off vasopressors and is transferred out of the ICU.

5. List down the uses of central venous catheter. (5 marks)', 'Administration of vasopressors and irritant drugs (norepinephrine, chemotherapy, concentrated potassium); rapid infusion of fluids and blood; central venous pressure monitoring; long-term IV antibiotics; total parenteral nutrition; frequent blood sampling; when peripheral veins are poor; and special uses such as haemodialysis or transvenous pacing.', null, '[{"point": "Any five: vasopressors/ irritant drugs (norepinephrine, chemotherapy), rapid large-volume fluids/ blood, CVP monitoring, long-term IV therapy/ antibiotics, TPN, frequent blood sampling, poor peripheral access, haemodialysis/ pacing", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2023-case2', 5, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. Leki, a 62-year-old male, presents to the Emergency Department (ED) on the evening of 8th August 2023 with urinary hesitancy, burning sensation and a fever at home of 101.6 °F. His wife states "he just doesn''t seem like himself". Upon further assessment, Mr. Leki is weak, his face is flushed, his skin is warm and dry. He is oriented to person and place, but stated that the year is 1990. His vitals were: BP 99/60 mmHg, HR 92 bpm and regular, RR 28/min, SpO2 93% (room air), Temp 38.9 °C. The treating doctor orders blood tests, urine tests and prescribes 1 litre of Normal Saline bolus (stat) and injection Vancomycin 1500 mg (stat).
All blood and urine tests are completed and the nurse initiates the fluid bolus. She is still waiting for the Vancomycin to arrive from the pharmacy. She notices that the patient is drowsier. He is now only oriented to self and feels warmer. Repeat vital signs: BP 86/50 mmHg, MAP 62 mmHg, HR 108 bpm, RR 36/min, SpO2 88% (room air), Temp 39.3 °C. The urine sample is cloudy with sediment and is sent to the laboratory. Lab results: WBC 22,000/mcL, lactic acid 3.6 mmol/L, pH 7.22, pCO2 30 mmHg, HCO3 16 mEq/L, pO2 64 mmHg.
Mr. Leki responds well to the first litre of fluids, and antibiotics are initiated within an hour of arrival. The treating physician places an arterial line and central line to initiate vasopressors and orders a norepinephrine infusion titrated to keep MAP > 65 mmHg. The patient is transferred to ICU. After 2 days in the ICU, following norepinephrine and a total of two litres of Normal Saline, his blood pressure is stable, MAP 67 mmHg; he is alert and oriented to person, place and time. His blood and urine cultures were positive for bacterial growth. He has received multiple doses of Vancomycin and antibiotics targeted to the specific infection, is being weaned off vasopressors and is transferred out of the ICU.

6. What are the indications of arterial cannulation? (5 marks)', 'Continuous, accurate beat-to-beat blood pressure monitoring in unstable patients - shock, vasopressor or inotrope titration, hypertensive emergencies; frequent arterial blood gas and other blood sampling (e.g. ventilated patients); major surgery or when a cuff cannot be used (burns, severe obesity, arrhythmias); and advanced haemodynamic (cardiac output) monitoring.', null, '[{"point": "Continuous beat-to-beat BP monitoring in unstable patients/ vasopressor titration", "marks": 2}, {"point": "Frequent arterial blood gas/ blood sampling", "marks": 1.5}, {"point": "Major surgery, inability to use cuff (burns, obesity), cardiac output monitoring", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2023-case2', 6, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. Leki, a 62-year-old male, presents to the Emergency Department (ED) on the evening of 8th August 2023 with urinary hesitancy, burning sensation and a fever at home of 101.6 °F. His wife states "he just doesn''t seem like himself". Upon further assessment, Mr. Leki is weak, his face is flushed, his skin is warm and dry. He is oriented to person and place, but stated that the year is 1990. His vitals were: BP 99/60 mmHg, HR 92 bpm and regular, RR 28/min, SpO2 93% (room air), Temp 38.9 °C. The treating doctor orders blood tests, urine tests and prescribes 1 litre of Normal Saline bolus (stat) and injection Vancomycin 1500 mg (stat).
All blood and urine tests are completed and the nurse initiates the fluid bolus. She is still waiting for the Vancomycin to arrive from the pharmacy. She notices that the patient is drowsier. He is now only oriented to self and feels warmer. Repeat vital signs: BP 86/50 mmHg, MAP 62 mmHg, HR 108 bpm, RR 36/min, SpO2 88% (room air), Temp 39.3 °C. The urine sample is cloudy with sediment and is sent to the laboratory. Lab results: WBC 22,000/mcL, lactic acid 3.6 mmol/L, pH 7.22, pCO2 30 mmHg, HCO3 16 mEq/L, pO2 64 mmHg.
Mr. Leki responds well to the first litre of fluids, and antibiotics are initiated within an hour of arrival. The treating physician places an arterial line and central line to initiate vasopressors and orders a norepinephrine infusion titrated to keep MAP > 65 mmHg. The patient is transferred to ICU. After 2 days in the ICU, following norepinephrine and a total of two litres of Normal Saline, his blood pressure is stable, MAP 67 mmHg; he is alert and oriented to person, place and time. His blood and urine cultures were positive for bacterial growth. He has received multiple doses of Vancomycin and antibiotics targeted to the specific infection, is being weaned off vasopressors and is transferred out of the ICU.

7. What explanation or education topics would you want to provide to the patient and his attendants/caregiver prior to discharge? (5 marks)', 'Explain what happened (urinary infection leading to sepsis). Take all antibiotics and medicines exactly as prescribed and attend follow-up, including evaluation of his urinary hesitancy (possible prostate enlargement). Prevent UTIs: drink enough fluids, do not hold urine, maintain hygiene. Recognise early signs of infection or sepsis - fever or chills, confusion, fast breathing, reduced urine, dizziness - and seek care immediately. Recovery after sepsis: tiredness, weakness and poor sleep are common; eat well, increase activity gradually and get vaccinated as advised.', null, '[{"point": "Complete the antibiotic course, medicines and follow-up", "marks": 1.5}, {"point": "UTI prevention: fluids, hygiene, timely voiding, prostate review for hesitancy", "marks": 1.5}, {"point": "Warning signs of infection/ sepsis to return early (fever, confusion, low urine, breathlessness); recovery after sepsis - fatigue, nutrition, gradual activity", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2023-case2', 7, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. Leki, a 62-year-old male, presents to the Emergency Department (ED) on the evening of 8th August 2023 with urinary hesitancy, burning sensation and a fever at home of 101.6 °F. His wife states "he just doesn''t seem like himself". Upon further assessment, Mr. Leki is weak, his face is flushed, his skin is warm and dry. He is oriented to person and place, but stated that the year is 1990. His vitals were: BP 99/60 mmHg, HR 92 bpm and regular, RR 28/min, SpO2 93% (room air), Temp 38.9 °C. The treating doctor orders blood tests, urine tests and prescribes 1 litre of Normal Saline bolus (stat) and injection Vancomycin 1500 mg (stat).
All blood and urine tests are completed and the nurse initiates the fluid bolus. She is still waiting for the Vancomycin to arrive from the pharmacy. She notices that the patient is drowsier. He is now only oriented to self and feels warmer. Repeat vital signs: BP 86/50 mmHg, MAP 62 mmHg, HR 108 bpm, RR 36/min, SpO2 88% (room air), Temp 39.3 °C. The urine sample is cloudy with sediment and is sent to the laboratory. Lab results: WBC 22,000/mcL, lactic acid 3.6 mmol/L, pH 7.22, pCO2 30 mmHg, HCO3 16 mEq/L, pO2 64 mmHg.
Mr. Leki responds well to the first litre of fluids, and antibiotics are initiated within an hour of arrival. The treating physician places an arterial line and central line to initiate vasopressors and orders a norepinephrine infusion titrated to keep MAP > 65 mmHg. The patient is transferred to ICU. After 2 days in the ICU, following norepinephrine and a total of two litres of Normal Saline, his blood pressure is stable, MAP 67 mmHg; he is alert and oriented to person, place and time. His blood and urine cultures were positive for bacterial growth. He has received multiple doses of Vancomycin and antibiotics targeted to the specific infection, is being weaned off vasopressors and is transferred out of the ICU.

8. List down four nursing diagnoses for this patient. List down the goals and nursing interventions for one of the mentioned nursing diagnoses. Provide rationale against each nursing intervention. (15 marks)', 'Nursing diagnoses: (1) Ineffective peripheral/ cerebral tissue perfusion related to septic vasodilation, evidenced by hypotension, confusion and raised lactate; (2) Impaired gas exchange related to sepsis, evidenced by SpO2 88% and RR 36; (3) Hyperthermia related to infection (39.3 °C); (4) Acute confusion related to hypoperfusion and infection (also deficient fluid volume, risk for injury). Goal for diagnosis 1: within 6-24 hours MAP stays at or above 65 mmHg, urine output at least 0.5 ml/kg/hour, lactate falls, and he becomes oriented. Interventions with rationale: monitor BP/ MAP continuously via arterial line, heart rate and capillary refill - detects deterioration and guides therapy; give fluid boluses as ordered and assess response (BP, lungs) - restores circulating volume while avoiding overload; titrate norepinephrine to MAP > 65 through the central line and check the site - maintains organ perfusion and prevents extravasation; give antibiotics on time - early antibiotics reduce sepsis mortality; insert/ maintain urinary catheter and record hourly output - urine output reflects kidney perfusion; give oxygen to keep SpO2 at or above 94% - improves tissue oxygen delivery; monitor lactate, ABG and mental status - shows whether perfusion is improving; keep patient safe in bed (rails, frequent observation) - confusion increases fall risk.', null, '[{"point": "Four diagnoses (1 each): ineffective tissue perfusion/ decreased cardiac output; impaired gas exchange; hyperthermia; infection; acute confusion; deficient fluid volume; risk of injury", "marks": 4}, {"point": "Goals for one diagnosis (SMART, e.g. MAP ≥65, urine ≥0.5 ml/kg/h, lactate falls within 24 h)", "marks": 3}, {"point": "Interventions (at least 4) with rationale each - e.g. monitor vitals/ MAP continuously, give fluids and vasopressor as ordered, monitor urine output hourly, give antibiotics on time, oxygen, monitor lactate/ ABG, mental status", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "source": {"title": "BCSE 2023 Main Examination, Technical Paper III, Nursing", "year": 2023, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-nursing2023-case2', 8, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'C2Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2023 from me_q where key = 'C2Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '1,000 ml of normal saline is to run at 125 ml/hour. How long will the infusion take?', null, '1000 ÷ 125 = 8 hours.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '8 hours', true, 1), ('B', '12 hours', false, 2), ('C', '10 hours', false, 3), ('D', '6 hours', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A common side effect of long-term phenytoin therapy that needs good oral hygiene is', null, 'Phenytoin causes gum overgrowth; regular brushing and dental care reduce it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'hearing loss', false, 1), ('B', 'hair loss', false, 2), ('C', 'gingival hyperplasia', true, 3), ('D', 'weight loss', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The best advice for a patient with a peptic ulcer who smokes is to', null, 'Smoking delays ulcer healing and increases recurrence.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'smoke only in the morning', false, 1), ('B', 'switch to chewing tobacco', false, 2), ('C', 'stop smoking completely', true, 3), ('D', 'smoke only after meals', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A patient refuses a nursing procedure. The nurse''s first action should be to', null, 'Respect autonomy: find out why, give information, then document and inform the team.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ignore the patient', false, 1), ('B', 'explore the reason for refusal and explain the procedure', true, 2), ('C', 'document only and never offer again', false, 3), ('D', 'perform it anyway', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'After chest tube removal, the site is immediately covered with', null, 'An occlusive dressing (e.g. petroleum gauze) prevents air entering the pleural space.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'nursing'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Nursing): BCSE 2023, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'nursing'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a dry gauze left open at the edges', false, 1), ('B', 'nothing', false, 2), ('C', 'a wet saline pack', false, 3), ('D', 'an occlusive (airtight) dressing', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
commit;

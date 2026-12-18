-- ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'pharmacy', 'Pharmacy' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'pharmacy') is null then raise exception 'unknown specialisation pharmacy'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which if the following therapeutic class of antihypertensive is no longer recommended as a first – line therapy of hypertension?', null, 'Beta-blockers are no longer first-line for uncomplicated hypertension (less stroke protection, more diabetes); they are used for compelling indications such as angina, post-MI and heart failure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Calcium channel blocker', false, 1), ('B', 'Thiazide diuretic', false, 2), ('C', 'Beta blocker', true, 3), ('D', 'ACE Inhibitor', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As per Vaughan Williams classification of antarrhythmic drugs, what class does Beta blockers come under?', null, 'Vaughan Williams: I sodium channel blockers, II beta-blockers, III potassium channel blockers (amiodarone), IV calcium channel blockers (verapamil).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Class III', false, 1), ('B', 'Class I', false, 2), ('C', 'Class II', true, 3), ('D', 'Class IV', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Phase inversion is a quality problem seen in which of the dosage forms?', null, 'Phase inversion is when an o/w emulsion changes to w/o (or the reverse), e.g. from changing the phase volume ratio or emulsifier.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Emulsion', true, 1), ('B', 'Suspension', false, 2), ('C', 'Mixture', false, 3), ('D', 'Ointment', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the correct order of sedative propensity of antihistamines in their descending order:', null, 'Promethazine (first-generation phenothiazine) is most sedating, chlorpheniramine less, cetirizine (second-generation) least.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Promethazine> Cetirizine > Chlorpheniramine', false, 1), ('B', 'Cetirizine > Promethazine > Chlorpheniramine', false, 2), ('C', 'Chlorpheniramine > Cetirizine > Promethazine', false, 3), ('D', 'Promethazine > Chlorpheniramine > Cetirizine', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'HLB system is used to classify which of the following?', null, 'The hydrophilic-lipophilic balance scale (Griffin) classifies surfactants: low HLB w/o emulsifiers, high HLB o/w emulsifiers and solubilisers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Preservatives', false, 1), ('B', 'Surfactants', true, 2), ('C', 'Sequestering agents', false, 3), ('D', 'Antioxidants', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following atypical antipsychotics is effective in negative symptoms but may cause agranulocytosis as a life threatening side effect?', null, 'Clozapine works in treatment-resistant schizophrenia and negative symptoms but causes agranulocytosis, so blood counts are monitored.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Paliperidone', false, 1), ('B', 'Risperidone', false, 2), ('C', 'Olanzapine', false, 3), ('D', 'Clozapine', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A drug has an elimination half life of 8 hours. How much will be eliminated in 16 hours?', null, 'After two half-lives 25% remains, so 75% has been eliminated.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25%', false, 1), ('B', '100%', false, 2), ('C', '75%', true, 3), ('D', '50%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following antepileptics is effective in all forms of seizures?', null, 'Sodium valproate is broad-spectrum (generalised tonic-clonic, absence, myoclonic and focal seizures).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Phenytoin', false, 1), ('B', 'Carbamazepine', false, 2), ('C', 'Lamotirigine', false, 3), ('D', 'Sodium valproate', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the most reliable laboratory parameter for assessing medication adherence in patients with diabetes mellitus?', null, 'HbA1c reflects average glucose over about 2-3 months, so it shows long-term control and adherence.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Total serum cholesterol', false, 1), ('B', 'HbA1C', true, 2), ('C', 'Post-prandial blood sugar', false, 3), ('D', 'Fasting blood sugar', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All the following are the indications of beta blockers, EXCEPT:', null, 'Beta-blockers slow the heart, so sinus bradycardia is a contraindication, not an indication.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Left ventricular dysfunction', false, 1), ('B', 'Sinus bradycardia', true, 2), ('C', 'Stable angina', false, 3), ('D', 'Myocardial infarction', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is measured to estimate the renal function?', null, 'Serum creatinine (and creatinine clearance/ eGFR) is used to estimate renal function.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Albumin', false, 1), ('B', 'Bilirubin', false, 2), ('C', 'Uric acid', false, 3), ('D', 'Creatinine', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many ml of 50% magnesium sulphate injection will be required if the dose prescribed is 1 gram?', null, '50% w/v = 50 g in 100 ml = 0.5 g/ml, so 1 g = 2 ml.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4ml', false, 1), ('B', '1ml', false, 2), ('C', '2ml', true, 3), ('D', '0.5ml', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is most important risk associated with paracetamol overdose?', null, 'Paracetamol overdose saturates conjugation and forms excess NAPQI, causing hepatocellular necrosis and acute liver failure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Acute liver failure', true, 1), ('B', 'Pancreatitis', false, 2), ('C', 'Thrombocytopenia', false, 3), ('D', 'Kidney damage', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following score is used for risk stratification of stroke?', null, 'CHADS2 (now CHA2DS2-VASc) estimates stroke risk in atrial fibrillation; CURB-65 is for pneumonia, QRISK2 for 10-year cardiovascular risk.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'QRISK2', false, 1), ('B', 'CHADS2', true, 2), ('C', 'CURB', false, 3), ('D', 'DMRD', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a live vaccine?', null, 'Oral polio vaccine contains live attenuated virus; tetanus toxoid, rabies and pneumococcal vaccines are not live.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Oral polio vaccine', true, 1), ('B', 'Rabies vaccine', false, 2), ('C', 'Tetanus toxoid', false, 3), ('D', 'Pneumococcal vaccine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the actual purpose of Aluminium salts commonly added in vaccine preparations?', null, 'Aluminium salts (hydroxide, phosphate) are adjuvants that enhance the immune response.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'As an opacifying agent', false, 1), ('B', 'As a stabilizer', false, 2), ('C', 'As a preservative', false, 3), ('D', 'To enhance the immunogenicity of the vaccine', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to the World Health Organization definition, MDR – TB refers to:', null, 'MDR-TB: resistance to at least isoniazid and rifampicin.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Resistance to isoniazid and rifampicin regardless of resistance to other first line drugs', true, 1), ('B', 'Resistance isoniazid and streptomycin regardless of resistance to other first line drugs', false, 2), ('C', 'Resistance to isoniazid and pyrazinamide regardless of resistance to other first line drugs', false, 3), ('D', 'Resistance to rifampicin and ethambutol regardless of resistance to other first line drugs', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All the following are phase I reactions involved in metabolism of drugs, EXCEPT?', null, 'Glucuronidation is a phase II (conjugation) reaction.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Glucorunidation', true, 1), ('B', 'Oxidation', false, 2), ('C', 'Hydrolysis', false, 3), ('D', 'Reduction', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a pharmacokinetic interaction?', null, 'Benzodiazepines and alcohol add to each other''s CNS depression - a pharmacodynamic interaction; the others alter absorption or metabolism.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Calcium salts and tetracyline', false, 1), ('B', 'Rifampicin and oral contraceptive pills', false, 2), ('C', 'Benzodiazepines and alcohol', true, 3), ('D', 'Clarithromycin and anticoagulants', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Competent person registered with Drug Regulatory Authority is approved/registered to undertake all the following, EXCEPT:', null, 'A competent person (registered pharmacist/ pharmacy technician) may manufacture, sell by retail or wholesale, but prescribing is done by registered prescribers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "flag", "issues": ["Uncertain: a fact in this answer could not be confirmed from a reliable source; the subject expert must check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Manufacture of medicines', false, 1), ('B', 'Prescribing of medicinal products', true, 2), ('C', 'Retail sale of medicinal products', false, 3), ('D', 'Sale medicinal products by wholesale trade and distribution', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following agents has the least propensity to cause photosensitization?', null, 'Doxycycline, ciprofloxacin and amiodarone are well-known photosensitisers; verapamil rarely causes it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Doxycycline', false, 1), ('B', 'Ciprofloxacin', false, 2), ('C', 'Amiodarone', false, 3), ('D', 'Verapamil', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A middle age woman with diabetes and hypertension was initiated on following medications:
I. Metformin 250mg BD
II. Amlodipine 5mg HS
III. Atorvastatin 10mg HS
IV. Aspirin 75mg OD
V. Ranitidine
After a week she returns with a swollen feet. Which of the above medicines is the cause?', null, 'Dihydropyridine calcium channel blockers such as amlodipine cause dose-related ankle oedema (precapillary vasodilatation).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'II', true, 2), ('C', 'III', false, 3), ('D', 'I', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Regarding antimicrobial resistance, which of the following is FALSE?', null, 'Prudent use slows resistance but cannot eradicate it; the other statements are true.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Infections caused by multiple-drug resistant organism are more difficult to treat.', false, 1), ('B', 'Bacteria can acquire genetic material for antimicrobial resistance from other bacteria.', false, 2), ('C', 'Pets can harbour antimicrobial resistant organisms.', false, 3), ('D', 'Prudent use of antimicrobials can eradicate antimicrobial resistance.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', '“Clinical pharmacy is still an uncharted territory in the Bhutanese Heath care system and a lot is desired out of pharmacists in contributing to the direct patient care.” Discuss. (5)', 'Clinical pharmacy is the area of pharmacy in which pharmacists work directly with patients and prescribers to make drug therapy rational - effective, safe, appropriate and economical - rather than only supplying medicines.
In Bhutan the statement is largely true. Pharmacy services grew up around supply: most pharmacists and pharmacy technicians in hospitals and the national medical stores spend their time on forecasting, procurement, storage, distribution and dispensing. Only a small number of pharmacists, mainly at the national and regional referral hospitals, practise clinical pharmacy, and pharmacists are rarely part of ward rounds; counselling at busy dispensing counters is often limited to labelling instructions. (Exact staffing figures should be taken from the current Ministry of Health annual health bulletin.)
A lot is desired because many problems that pharmacists can solve are growing: rising non-communicable diseases with polypharmacy in the elderly, antimicrobial resistance, medication errors and adverse drug reactions, and costs. Pharmacists could contribute by: joining ward rounds and reviewing prescriptions for dose, interactions and contraindications; medication reconciliation at admission and discharge; patient counselling and adherence support in diabetes, hypertension, asthma, HIV and TB clinics; therapeutic drug monitoring (aminoglycosides, vancomycin, phenytoin, digoxin); a drug information service for prescribers and patients; pharmacovigilance (ADR reporting to the national regulator); antimicrobial stewardship and drug use evaluation; and work on the drug and therapeutics committee and the essential medicines list.
Barriers: shortage of pharmacists and heavy dispensing workload, limited clinical training and few postgraduate opportunities, unclear job descriptions and policies, limited acceptance by other professionals, and lack of documentation systems. Way forward: train and deploy clinical pharmacists, include clinical roles in job descriptions and standards, start with pilot services (e.g. stewardship, TDM, discharge counselling) that show measurable benefit, use pharmacy technicians for supply tasks, and build teamwork with doctors and nurses. With these steps pharmacists can make a real contribution to direct patient care.', null, '[{"point": "Meaning of clinical pharmacy: patient-centred practice optimising drug therapy (rational, safe, effective, economical use) beyond supply", "marks": 1}, {"point": "Current situation: pharmacists/ technicians mainly in procurement, storage and dispensing; few clinical pharmacists, mostly at referral hospitals; little presence on wards, short counselling time", "marks": 1.5}, {"point": "Roles that could be developed: ward rounds and medication review/ reconciliation, drug information service, TDM, ADR monitoring/ pharmacovigilance, antimicrobial stewardship, patient counselling and NCD/ chronic disease clinics, DTC/ formulary work, medication error prevention", "marks": 1.5}, {"point": "Barriers and way forward: staff shortage and workload, training/ postgraduate courses, acceptance by doctors, policy and job descriptions, documentation, research; conclusion", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "flag", "issues": ["Uncertain: a fact in this answer could not be confirmed from a reliable source; the subject expert must check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What do you understand by the term Structural Activity Relationship? Discuss with a suitable example, its role in drug design. (2 + 3)', 'Structure-activity relationship (2 marks): SAR is the relationship between the chemical structure of a molecule and its biological (pharmacological) activity. By making small, systematic changes to a lead compound - adding, removing or replacing groups, changing ring size or stereochemistry - and measuring the effect, chemists find which parts are essential for activity (the pharmacophore) and which parts can be modified to change potency, selectivity, absorption, metabolism, duration of action and toxicity. When the relationship is expressed mathematically using physicochemical properties (lipophilicity log P, electronic and steric parameters), it is called QSAR.
Role in drug design with an example (3 marks): SAR is the basis of lead optimisation - it tells the chemist which analogues to make, saving time and cost. The penicillins are a classic example. The 6-aminopenicillanic acid nucleus (a beta-lactam ring fused to a thiazolidine ring) is essential: opening the beta-lactam ring destroys activity, and the free carboxyl group is needed. Modifying the acyl side chain changes the properties: an electron-withdrawing phenoxymethyl group gives acid stability, so phenoxymethylpenicillin can be taken orally; bulky groups next to the amide (methicillin, cloxacillin, flucloxacillin) shield the beta-lactam from staphylococcal penicillinase; adding an amino group (ampicillin) or amino plus hydroxyl (amoxicillin) improves Gram-negative penetration and oral absorption; ureido and carboxy side chains (piperacillin, ticarcillin) give anti-pseudomonal activity. Other examples are beta-blockers (aryloxypropanolamine structure; para-substitution gives beta-1 selectivity, as in atenolol) and the benzodiazepines (electron-withdrawing group at position 7 needed for activity).', null, '[{"point": "SAR: the relationship between the chemical structure of a molecule and its biological activity - identifying the pharmacophore and how changing groups alters potency, selectivity, pharmacokinetics and toxicity (QSAR = quantitative, using physicochemical parameters)", "marks": 2}, {"point": "Role in drug design: lead optimisation - improve potency/ selectivity, oral absorption, stability, duration, reduce toxicity; guides synthesis of analogues", "marks": 1}, {"point": "Example explained: e.g. penicillins - beta-lactam/ thiazolidine nucleus (6-APA) essential; acyl side-chain changes give acid stability (phenoxymethylpenicillin), beta-lactamase resistance (cloxacillin - bulky side chain), broader spectrum (ampicillin/ amoxicillin - amino group; piperacillin - antipseudomonal); or beta-blockers, sulfonamides, benzodiazepines", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'World Health Organization (WHO) recommends two methods of quantification of drug requirements which include the patient morbidity – standard treatment method and the adjusted consumption method. Discuss the scenarios where each method is useful and the advantages and disadvantages of each method. (5)', 'Quantification estimates how much of each medicine is needed for a period, to plan procurement and budgets.
Morbidity (standard treatment) method: the expected number of episodes of each health problem (from morbidity data: attendance figures multiplied by the frequency of each condition) is multiplied by the quantity of medicine needed for one course of treatment according to standard treatment guidelines, then adjusted for losses and safety stock. Useful scenarios: new health facilities or new programmes with no consumption history; when supply has been irregular or consumption records are unreliable; for vertical programmes with clear protocols (TB, HIV, malaria, family planning); and for budgeting or checking whether past consumption was rational. Advantages: based on real health needs and rational treatment; shows over- and under-use; useful to justify budgets. Disadvantages: needs reliable morbidity data and agreed STGs for all common conditions, which are often lacking; complex and time-consuming; assumes prescribers follow STGs, which is rarely the case, so results often differ widely from actual use.
Adjusted consumption method: uses the actual consumption of each medicine in a past period (from stock records, issues or dispensing data), adjusted for stock-out days, losses, expiries, lead time, safety stock and expected changes (new services, population growth, policy changes). Useful scenarios: established facilities and supply systems with steady supply and good inventory records - where it is the most reliable and commonly used method (e.g. annual forecasting at a national medical store). Advantages: simple and quick; uses data already available; reflects what is actually used, so forecasts are usually accurate. Disadvantages: it repeats past irrational prescribing and wastage; it is inaccurate if records are poor or there were long stock-outs; it cannot be used for new medicines, new facilities or new programmes. In practice the two methods are often combined: consumption for routine forecasting and morbidity to check rationality and for new services.', null, '[{"point": "Morbidity method: estimates need from number of episodes of each health problem x standard treatment (STG) quantities; useful for new programmes/ facilities, new services, when consumption data are unreliable or supply was irregular, budgeting and checking rationality, vertical programmes (TB, HIV, malaria)", "marks": 1}, {"point": "Morbidity advantages/ disadvantages: based on real need and rational STGs, can show gaps and justify budgets; but needs reliable morbidity data and STGs for every condition, time-consuming, assumes prescribers follow STGs, often over- or under-estimates", "marks": 1.5}, {"point": "Consumption method: uses past consumption (adjusted for stock-outs, losses, expiry, lead time, safety stock and expected changes); useful for established facilities with steady supply and good records - the most reliable method then", "marks": 1}, {"point": "Consumption advantages/ disadvantages: simple, quick, less data needed, reflects actual use; but perpetuates irrational use, unreliable when records poor or stock-outs frequent, cannot be used for new services/ medicines", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: MSH, MDS-3 Managing Access to Medicines, chapter 20 Quantifying pharmaceutical requirements https://msh.org/resources/mds-3-managing-access-to-medicines-and-health-technologies/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Mr Sonam, a 41year old man is overweight and has both hypertension and diabetes. He smokes 10 cigarettes a day and leads a not-so-active life. He comes to the pharmacy with prescription for following medications:
1. Metformin 1g twice daily
2. Glipizide 10mg twice daily
3. Atenolol 50mg once daily
4. Losartan 25mg once daily
5. Aspirin 75mg OD
6. Atrovastatin 20mg at bed time
7. Omeprazole 20mg OD
8. Amitriptylline 12.5mg at bed time
Some of his Laboratory test results relevant to the case are given below:
1. Fasting blood sugar: 163mg/dl
2. Post-prandial blood sugar: 220mg/dl
3. HbA1C: 8%
4. Total cholesterol: 160mg/dl
5. Serum creatinine: 1.2mg/dl
His blood pressure is 136/85mmHg and his pulse rate is 60bpm.
He was previously on following medications:
1. Metformin 1g twice daily
2. Glipizide 5mg once daily
3. Atenolol 50mg once daily
4. Hydrochlorthiazide 25mg once daily
5. Aspirin 75mg OD
6. Atorvastatin 20mg at bed time
7. Omeprazole 20mg OD
He says that he has been taking his medication regularly and has not missed any dose. He says he understands the importance of lifestyle modification but is too lazy. He is also not able to cut down on his cigarette smoking.

(i) What is diabetes mellitus? Give its clinical manifestations. (2 + 3)
(ii) Discuss the short term and long term complications of diabetes. (5) (10 marks)', '(i) Diabetes mellitus is a group of chronic metabolic disorders characterised by persistent hyperglycaemia resulting from defects in insulin secretion, insulin action or both, with disturbed carbohydrate, fat and protein metabolism. It is diagnosed by fasting plasma glucose ≥126 mg/dL (7.0 mmol/L), 2-hour glucose ≥200 mg/dL in an oral glucose tolerance test, HbA1c ≥6.5%, or a random glucose ≥200 mg/dL with symptoms. Clinical manifestations: the classical triad of polyuria, polydipsia and polyphagia; weight loss (especially type 1); tiredness and weakness; blurred vision; recurrent infections - skin boils, urinary tract infections, genital candidiasis; slow wound healing; tingling or numbness of the feet; in type 2, many patients have no symptoms and are found on screening, often with obesity and acanthosis nigricans; type 1 may present with ketoacidosis (vomiting, abdominal pain, deep breathing, dehydration).
(ii) Short-term (acute) complications: hypoglycaemia from insulin or sulfonylureas (sweating, tremor, confusion, coma); diabetic ketoacidosis, mainly in type 1 (hyperglycaemia, ketosis, metabolic acidosis); hyperosmolar hyperglycaemic state in older type 2 patients (very high glucose, severe dehydration, confusion); and acute infections. Long-term (chronic) complications: microvascular - retinopathy (leading cause of blindness), nephropathy (albuminuria progressing to chronic kidney disease) and neuropathy (peripheral sensory loss, painful neuropathy, autonomic neuropathy - postural hypotension, gastroparesis, erectile dysfunction); macrovascular - coronary heart disease and myocardial infarction, stroke and peripheral arterial disease; combined neuropathy and vascular disease cause diabetic foot ulcers, infection and amputation; also cataract, periodontal disease and increased susceptibility to infections such as TB.', null, '[{"point": "(i) Definition: chronic metabolic disorder with hyperglycaemia from defective insulin secretion, insulin action or both; disturbed carbohydrate, fat and protein metabolism; diagnostic values (FPG ≥126 mg/dL, 2-h/ random ≥200 mg/dL with symptoms, HbA1c ≥6.5%)", "marks": 2}, {"point": "(i) Manifestations: polyuria, polydipsia, polyphagia, weight loss (type 1), fatigue, blurred vision, recurrent infections (skin, UTI, candidiasis), slow wound healing, paraesthesia; type 2 often asymptomatic, acanthosis nigricans", "marks": 3}, {"point": "(ii) Short-term (acute): hypoglycaemia, diabetic ketoacidosis (mainly type 1), hyperosmolar hyperglycaemic state (type 2), infections", "marks": 2}, {"point": "(ii) Long-term: microvascular - retinopathy, nephropathy, neuropathy (incl. foot ulcers, autonomic); macrovascular - coronary heart disease, stroke, peripheral arterial disease; others - diabetic foot/ amputation, cataract, erectile dysfunction, periodontal disease", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ADA Standards of Care in Diabetes 2024 https://diabetesjournals.org/care/issue/47/Supplement_1"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2015-case1', 1, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Mr Sonam, a 41year old man is overweight and has both hypertension and diabetes. He smokes 10 cigarettes a day and leads a not-so-active life. He comes to the pharmacy with prescription for following medications:
1. Metformin 1g twice daily
2. Glipizide 10mg twice daily
3. Atenolol 50mg once daily
4. Losartan 25mg once daily
5. Aspirin 75mg OD
6. Atrovastatin 20mg at bed time
7. Omeprazole 20mg OD
8. Amitriptylline 12.5mg at bed time
Some of his Laboratory test results relevant to the case are given below:
1. Fasting blood sugar: 163mg/dl
2. Post-prandial blood sugar: 220mg/dl
3. HbA1C: 8%
4. Total cholesterol: 160mg/dl
5. Serum creatinine: 1.2mg/dl
His blood pressure is 136/85mmHg and his pulse rate is 60bpm.
He was previously on following medications:
1. Metformin 1g twice daily
2. Glipizide 5mg once daily
3. Atenolol 50mg once daily
4. Hydrochlorthiazide 25mg once daily
5. Aspirin 75mg OD
6. Atorvastatin 20mg at bed time
7. Omeprazole 20mg OD
He says that he has been taking his medication regularly and has not missed any dose. He says he understands the importance of lifestyle modification but is too lazy. He is also not able to cut down on his cigarette smoking.

(iii) Enlist at least five differences between the type 1 and type 2 diabetes. (5)
(iv) Going by the prescription, which type of diabetes do you think the patient is suffering from? Justify. (4)
(v) Is his blood sugar level under control? If not, what is the target level of blood sugar for both fasting and post-prandial that he should be aiming for? (1 + 3) (13 marks)', '(iii) Differences between type 1 and type 2 diabetes: (1) Cause - type 1 is autoimmune destruction of pancreatic beta cells giving absolute insulin deficiency; type 2 is insulin resistance with progressive relative insulin deficiency. (2) Age - type 1 usually begins in childhood or young adulthood; type 2 usually in adults over 30-40 (increasingly younger with obesity). (3) Body build - type 1 patients are usually lean; most type 2 patients are overweight or obese. (4) Onset - type 1 is abrupt with marked symptoms; type 2 is gradual and often asymptomatic. (5) Ketoacidosis - common in type 1; rare in type 2. (6) Treatment - insulin is essential from diagnosis in type 1; type 2 is managed with lifestyle and oral/ injectable non-insulin agents, with insulin later if needed. (7) Markers - islet autoantibodies (GAD, IA-2) present and C-peptide low in type 1; antibodies absent and C-peptide normal or high in type 2. (8) Proportion - type 1 is 5-10% of cases, type 2 90-95%; family history is stronger in type 2.
(iv) Type 2 diabetes. He is a 41-year-old adult who is overweight, inactive, smokes and has hypertension (features of the metabolic syndrome), and his diabetes is being managed with oral agents only - metformin and the sulfonylurea glipizide; sulfonylureas work only when the pancreas can still secrete insulin, and there is no insulin in his prescription, which a type 1 patient would require.
(v) No. His fasting blood sugar (163 mg/dL), post-prandial sugar (220 mg/dL) and HbA1c (8%) are all above target, which is why the glipizide dose has been increased. Targets for most adults (ADA): fasting/ pre-meal capillary glucose 80-130 mg/dL (4.4-7.2 mmol/L), peak post-prandial glucose (1-2 hours after a meal) below 180 mg/dL (10 mmol/L), and HbA1c below 7%; targets may be less strict in elderly patients or those prone to hypoglycaemia.', null, '[{"point": "(iii) Type 1 vs type 2 (any 5): autoimmune beta-cell destruction/ absolute insulin deficiency vs insulin resistance with relative deficiency; usually young onset vs adults (now younger); lean vs obese; abrupt vs gradual onset; ketosis-prone vs rarely ketosis; insulin essential vs lifestyle + oral agents (insulin later); autoantibodies present vs absent; C-peptide low vs normal/ high; strong family history in type 2; 5-10% vs 90-95% of cases", "marks": 5}, {"point": "(iv) Type 2: adult (41), overweight, sedentary, hypertensive; controlled with oral agents (metformin + sulfonylurea, which need functioning beta cells) and no insulin", "marks": 4}, {"point": "(v) No - FBS 163, PPBS 220, HbA1c 8% are all above target", "marks": 1}, {"point": "(v) Targets (ADA): fasting/ pre-prandial capillary glucose 80-130 mg/dL; peak post-prandial (1-2 h) <180 mg/dL; HbA1c <7%", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 13,
    1404, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ADA Standards of Care in Diabetes 2024 https://diabetesjournals.org/care/issue/47/Supplement_1"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2015-case1', 2, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Mr Sonam, a 41year old man is overweight and has both hypertension and diabetes. He smokes 10 cigarettes a day and leads a not-so-active life. He comes to the pharmacy with prescription for following medications:
1. Metformin 1g twice daily
2. Glipizide 10mg twice daily
3. Atenolol 50mg once daily
4. Losartan 25mg once daily
5. Aspirin 75mg OD
6. Atrovastatin 20mg at bed time
7. Omeprazole 20mg OD
8. Amitriptylline 12.5mg at bed time
Some of his Laboratory test results relevant to the case are given below:
1. Fasting blood sugar: 163mg/dl
2. Post-prandial blood sugar: 220mg/dl
3. HbA1C: 8%
4. Total cholesterol: 160mg/dl
5. Serum creatinine: 1.2mg/dl
His blood pressure is 136/85mmHg and his pulse rate is 60bpm.
He was previously on following medications:
1. Metformin 1g twice daily
2. Glipizide 5mg once daily
3. Atenolol 50mg once daily
4. Hydrochlorthiazide 25mg once daily
5. Aspirin 75mg OD
6. Atorvastatin 20mg at bed time
7. Omeprazole 20mg OD
He says that he has been taking his medication regularly and has not missed any dose. He says he understands the importance of lifestyle modification but is too lazy. He is also not able to cut down on his cigarette smoking.

(vi) What pharmacological category does glipizide belong to? What are its general side effects? What should you remind him in the view of increase in its dose during the visit? (1 + 2 + 2)
(vii) What is the maximum daily dose of metformin in adults? Give its contraindications? (1 + 3) (9 marks)', '(vi) Glipizide is a second-generation sulfonylurea (insulin secretagogue). It binds the sulfonylurea receptor on pancreatic beta cells and closes ATP-sensitive potassium channels; the cell depolarises, calcium enters and insulin is released. General side effects: hypoglycaemia (the most important), weight gain, nausea, diarrhoea and abdominal discomfort, skin rash and photosensitivity, and rarely blood disorders, cholestatic jaundice and hyponatraemia; a disulfiram-like flushing with alcohol is occasionally seen. Reminders because the dose has been increased from 5 mg once daily to 10 mg twice daily: the risk of hypoglycaemia is higher - learn its warning signs (sweating, shaking, hunger, palpitations, confusion) and, if they occur, take 15-20 g of fast-acting sugar (glucose, sugar in water, juice) and then a starchy snack; take glipizide about 30 minutes before meals and never skip or delay meals after taking it; be careful with alcohol, unusual exercise and driving; check blood glucose at home if possible; note that atenolol can mask the fast heartbeat and tremor of hypoglycaemia (sweating remains).
(vii) The maximum daily dose of metformin in adults is about 2.5-3 g a day in divided doses with meals (2 g a day gives most of the benefit; 2 g for extended-release in many labels). Contraindications: severe renal impairment (eGFR below 30 mL/min/1.73 m²; reduce the dose below 45); acute or unstable conditions causing tissue hypoxia or lactic acidosis - acute or decompensated heart failure, shock, sepsis, respiratory failure, recent myocardial infarction; significant hepatic impairment; alcohol abuse or acute intoxication; severe dehydration; diabetic ketoacidosis; it must be withheld around iodinated contrast studies and major surgery; and known hypersensitivity.', null, '[{"point": "(vi) Second-generation sulfonylurea (insulin secretagogue; closes K-ATP channels of beta cells)", "marks": 1}, {"point": "(vi) Side effects: hypoglycaemia (main), weight gain, GI upset (nausea, diarrhoea), skin rash/ photosensitivity, rarely blood dyscrasias, cholestatic jaundice, hyponatraemia; disulfiram-like reaction with alcohol (rare)", "marks": 2}, {"point": "(vi) Reminders: higher dose = higher hypoglycaemia risk - recognise symptoms (sweating, tremor, hunger, confusion) and treat with 15-20 g fast sugar, then a snack; take 30 min before meals and never skip meals; care with alcohol, exercise, driving; self-monitor glucose; atenolol can mask warning signs", "marks": 2}, {"point": "(vii) Maximum about 2.5-3 g daily in divided doses with meals (2 g usual effective)", "marks": 1}, {"point": "(vii) Contraindications: severe renal impairment (eGFR <30; review dose <45), conditions causing hypoxia or lactic acidosis - acute heart failure, shock, sepsis, respiratory failure, recent MI; hepatic impairment; alcohol abuse; dehydration; diabetic ketoacidosis; iodinated contrast/ major surgery (withhold); hypersensitivity", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ADA Standards of Care in Diabetes 2024 https://diabetesjournals.org/care/issue/47/Supplement_1"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2015-case1', 3, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Mr Sonam, a 41year old man is overweight and has both hypertension and diabetes. He smokes 10 cigarettes a day and leads a not-so-active life. He comes to the pharmacy with prescription for following medications:
1. Metformin 1g twice daily
2. Glipizide 10mg twice daily
3. Atenolol 50mg once daily
4. Losartan 25mg once daily
5. Aspirin 75mg OD
6. Atrovastatin 20mg at bed time
7. Omeprazole 20mg OD
8. Amitriptylline 12.5mg at bed time
Some of his Laboratory test results relevant to the case are given below:
1. Fasting blood sugar: 163mg/dl
2. Post-prandial blood sugar: 220mg/dl
3. HbA1C: 8%
4. Total cholesterol: 160mg/dl
5. Serum creatinine: 1.2mg/dl
His blood pressure is 136/85mmHg and his pulse rate is 60bpm.
He was previously on following medications:
1. Metformin 1g twice daily
2. Glipizide 5mg once daily
3. Atenolol 50mg once daily
4. Hydrochlorthiazide 25mg once daily
5. Aspirin 75mg OD
6. Atorvastatin 20mg at bed time
7. Omeprazole 20mg OD
He says that he has been taking his medication regularly and has not missed any dose. He says he understands the importance of lifestyle modification but is too lazy. He is also not able to cut down on his cigarette smoking.

(viii) What are the other options of pharmacological treatment available for the patient? Discuss at least 2 pharmacological categories of antidiabetic drugs other than biguanide and sulfonylurea. (Your discussion should cover mechanism of action and their status in management of diabetes). (5)
(ix) Despite adequate control of his blood pressure, hydrochlorothiazide is replaced with losartan. Discuss the possible reasons. (3) (8 marks)', '(viii) Other options: (1) SGLT2 inhibitors - empagliflozin, dapagliflozin, canagliflozin. They block the sodium-glucose co-transporter 2 in the proximal renal tubule, so glucose is lost in the urine (lower HbA1c by about 0.5-1%, with weight loss and a small fall in BP). They reduce cardiovascular events, heart failure admissions and progression of kidney disease, so current guidelines recommend them early for patients with established cardiovascular disease, heart failure or CKD, independent of HbA1c. Side effects: genital fungal infections, volume depletion, rare euglycaemic ketoacidosis. (2) DPP-4 inhibitors - sitagliptin, vildagliptin, linagliptin. They inhibit the enzyme that breaks down incretins (GLP-1, GIP), so glucose-dependent insulin release increases and glucagon falls. Oral, weight-neutral and low risk of hypoglycaemia; modest effect (HbA1c -0.5-0.8%); add-on second-line agent. (3) GLP-1 receptor agonists - liraglutide, dulaglutide, semaglutide (injections, oral semaglutide). They stimulate insulin release, suppress glucagon, slow gastric emptying and reduce appetite, giving weight loss and proven cardiovascular benefit; recommended for patients with ASCVD or obesity; nausea is common; cost limits use. (4) Thiazolidinediones - pioglitazone; PPAR-gamma agonist that improves insulin sensitivity; causes fluid retention, weight gain, fractures; avoided in heart failure. (5) Alpha-glucosidase inhibitors (acarbose) delay carbohydrate digestion (post-prandial control, flatulence); meglitinides (repaglinide) are short-acting secretagogues. (6) Insulin (basal insulin added to oral agents) when HbA1c remains high despite combination oral therapy or with symptomatic hyperglycaemia - Mr Sonam may need this if lifestyle and adherence do not improve.
(ix) Possible reasons for replacing hydrochlorothiazide with losartan: (1) renal protection - ACE inhibitors and ARBs reduce intraglomerular pressure and albuminuria and slow diabetic nephropathy, so they are the preferred antihypertensives in diabetes (especially with albuminuria); (2) metabolic effects of thiazides - hydrochlorothiazide 25 mg can raise blood glucose (insulin resistance, hypokalaemia reducing insulin release), cholesterol, triglycerides and uric acid; his glucose control has worsened, so a metabolically neutral drug is better; (3) hypokalaemia or other adverse effects (gout, sexual dysfunction) may have occurred. The prescriber has kept atenolol, so BP stays controlled with an ARB in place of the thiazide.', null, '[{"point": "(viii) Two or more classes with mechanism and place: e.g. SGLT2 inhibitors (empagliflozin, dapagliflozin - block renal glucose reabsorption; cardio-renal benefit, preferred with CVD/ CKD/ HF); DPP-4 inhibitors (sitagliptin, vildagliptin - raise incretins, weight neutral, low hypoglycaemia); GLP-1 receptor agonists (liraglutide, semaglutide - injection, weight loss, CV benefit); thiazolidinediones (pioglitazone - PPAR-gamma, insulin sensitiser; oedema, HF); alpha-glucosidase inhibitors (acarbose); meglitinides; insulin (basal) when HbA1c high on oral agents", "marks": 5}, {"point": "(ix) Reasons: ARB protects kidneys (reduces albuminuria/ progression of diabetic nephropathy) - preferred antihypertensive in diabetes; thiazides worsen glucose control (raise blood glucose, insulin resistance), raise lipids and uric acid, cause hypokalaemia; hydrochlorothiazide 25 mg + rising sugar - switch to a metabolically neutral drug", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ADA Standards of Care in Diabetes 2024 https://diabetesjournals.org/care/issue/47/Supplement_1"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2015-case1', 4, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
Mr Sonam, a 41year old man is overweight and has both hypertension and diabetes. He smokes 10 cigarettes a day and leads a not-so-active life. He comes to the pharmacy with prescription for following medications:
1. Metformin 1g twice daily
2. Glipizide 10mg twice daily
3. Atenolol 50mg once daily
4. Losartan 25mg once daily
5. Aspirin 75mg OD
6. Atrovastatin 20mg at bed time
7. Omeprazole 20mg OD
8. Amitriptylline 12.5mg at bed time
Some of his Laboratory test results relevant to the case are given below:
1. Fasting blood sugar: 163mg/dl
2. Post-prandial blood sugar: 220mg/dl
3. HbA1C: 8%
4. Total cholesterol: 160mg/dl
5. Serum creatinine: 1.2mg/dl
His blood pressure is 136/85mmHg and his pulse rate is 60bpm.
He was previously on following medications:
1. Metformin 1g twice daily
2. Glipizide 5mg once daily
3. Atenolol 50mg once daily
4. Hydrochlorthiazide 25mg once daily
5. Aspirin 75mg OD
6. Atorvastatin 20mg at bed time
7. Omeprazole 20mg OD
He says that he has been taking his medication regularly and has not missed any dose. He says he understands the importance of lifestyle modification but is too lazy. He is also not able to cut down on his cigarette smoking.

(x) What are the advantages of daily low dose aspirin and statin in patients with diabetes and hypertension? State the possible reasons the patient has been put on amitriptylline. (5)
(xi) Going by the laboratory test result do you think the patient has had long term issue of uncontrolled blood sugar? Enlist the strategies to promote medication adherence in patients with diabetes. (1+4) (10 marks)', '(x) Statin: atorvastatin inhibits HMG-CoA reductase, lowering LDL cholesterol, stabilising atherosclerotic plaques and reducing inflammation. In diabetes - a cardiovascular ''risk equivalent'' - statins reduce myocardial infarction, stroke and cardiovascular death regardless of the baseline cholesterol, so guidelines recommend at least a moderate-intensity statin for all diabetics aged 40-75 (high intensity with additional risk factors such as his hypertension and smoking); his total cholesterol of 160 mg/dL is not a reason to stop it. Aspirin: low-dose aspirin irreversibly inhibits platelet COX-1 and thromboxane A2, reducing arterial thrombosis. It is clearly beneficial in secondary prevention (after MI, stroke, PCI); for primary prevention it may be considered in diabetics at high cardiovascular risk (he has diabetes, hypertension, smoking and obesity) when bleeding risk is low; omeprazole is given for gastric protection. Amitriptyline 12.5 mg at bedtime is a low dose typical of treatment of painful diabetic peripheral neuropathy (burning, tingling feet - neuropathic pain); it could also be for sleep disturbance or tension headache, but not for depression at this dose.
(xi) Yes. HbA1c of 8% shows that his average blood glucose over the previous 2-3 months has been about 180-185 mg/dL; HbA1c reflects long-term control, so his diabetes has been poorly controlled for months, not just on the day of testing - despite his claim that he never misses a dose. Strategies to promote adherence: educate the patient (and family) about diabetes, complications and how each medicine works; simplify the regimen (fewest doses, once-daily or fixed-dose combinations such as metformin + sulfonylurea); link doses to daily routines, use pill organisers, phone alarms and calendars; manage side effects (e.g. metformin with meals or extended release) and costs; encourage home glucose monitoring and show progress (HbA1c, weight); regular follow-up, refill monitoring and pill counts; motivational interviewing and agreed goals; written instructions; involve family and community health workers; and continuity of care with the same provider and pharmacist counselling.', null, '[{"point": "(x) Statin: lowers LDL, stabilises plaque, reduces MI/ stroke/ CV death - recommended for all diabetics aged 40-75 regardless of baseline cholesterol (moderate-high intensity), even with total cholesterol 160", "marks": 2}, {"point": "(x) Aspirin: inhibits platelet thromboxane A2 - reduces MI and stroke in secondary prevention; in primary prevention only for high CV risk (diabetes + smoking + hypertension) after weighing bleeding risk; omeprazole for GI protection", "marks": 1.5}, {"point": "(x) Amitriptyline 12.5 mg at night: low dose for painful diabetic peripheral neuropathy (neuropathic pain); possibly sleep or tension headache/ low mood", "marks": 1.5}, {"point": "(xi) Yes - HbA1c 8% reflects average glucose (~183 mg/dL) over the past 2-3 months, so poor control is longstanding", "marks": 1}, {"point": "(xi) Strategies: education about disease and drugs, simple regimens (once daily, fixed-dose combinations), pill boxes/ reminders/ phone alarms, involve family, address side effects and cost, self-monitoring of glucose, regular follow-up and refill checks, motivational interviewing, written plans, pharmacist counselling", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ADA Standards of Care in Diabetes 2024 https://diabetesjournals.org/care/issue/47/Supplement_1"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2015-case1', 5, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Ms. Pema, a 62 year old woman presented to the emergency department following haematemesis and melaena. She suffered no pain. She had non-ST-elevated myocardial infarction (NSTEMI), for which she had undergone percutaneous coronary intervention in India (after referral) 4 months ago. She stopped smoking 2 years previously, drinks alcohol in moderation and is not obese. He has been on following medications:
1. Aspirin 75mg once daily
2. Clopidogrel 75mg once daily
3. Enalapril 5mg after dinner
4. Atorvastatin 20mg daily
5. Bisoprolol 5mg daily
6. Isorbide dinitrate 5mg (sublingual) three times daily
On investigation her haemoglobin was found to be 7g/dl. Her blood pressure was 95/60mmHg with a heart rate of 115bpm and respiratory rate of 20bpm. Her serum creatinine was 1.1mg/dl. Serum sodium and potassium was 140mmol/L and 4.3mmol/L, respectively. Endoscopy revealed an actively bleeding gastric ulcer.

(i) What immediate treatment should Pema receive? (2)
(ii) Do you think the patient’s conditions warrant stopping any of the drugs she is on? If so which are the likely drugs to be stopped? (1 + 2)
(iii) Describe the causes of peptic ulcer disease (PUD)? How is dyspepsia different from PUD? (3 + 2) (10 marks)', '(i) Immediate treatment: she is in haemorrhagic shock (BP 95/60, HR 115, Hb 7 g/dL). Resuscitate first - airway, breathing, two large-bore IV cannulae, crystalloid fluids, cross-match and transfuse packed red cells (target Hb about 8 g/dL, higher with recent coronary disease), oxygen and monitoring; endoscopic haemostasis of the bleeding ulcer (adrenaline injection plus thermal coagulation or clips); and a high-dose IV proton pump inhibitor after endoscopy (e.g. omeprazole/ pantoprazole 80 mg bolus then 8 mg/hour infusion, or 40 mg IV twice daily, for 72 hours) followed by oral PPI. Test for H. pylori.
(ii) Yes, because the bleeding is active and life-threatening. Clopidogrel and aspirin should be withheld temporarily, but because she had a coronary stent only 4 months ago, the decision must be made with the cardiologist: usually aspirin is restarted as soon as haemostasis is secure (within 1-3 days) and clopidogrel resumed soon after, since stopping both carries a high risk of stent thrombosis. Enalapril, bisoprolol and isosorbide dinitrate should be withheld while she is hypotensive and shocked (they lower BP and bisoprolol blunts the compensatory tachycardia), and restarted when she is stable. Atorvastatin can be continued.
(iii) Causes of peptic ulcer disease: Helicobacter pylori infection (the commonest cause worldwide); NSAIDs including low-dose aspirin, with higher risk when combined with clopidogrel, anticoagulants, corticosteroids or SSRIs; smoking and heavy alcohol use; stress ulcers in critical illness (burns, head injury, ICU); hypersecretory states such as Zollinger-Ellison syndrome (gastrinoma); and rarely malignancy, Crohn''s disease or viral infections. Older age and a previous ulcer raise the risk. Dyspepsia vs PUD: dyspepsia is a symptom complex - upper abdominal pain or burning, bloating, fullness and early satiety - with many causes, most often functional dyspepsia, but also GERD, peptic ulcer, drugs and gastric cancer. PUD is a specific structural lesion: a break in the mucosa of the stomach or duodenum that extends through the muscularis mucosae, seen at endoscopy. PUD is one cause of dyspepsia, but ulcers - especially NSAID/ aspirin ulcers, as in Pema - may be painless and present first with bleeding or perforation.', null, '[{"point": "(i) Resuscitation (ABC, two large-bore IV lines, crystalloids, blood transfusion for Hb 7 with shock), endoscopic haemostasis (injection + thermal/ clips), high-dose IV PPI (e.g. pantoprazole/ omeprazole 80 mg bolus then infusion or 40 mg twice daily) for 72 h", "marks": 2}, {"point": "(ii) Yes - active life-threatening bleeding", "marks": 1}, {"point": "(ii) Temporarily withhold clopidogrel (and aspirin decided with cardiologist - usually aspirin restarted as soon as haemostasis secured, within 1-3 days, because of recent stent); withhold enalapril and bisoprolol and isosorbide dinitrate while hypotensive/ shocked", "marks": 2}, {"point": "(iii) Causes: H. pylori infection, NSAIDs and aspirin (also with clopidogrel, steroids, SSRIs, anticoagulants), smoking, alcohol, stress ulcers (critical illness), Zollinger-Ellison syndrome, rarely malignancy/ Crohn''s; risk factors - age, previous ulcer", "marks": 3}, {"point": "(iii) Dyspepsia is a symptom complex (epigastric pain, burning, fullness, early satiety) with many causes (functional, GERD, ulcer, drugs, cancer); PUD is a defined mucosal break (≥5 mm, through muscularis mucosae) in the stomach or duodenum seen on endoscopy - one cause of dyspepsia, may be painless and present with bleeding", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Maastricht VI/ Florence consensus report on Helicobacter pylori management (2022) https://gut.bmj.com/content/71/9/1724"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2015-case2', 1, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Ms. Pema, a 62 year old woman presented to the emergency department following haematemesis and melaena. She suffered no pain. She had non-ST-elevated myocardial infarction (NSTEMI), for which she had undergone percutaneous coronary intervention in India (after referral) 4 months ago. She stopped smoking 2 years previously, drinks alcohol in moderation and is not obese. He has been on following medications:
1. Aspirin 75mg once daily
2. Clopidogrel 75mg once daily
3. Enalapril 5mg after dinner
4. Atorvastatin 20mg daily
5. Bisoprolol 5mg daily
6. Isorbide dinitrate 5mg (sublingual) three times daily
On investigation her haemoglobin was found to be 7g/dl. Her blood pressure was 95/60mmHg with a heart rate of 115bpm and respiratory rate of 20bpm. Her serum creatinine was 1.1mg/dl. Serum sodium and potassium was 140mmol/L and 4.3mmol/L, respectively. Endoscopy revealed an actively bleeding gastric ulcer.

(iv) Which medicines in Pema’s prescription must have contributed to PUD for Pema? What do you think she should have been receiving for prophylaxis of PUD along with the medications for management of NSTEMI? (2 + 3)
(v) During the endoscopy a biopsy was taken. What purpose do you think the biopsy report will serve in treating her condition? (3) (8 marks)', '(iv) Aspirin and clopidogrel (dual antiplatelet therapy after PCI) are the medicines that contributed. Aspirin inhibits COX-1 in the gastric mucosa, reducing the prostaglandins that maintain mucus, bicarbonate secretion and blood flow, and it also has a direct topical irritant effect; clopidogrel does not cause ulcers directly but impairs platelet aggregation and the healing of small erosions, so combined with aspirin it greatly increases the risk of ulcer bleeding. Prophylaxis: she should have been given a proton pump inhibitor with the dual antiplatelet therapy - e.g. pantoprazole 40 mg or omeprazole 20 mg once daily - since guidelines recommend a PPI for patients on DAPT, particularly those over 60 or with other risk factors (previous ulcer or bleeding, anticoagulants, steroids, NSAIDs, H. pylori). Pantoprazole (or rabeprazole) is often preferred because omeprazole and esomeprazole inhibit CYP2C19, which activates clopidogrel; H2 antagonists are less effective. Testing for and eradicating H. pylori before long-term antiplatelet therapy also reduces risk.
(v) The biopsy will: (1) detect Helicobacter pylori (by rapid urease test or histology), so eradication therapy can be given if positive - this greatly reduces ulcer recurrence and rebleeding; (2) exclude gastric cancer, because a malignant ulcer can look like a benign one and all gastric ulcers should be biopsied (and the ulcer checked for healing at repeat endoscopy); (3) identify rarer causes such as lymphoma, Crohn''s disease or CMV infection; and (4) where culture is done, give antibiotic sensitivity to guide the eradication regimen.', null, '[{"point": "(iv) Aspirin (COX-1 inhibition reduces protective prostaglandins + antiplatelet) and clopidogrel (impairs platelet aggregation, delays healing of erosions, adds bleeding risk) - dual antiplatelet therapy", "marks": 2}, {"point": "(iv) A proton pump inhibitor (e.g. omeprazole/ pantoprazole 20-40 mg daily) is recommended with DAPT, especially age >60, history of ulcer/ bleeding, anticoagulant/ steroid use; pantoprazole preferred over omeprazole/ esomeprazole to avoid CYP2C19 interaction with clopidogrel; H2 blockers are less effective; test and treat H. pylori", "marks": 3}, {"point": "(v) Biopsy: detect H. pylori (rapid urease test/ histology) to guide eradication; exclude gastric malignancy (all gastric ulcers biopsied); identify other causes (e.g. lymphoma, Crohn''s, CMV); may guide antibiotic choice (culture/ sensitivity)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Maastricht VI/ Florence consensus report on Helicobacter pylori management (2022) https://gut.bmj.com/content/71/9/1724"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2015-case2', 2, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Ms. Pema, a 62 year old woman presented to the emergency department following haematemesis and melaena. She suffered no pain. She had non-ST-elevated myocardial infarction (NSTEMI), for which she had undergone percutaneous coronary intervention in India (after referral) 4 months ago. She stopped smoking 2 years previously, drinks alcohol in moderation and is not obese. He has been on following medications:
1. Aspirin 75mg once daily
2. Clopidogrel 75mg once daily
3. Enalapril 5mg after dinner
4. Atorvastatin 20mg daily
5. Bisoprolol 5mg daily
6. Isorbide dinitrate 5mg (sublingual) three times daily
On investigation her haemoglobin was found to be 7g/dl. Her blood pressure was 95/60mmHg with a heart rate of 115bpm and respiratory rate of 20bpm. Her serum creatinine was 1.1mg/dl. Serum sodium and potassium was 140mmol/L and 4.3mmol/L, respectively. Endoscopy revealed an actively bleeding gastric ulcer.

(vi) Discus the current approach for treatment of peptic ulcer disease. (5)
(vii) What is the role of Helicobacter pylori in PUDs? Describe the WHO regimes for eradication of H. Pylori infection. (2 + 3) (10 marks)', '(vi) Current approach to PUD: (1) Find and treat the cause - test for H. pylori (urea breath test, stool antigen, or biopsy at endoscopy) and give eradication therapy if positive; stop NSAIDs and aspirin if possible, or, if they are essential (as with antiplatelets after a stent), continue with a PPI; advise stopping smoking and limiting alcohol. (2) Heal the ulcer with acid suppression - a proton pump inhibitor once daily (e.g. omeprazole 20-40 mg) for 4 weeks for duodenal ulcers and 8 weeks for gastric ulcers; H2-receptor antagonists are a less effective alternative. (3) Manage complications - bleeding needs resuscitation, endoscopic haemostasis and high-dose IV PPI; perforation, obstruction or uncontrollable bleeding may need surgery or interventional radiology. (4) Follow-up - confirm H. pylori eradication at least 4 weeks after antibiotics (and 2 weeks off PPI) by urea breath or stool antigen test; repeat endoscopy for gastric ulcers to confirm healing and exclude malignancy; long-term PPI for patients who must continue antiplatelets, anticoagulants or NSAIDs.
(vii) Role of H. pylori: it is a Gram-negative, spiral, flagellated bacterium that lives under the gastric mucus layer; its urease makes ammonia to neutralise acid, and its toxins (CagA, VacA) and the host inflammatory response cause chronic gastritis. Antral gastritis increases gastrin and acid secretion, leading to duodenal ulcers; pangastritis weakens the mucosa, leading to gastric ulcers. It is found in most duodenal ulcers and many gastric ulcers not due to NSAIDs; eradication heals ulcers and dramatically reduces recurrence and rebleeding. It is also a cause of gastric adenocarcinoma and MALT lymphoma. Eradication regimens (WHO/ international guidance; follow the national standard treatment guideline): first-line triple therapy - a PPI (e.g. omeprazole 20 mg) + amoxicillin 1 g + clarithromycin 500 mg, all twice daily, for 7-14 days (14 days now preferred); in penicillin allergy, metronidazole 400-500 mg twice daily replaces amoxicillin; where clarithromycin resistance is high (>15%) or after failure, bismuth quadruple therapy - PPI twice daily + bismuth subcitrate + tetracycline 500 mg four times daily + metronidazole for 10-14 days; levofloxacin-based triple therapy as rescue.', null, '[{"point": "(vi) Identify and remove the cause: test for H. pylori and eradicate if positive; stop NSAIDs (or use lowest dose/ COX-2 + PPI if essential); stop smoking, reduce alcohol", "marks": 2}, {"point": "(vi) Acid suppression: PPI for 4 weeks (duodenal) to 8 weeks (gastric) - e.g. omeprazole 20-40 mg daily; H2 antagonists alternative; continue PPI if antiplatelets must continue; complicated ulcers - endoscopic therapy, IV PPI, surgery for perforation/ uncontrolled bleeding; confirm eradication (urea breath/ stool antigen test) and healing of gastric ulcers by repeat endoscopy", "marks": 3}, {"point": "(vii) Role: Gram-negative spiral bacterium (urease, ammonia, cytotoxins) causing chronic gastritis, increased acid (duodenal ulcer) or weakened mucosa (gastric ulcer); present in most duodenal and many gastric ulcers; eradication heals ulcers and prevents recurrence; also linked with gastric cancer and MALT lymphoma", "marks": 2}, {"point": "(vii) Regimens: triple therapy - PPI + amoxicillin 1 g + clarithromycin 500 mg twice daily (or metronidazole 400-500 mg in penicillin allergy) for 7-14 days (14 days now preferred); bismuth quadruple therapy (PPI + bismuth + tetracycline + metronidazole) 10-14 days where clarithromycin resistance high; follow national STG", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Maastricht VI/ Florence consensus report on Helicobacter pylori management (2022) https://gut.bmj.com/content/71/9/1724"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2015-case2', 3, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Ms. Pema, a 62 year old woman presented to the emergency department following haematemesis and melaena. She suffered no pain. She had non-ST-elevated myocardial infarction (NSTEMI), for which she had undergone percutaneous coronary intervention in India (after referral) 4 months ago. She stopped smoking 2 years previously, drinks alcohol in moderation and is not obese. He has been on following medications:
1. Aspirin 75mg once daily
2. Clopidogrel 75mg once daily
3. Enalapril 5mg after dinner
4. Atorvastatin 20mg daily
5. Bisoprolol 5mg daily
6. Isorbide dinitrate 5mg (sublingual) three times daily
On investigation her haemoglobin was found to be 7g/dl. Her blood pressure was 95/60mmHg with a heart rate of 115bpm and respiratory rate of 20bpm. Her serum creatinine was 1.1mg/dl. Serum sodium and potassium was 140mmol/L and 4.3mmol/L, respectively. Endoscopy revealed an actively bleeding gastric ulcer.

(viii) To what pharmacological category does omeprazole belong? Give its mechanism of action and the recommended dose and duration for both treatment and prophylaxis of PUD. (1 + 4)
(ix) Do antacids have a role in treatment of PUD? Justify. (3)
(x) Do you think the use of dual antiplatelet therapy is appropriate? If so, provide justifications supporting your statement? (1 + 3) (12 marks)', '(viii) Omeprazole is a proton pump inhibitor (a substituted benzimidazole). Mechanism: it is a weak-base prodrug absorbed from the small intestine that concentrates in the acidic secretory canaliculi of gastric parietal cells, where it is converted to an active sulfenamide; this binds covalently and irreversibly to the H+/K+-ATPase (proton pump), the final step of acid secretion, so both basal and stimulated acid secretion are suppressed. Because it acts on active pumps, it is taken 30-60 minutes before breakfast, and its effect lasts until new pumps are made (1-2 days) despite a short plasma half-life. Doses: treatment of benign gastric or duodenal ulcer - 20 mg once daily (40 mg in severe cases) for 4 weeks for duodenal ulcer and 8 weeks for gastric ulcer; in H. pylori eradication 20 mg twice daily with the antibiotics, for 7-14 days; prophylaxis of NSAID- or antiplatelet-associated ulcers - 20 mg once daily, continued for as long as the patient remains on the risk medicine; after a major bleed, high-dose IV therapy for 72 hours first.
(ix) Antacids have only a limited role. They neutralise gastric acid already secreted and give rapid symptomatic relief of pain and dyspepsia, but their action lasts only 1-3 hours; healing ulcers would need large, frequent doses (7 or more times a day) that cause side effects (diarrhoea with magnesium salts, constipation with aluminium, sodium load, milk-alkali syndrome with calcium) and interactions (they reduce absorption of iron, tetracyclines, fluoroquinolones and others). PPIs and H2 blockers heal ulcers much more effectively and conveniently, so antacids are used only as an adjunct for occasional symptom relief, not as treatment.
(x) Yes, dual antiplatelet therapy was appropriate before the bleed. After NSTEMI treated with PCI and stenting, guidelines recommend aspirin plus a P2Y12 inhibitor (clopidogrel, ticagrelor or prasugrel) for 12 months, unless bleeding risk is high (then 1-6 months). Justification: the CURE and PCI-CURE trials showed that adding clopidogrel to aspirin reduces cardiovascular death, MI and stroke after acute coronary syndromes; DAPT prevents stent thrombosis, which is most likely in the first months - she is only 4 months after PCI. The problem was the missing PPI gastroprotection. Now, after the bleed is controlled, DAPT should be resumed with a PPI after discussion with the cardiologist, who may shorten DAPT duration because of her high bleeding risk.', null, '[{"point": "(viii) Proton pump inhibitor (substituted benzimidazole)", "marks": 1}, {"point": "(viii) Mechanism: prodrug activated in acid of parietal cell canaliculus to sulfenamide that binds covalently and irreversibly to H+/K+-ATPase (final step of acid secretion); take 30-60 min before breakfast; effect lasts until new pumps made", "marks": 2}, {"point": "(viii) Doses: treatment 20 mg (up to 40 mg) once daily for 4 weeks (duodenal) or 8 weeks (gastric); H. pylori regimen 20 mg twice daily; prophylaxis (NSAID/ antiplatelet users) 20 mg once daily for as long as the risk continues", "marks": 2}, {"point": "(ix) Limited role: neutralise acid and relieve symptoms quickly, but short action, frequent large doses needed to heal ulcers, inferior to PPIs/ H2 blockers; interactions (bind iron, tetracyclines, quinolones), side effects (diarrhoea Mg, constipation Al), sodium load; used only for symptom relief", "marks": 3}, {"point": "(x) Yes, appropriate (before the bleed): after NSTEMI treated with PCI/ stent, DAPT (aspirin + P2Y12 inhibitor) is recommended for 12 months (shorter, 1-6 months, if high bleeding risk) to prevent stent thrombosis and recurrent MI", "marks": 1}, {"point": "(x) Justification: reduces stent thrombosis, MI and cardiovascular death (CURE/ PCI-CURE evidence); she is only 4 months after PCI; should be continued with PPI cover; after bleeding control, resume with cardiologist, consider shortening DAPT", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Maastricht VI/ Florence consensus report on Helicobacter pylori management (2022) https://gut.bmj.com/content/71/9/1724"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2015-case2', 4, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Ms. Pema, a 62 year old woman presented to the emergency department following haematemesis and melaena. She suffered no pain. She had non-ST-elevated myocardial infarction (NSTEMI), for which she had undergone percutaneous coronary intervention in India (after referral) 4 months ago. She stopped smoking 2 years previously, drinks alcohol in moderation and is not obese. He has been on following medications:
1. Aspirin 75mg once daily
2. Clopidogrel 75mg once daily
3. Enalapril 5mg after dinner
4. Atorvastatin 20mg daily
5. Bisoprolol 5mg daily
6. Isorbide dinitrate 5mg (sublingual) three times daily
On investigation her haemoglobin was found to be 7g/dl. Her blood pressure was 95/60mmHg with a heart rate of 115bpm and respiratory rate of 20bpm. Her serum creatinine was 1.1mg/dl. Serum sodium and potassium was 140mmol/L and 4.3mmol/L, respectively. Endoscopy revealed an actively bleeding gastric ulcer.

(xi) Discuss options of pharmacological treatment to correct her anaemia? (5)
(xii) Describe Pema’s educational needs in terms of her medicines. (5) (10 marks)', '(xi) Correcting her anaemia: (1) Acute - she has active bleeding, shock and coronary artery disease, so packed red cell transfusion is needed now (each unit raises Hb by about 1 g/dL); a threshold of about 8 g/dL is reasonable with cardiovascular disease, avoiding over-transfusion. (2) After the bleeding is controlled - iron replacement for the iron lost: oral ferrous sulphate 200 mg (65 mg elemental iron) once daily, or on alternate days to improve absorption and tolerance, taken on an empty stomach or with food if GI upset, with vitamin C/ orange juice; continue for about 3 months after the haemoglobin normalises to refill stores. Note that PPIs reduce non-haem iron absorption. Intravenous iron (iron sucrose, ferric carboxymaltose) is used if oral iron is not tolerated, absorption is poor, or faster correction is needed. (3) Check ferritin, iron studies, vitamin B12 and folate, and treat deficiencies; monitor Hb after 2-4 weeks (expected rise about 2 g/dL in 3-4 weeks). Erythropoiesis-stimulating agents are not indicated.
(xii) Educational needs: (1) Antiplatelets (aspirin, clopidogrel) - why she needs them (to keep the coronary stent open and prevent another heart attack), never to stop them on her own, how long to continue as the cardiologist advises; recognise bleeding (black tarry stools, vomiting blood or ''coffee grounds'', dizziness, unusual bruising) and seek help at once. (2) PPI - take every day, 30-60 minutes before breakfast, for as long as she is on antiplatelets; it protects the stomach. (3) Avoid NSAIDs (ibuprofen, diclofenac) and OTC painkillers or herbal products without advice - use paracetamol for pain; limit alcohol. (4) If H. pylori is positive - take the full eradication course twice daily, expect metallic taste/ diarrhoea, and attend the test of cure. (5) Iron - side effects (constipation, nausea, black stools), take apart from antacids/ tea and as directed. (6) Isosorbide dinitrate sublingual - how to use for chest pain, sit down, repeat after 5 minutes up to 3 times, call for help if pain persists; headache and dizziness are common; enalapril, bisoprolol and atorvastatin - purpose and regular use, postural dizziness, report muscle pain. (7) Keep an updated list of her medicines, carry it to every visit, attend follow-up and blood tests.', null, '[{"point": "(xi) Acute: packed red cell transfusion (Hb 7 with active bleeding, shock and coronary disease - restrictive threshold about 7-8 g/dL, higher with ischaemia)", "marks": 2}, {"point": "(xi) After stabilisation: iron replacement - oral ferrous sulphate 200 mg (65 mg elemental iron) once daily or alternate days, continue 3 months after Hb normal; IV iron (iron sucrose/ ferric carboxymaltose) if oral not tolerated, malabsorption or rapid correction needed; vitamin C aids absorption; check ferritin, B12/ folate; monitor Hb at 2-4 weeks", "marks": 3}, {"point": "(xii) Antiplatelets: purpose (prevent stent thrombosis), do not stop without cardiologist advice, duration; report black stools, vomiting blood, bruising; avoid NSAIDs/ OTC painkillers - use paracetamol; PPI daily before breakfast with DAPT", "marks": 2.5}, {"point": "(xii) Other medicines: H. pylori regimen completion if prescribed; iron - side effects, black stools, take apart from PPI/ antacids; sublingual nitrate use for chest pain and side effects (headache, dizziness - sit down); bisoprolol/ enalapril/ statin purpose and adherence; limit alcohol; carry medicine list; follow-up", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Maastricht VI/ Florence consensus report on Helicobacter pylori management (2022) https://gut.bmj.com/content/71/9/1724"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Pharmacy", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2015-case2', 5, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Tendinitis and tendon rupture (especially of the Achilles tendon) is a recognised adverse effect of which class of antibiotics?', null, 'Fluoroquinolones (ciprofloxacin, levofloxacin) can cause tendinopathy and rupture; the risk is higher in the elderly and with corticosteroids.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: FDA Drug Safety Communication on fluoroquinolone boxed warning https://www.fda.gov/drugs/drug-safety-and-availability/fda-drug-safety-communication-fda-updates-warnings-oral-and-injectable-fluoroquinolone-antibiotics"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fluoroquinolones', true, 1), ('B', 'Macrolides', false, 2), ('C', 'Cephalosporins', false, 3), ('D', 'Aminoglycosides', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Sulfonamides are avoided in neonates mainly because they', null, 'Neonates have low albumin binding and immature glucuronidation; displaced unconjugated bilirubin enters the brain (kernicterus).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'cannot cross the neonatal blood-brain barrier', false, 1), ('B', 'displace bilirubin from plasma albumin and can cause kernicterus', true, 2), ('C', 'are rapidly secreted by the immature kidney', false, 3), ('D', 'are glucuronidated too quickly by the neonatal liver', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following counselling points is correct for sublingual glyceryl trinitrate (GTN) tablets?', null, 'GTN is volatile and is lost from tablets once the bottle is opened (and absorbed by plastic); headache is a common, expected effect.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A headache after a dose means allergy and the tablets must be stopped', false, 1), ('B', 'Store them loose in a plastic pill box with other tablets', false, 2), ('C', 'Keep them in the original glass container and discard 8 weeks after opening', true, 3), ('D', 'Swallow the tablet whole with a glass of water', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which antiretroviral drug commonly causes anaemia and neutropenia (bone marrow suppression), so that haemoglobin must be monitored?', null, 'Zidovudine (AZT) causes dose-related bone marrow suppression; avoid starting it when Hb is low.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Zidovudine', true, 1), ('B', 'Tenofovir', false, 2), ('C', 'Dolutegravir', false, 3), ('D', 'Lamivudine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the WHO Model List of Essential Medicines, the ''complementary list'' contains medicines that', null, 'The core list covers minimum needs of a basic health system; the complementary list covers priority conditions needing specialist facilities or with higher cost.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: WHO Model List of Essential Medicines, 23rd list (2023) https://www.who.int/publications/i/item/WHO-MHP-HPS-EML-2023.02"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'are herbal and traditional products', false, 1), ('B', 'may be sold over the counter without a prescription', false, 2), ('C', 'need specialised diagnostic or monitoring facilities, specialist care or training, or are of higher cost', true, 3), ('D', 'have been withdrawn because of safety concerns', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Codeine is converted to morphine in the liver by which enzyme, so that ''ultra-rapid metabolisers'' are at risk of morphine toxicity?', null, 'CYP2D6 O-demethylates codeine to morphine; ultra-rapid metabolisers (and breastfed infants of such mothers) can get opioid toxicity, poor metabolisers get little pain relief.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'CYP1A2', false, 1), ('B', 'CYP2D6', true, 2), ('C', 'CYP3A4', false, 3), ('D', 'CYP2C9', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Methotrexate is a cell-cycle specific anticancer drug that acts mainly in which phase?', null, 'Antimetabolites such as methotrexate (dihydrofolate reductase inhibitor) block DNA synthesis in the S phase.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'S phase', true, 1), ('B', 'G0 phase', false, 2), ('C', 'G1 phase', false, 3), ('D', 'M phase', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
update public.questions set flagged = true, flag_note = 'Uncertain fact: the subject expert must check the answer before publishing.' where id in (select id from me_q where key in ('M26', 'S1'));
insert into public.question_appearances (question_id, year, note) select q.id, 2015, 'Also asked in BCSE 2015 Main Examination, Technical Paper III, Pharmacy (2015 MCQ 11)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2018' and strpos(q.stem, 'Following are the counselling points usually covered during dispensing') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2015, 'Also asked in BCSE 2015 Main Examination, Technical Paper III, Pharmacy (2015 MCQ 13)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'Among the following ARV (anti-retroviral) agents, select an agent which') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2015, 'Also asked in BCSE 2015 Main Examination, Technical Paper III, Pharmacy (2015 MCQ 27)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2019' and strpos(q.stem, 'Which of the following stage of cell division is vincristine specific t') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2015, 'Also asked in BCSE 2015 Main Examination, Technical Paper III, Pharmacy (2015 Part II Q3)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'Explain three types of mechanism with examples how bacteria develop res') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2015, 'Also asked in BCSE 2015 Main Examination, Technical Paper III, Pharmacy (2015 Case 1 Q12)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2020' and strpos(q.stem, 'Discuss the non-pharmacological interventions Ms Tshomo can consider to') > 0 on conflict do nothing;
commit;

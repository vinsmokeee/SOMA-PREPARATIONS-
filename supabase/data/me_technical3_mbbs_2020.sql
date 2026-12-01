-- ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'mbbs-medicine', 'MBBS / Medicine' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'mbbs-medicine') is null then raise exception 'unknown specialisation mbbs-medicine'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The best investigation for the diagnosis of carcinoma stomach is', null, 'Upper GI endoscopy (gastroscopy) with multiple biopsies is the investigation of choice: it shows the lesion and gives a tissue diagnosis. CT is used for staging.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'CT scan of the abdomen', false, 1), ('B', 'MRI scan of the abdomen', false, 2), ('C', 'Gastroscopy and biopsy', true, 3), ('D', 'Barium meal', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Common causes of hyperthyroidism are', null, 'The common causes of hyperthyroidism are Graves'' disease, toxic multinodular goitre and a solitary toxic nodule (adenoma); gestational thyrotoxicosis and TSH-secreting tumours are uncommon.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Graves’ disease, gestational thyrotoxicosis and toxic multinodular goiter.', false, 1), ('B', 'Graves’ disease, toxic multinodular goiter and solitary toxic nodule.', true, 2), ('C', 'Graves’ disease, gestational thyrotoxicosis and acute thyroiditis.', false, 3), ('D', 'Graves’ disease, TSH secreting pituitary tumours and toxic multinodular goiter.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 50-year-old male developed a sudden onset of chest pain radiating to the jaw, sweating and nausea. The ECG shows ST elevation in the V1-V6, I and aVL leads. Which of the following coronary artery is occluded?', null, 'ST elevation in V1-V6, I and aVL is an extensive anterior (anterolateral) STEMI, usually from occlusion of the proximal left anterior descending artery.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Left anterior descending artery', true, 1), ('B', 'Left circumflex coronary artery', false, 2), ('C', 'Right coronary artery', false, 3), ('D', 'Left main coronary artery', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During Ventricular fibrillation', null, 'In ventricular fibrillation there is no cardiac output, so no pulse; the ECG shows chaotic, irregular deflections with no recognisable QRS complexes. Broad regular complexes are ventricular tachycardia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the pulse is irregular and ECG shows no P waves.', false, 1), ('B', 'the pulse is rapid and ECG is chaotic, bizarre and irregular complexes.', false, 2), ('C', 'there is no pulse and ECG is chaotic, bizarre and irregular complexes.', true, 3), ('D', 'there is no pulse and ECG shows broad bizarre QRS with tachycardia.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Chronic Obstructive Pulmonary Disease consists of', null, 'COPD covers chronic bronchitis and emphysema, with airflow obstruction that is not fully reversible.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'chronic bronchitis and interstitial lung disease.', false, 1), ('B', 'chronic bronchitis and bronchiectasis.', false, 2), ('C', 'chronic bronchitis and bronchial asthma.', false, 3), ('D', 'chronic bronchitis and emphysema.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Covid-19 is caused by', null, 'Covid-19 is caused by severe acute respiratory syndrome coronavirus 2 (SARS-CoV-2).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'severe Acute Respiratory Syndrome corona virus 3', false, 1), ('B', 'Covid virus', false, 2), ('C', 'severe Acute Respiratory Syndrome corona virus 1', false, 3), ('D', 'severe Acute Respiratory Syndrome corona virus 2', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Measles is presented with', null, 'Measles presents with fever and the three Cs - cough, coryza and conjunctivitis - with Koplik spots, then a maculopapular rash spreading from behind the ears and face downwards.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'fever, urticarial rash and Koplik spots.', false, 1), ('B', 'fever, maculopapular rash and eczema.', false, 2), ('C', 'fever, cough, conjunctivitis, coryza and maculopapular rash.', true, 3), ('D', 'fever, Koplik spots and cervical lymphadenopathy.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A diabetic patient on metformin has no signs of nephropathy. Which test is appropriate to screen for early signs of renal damage?', null, 'Diabetic kidney disease is screened yearly with the urine albumin-creatinine ratio (early morning spot sample) to detect microalbuminuria, together with eGFR.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ultrasound scan of the kidneys', false, 1), ('B', 'Early morning urine for albumin: creatinine ratio', true, 2), ('C', 'Urine routine test', false, 3), ('D', 'Creatinine clearance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'First line drugs for the treatment of Tuberculosis in Bhutan are', null, 'First-line drugs (2HRZE/4HR) are isoniazid, rifampicin, pyrazinamide and ethambutol; streptomycin is no longer part of first-line treatment.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'INH, Rifampicin, ethambutol and pyrazinamide.', true, 1), ('B', 'INH, Rifampicin, ethionamide and pyrazinamide.', false, 2), ('C', 'INH, Rifampicin, streptomycin and pyrazinamide.', false, 3), ('D', 'INH, Rifampicin, ethambutol and streptomycin.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following diabetic drugs causes hypoglycemia?', null, 'Sulfonylureas such as glibenclamide stimulate insulin release and can cause hypoglycaemia (prolonged with glibenclamide); metformin, pioglitazone and acarbose alone rarely do.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pioglitazone', false, 1), ('B', 'Acarbose', false, 2), ('C', 'Glibenclamide', true, 3), ('D', 'Metformin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the seizure controlling drug causes gum hypertrophy?', null, 'Phenytoin causes gingival (gum) hyperplasia, as well as hirsutism, coarse facies and ataxia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Phenytoin', true, 1), ('B', 'Carbamazepine', false, 2), ('C', 'Phenobarbitone', false, 3), ('D', 'Sodium valproate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Signs of rickets are', null, 'Rickets: widened wrist epiphyses, beading of the costochondral junctions (rickety rosary) and Harrison''s sulcus (groove in the lower rib cage); alkaline phosphatase is raised and 25-hydroxyvitamin D low.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'widened epiphyses of wrists, Harrison’s sulcus and high serum 25-hydroxyvitamin D3.', false, 1), ('B', 'widened epiphyses of wrists, beading of the costochondral junctions and groove in the rib cage.', true, 2), ('C', 'widened epiphyses of wrists, beading of the costochondral junctions and shortening of limbs.', false, 3), ('D', 'widened epiphyses of wrists, rickety rosary and decreased serum alkaline phosphatase.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 20-year-old man developed sudden pain over his lower sternum, is breathless and nauseated. He had no medical problems earlier. On auscultation, there is decreased air entry at the right apex. The man is suffering from', null, 'Sudden pleuritic chest pain and breathlessness in a young healthy man with reduced air entry on one side suggests a primary spontaneous pneumothorax.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Acute pericarditis', false, 1), ('B', 'Pneumonia', false, 2), ('C', 'Costochondritis', false, 3), ('D', 'Pneumothorax', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 25-year-old lady was brought to the emergency with severe abdominal pain. On examination, she was pale and had tenderness over the right side of abdomen. The blood pressure was 80/50mmHg. What is the most probable diagnosis?', null, 'A young woman with severe abdominal pain, pallor and shock (BP 80/50) has a ruptured ectopic pregnancy until proved otherwise - haemorrhage causes the shock.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ruptured acute appendicitis', false, 1), ('B', 'Ruptured ectopic pregnancy', true, 2), ('C', 'Acute cholecystitis.', false, 3), ('D', 'Acute gastritis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A 42-week-pregnant lady visited OPD with decreased fetal movements for one day. What is your management?', null, 'At 42 weeks (post-term) with reduced fetal movements: confirm fetal life by ultrasound, assess well-being (CTG, liquor) and plan delivery (induction or caesarean section) - waiting is unsafe.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Examine her and reassure the fetus is normal and to review after 1 week.', false, 1), ('B', 'Do an ultra sound and admit her if the fetus is alive.', false, 2), ('C', 'Do ultrasound, if alive fetus, do CTG and plan for delivery.', true, 3), ('D', 'Admit the patient, wait and watch.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A man who had fracture of the tibia in a car accident was brought to the emergency. The management of the patient is to', null, 'Assess the whole patient first (ABCDE, vitals - other injuries may be present), immobilise (splint) the fracture, give analgesia and then consult the orthopaedic surgeon.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'assess the patient for vitals, splint the fractured leg, give analgesics and consult orthosurgeon.', true, 1), ('B', 'give analgesics, splint the fractured limb and refer the patient to orthopedic OPD.', false, 2), ('C', 'splint the fractured leg and consult orthosurgeon.', false, 3), ('D', 'refer to orthosurgeon.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A snake bite patient was brought to emergency and is stable. The relatives had also brought the killed snake with the head all smashed. The management of the case is to', null, 'A stable patient with an unidentified snake: reassure, observe and monitor vitals, and do tests such as the 20-minute whole blood clotting test; antivenom only for signs of envenoming; tourniquets are not advised.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'tie the limb just above the bite and reassure the patient.', false, 1), ('B', 'tie the limb just above the bite and start antivenom.', false, 2), ('C', 'reassure the patient and keep assessing the vitals.', false, 3), ('D', 'reassure the patient, keep monitoring the vitals and send for required blood tests.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 25-year-old lady was brought to your chamber with feeling of sadness or hopelessness or with no interest in activities most of the day. Her attendant says the patient has lost significant weight without dieting.

a) What is the most probable diagnosis? (1 mark)', 'a) Major depressive disorder (a moderate to severe depressive episode): persistent low mood and loss of interest or pleasure (anhedonia) most of the day, with significant weight loss.', null, '[{"point": "Major depressive disorder (depressive episode)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-s1', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 25-year-old lady was brought to your chamber with feeling of sadness or hopelessness or with no interest in activities most of the day. Her attendant says the patient has lost significant weight without dieting.

b) List two more symptoms to confirm the diagnosis. (2 marks)', 'b) For the diagnosis (DSM-5/ ICD), five or more symptoms are needed for at least two weeks, including low mood or loss of interest. Two more symptoms to ask about: sleep disturbance (insomnia, early morning waking or hypersomnia) and fatigue or loss of energy. Others: feelings of worthlessness or guilt, poor concentration, psychomotor agitation or slowing, and recurrent thoughts of death or suicide (always ask about suicide).', null, '[{"point": "Any two (most of the day, nearly every day, for at least 2 weeks): insomnia or hypersomnia, fatigue/ loss of energy, feelings of worthlessness or excessive guilt, poor concentration/ indecisiveness, psychomotor agitation or retardation, recurrent thoughts of death/ suicidal ideas", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-s1', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 25-year-old lady was brought to your chamber with feeling of sadness or hopelessness or with no interest in activities most of the day. Her attendant says the patient has lost significant weight without dieting.

c) Name two drugs used to treat the disease. (1 mark)', 'c) Fluoxetine (or sertraline, escitalopram - SSRIs, first choice) and amitriptyline (a tricyclic antidepressant).', null, '[{"point": "Any two antidepressants: fluoxetine, sertraline, escitalopram (SSRIs); amitriptyline, imipramine (TCAs); (mirtazapine)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-s1', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 25-year-old lady was brought to your chamber with feeling of sadness or hopelessness or with no interest in activities most of the day. Her attendant says the patient has lost significant weight without dieting.

d) Write two steps you would discuss with the patient before starting the treatment. (1 mark)', 'd) 1. Explain the diagnosis and the plan: depression is a common, treatable illness; the medicine takes 2-4 weeks to start working, must be taken daily and continued for at least 6-12 months after recovery, and must not be stopped suddenly; explain the common side effects (nausea, headache, sleep change, sexual side effects with SSRIs). 2. Assess suicide risk and make a safety plan with the patient and family (who to contact, removing means), and combine drugs with counselling/ psychotherapy, avoiding alcohol, with regular follow-up.', null, '[{"point": "Any two: explain the illness and that it is treatable; the drug takes 2-4 weeks to work and must be continued (6-12 months after recovery), not stopped suddenly; common side effects; ask about suicidal thoughts and agree a safety plan/ involve family; combine with counselling/ psychotherapy; avoid alcohol; follow-up dates", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-s1', 4, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A primi at 39 weeks of gestation was in the 2nd stage of labour. You were called to assess the newborn.

a) How would you carry out the assessment of the newborn? (2 marks)', 'a) Assessment at birth: receive the baby in a warm towel, dry thoroughly and keep warm (skin-to-skin with the mother). At once assess whether the baby is breathing or crying, the muscle tone, heart rate and colour; if not breathing, start resuscitation (clear the airway if needed, bag-and-mask ventilation within the ''golden minute''). Record the APGAR score at 1 and 5 minutes - Appearance (colour), Pulse (heart rate), Grimace (reflex irritability), Activity (tone) and Respiration, each scored 0-2 (7-10 normal, 4-6 moderately depressed, 0-3 severely depressed). Then do a head-to-toe examination for birth injuries (caput, cephalhaematoma, fractured clavicle, nerve palsies) and congenital anomalies (cleft lip/ palate, imperforate anus, spinal defects), check weight, temperature, respiratory rate, cord, and later the passage of urine and meconium. Give vitamin K, start breastfeeding within the first hour and give the birth-dose vaccines.', null, '[{"point": "Immediately: dry and keep warm, check breathing/ crying, tone, heart rate and colour - resuscitate if not breathing (Helping Babies Breathe); APGAR score at 1 and 5 minutes (appearance, pulse, grimace, activity, respiration, 0-2 each); then head-to-toe examination for injuries and anomalies, weight, temperature, cord, passage of urine and meconium; early breastfeeding", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-s2', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A primi at 39 weeks of gestation was in the 2nd stage of labour. You were called to assess the newborn.

b) What are the differences between caput succedaneum and cephalhaematoma? (2 marks)', 'b) Caput succedaneum: a diffuse swelling (oedema) of the scalp over the presenting part, caused by pressure during labour; present at birth; soft and pitting; crosses the suture lines; disappears within 2-3 days without treatment.
Cephalhaematoma: a collection of blood between the periosteum and the skull bone (usually parietal) from rupture of small vessels; appears a few hours after birth and may enlarge; fluctuant, well defined and limited by the suture lines (does not cross them); takes weeks (2-6) to resolve and may cause jaundice, anaemia or calcify; occasionally associated with a skull fracture.', null, '[{"point": "Caput: diffuse oedema of the scalp, present at birth, crosses suture lines, pits on pressure, disappears in 2-3 days. Cephalhaematoma: subperiosteal collection of blood, appears hours after birth, limited by suture lines (does not cross), fluctuant, resolves over weeks, may cause jaundice/ calcify", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-s2', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A primi at 39 weeks of gestation was in the 2nd stage of labour. You were called to assess the newborn.

c) What is “witch’s milk”? What is the cause? (1 mark)', 'c) Witch''s milk is a small amount of milky fluid secreted from the enlarged breasts of newborn babies (boys or girls) in the first weeks of life. It is caused by maternal hormones (oestrogen and prolactin) that crossed the placenta and stimulate the baby''s breast tissue. It is harmless and settles on its own; the breasts should not be squeezed (risk of mastitis/ abscess).', null, '[{"point": "Milky secretion from the breasts of newborns (boys or girls); caused by maternal hormones (oestrogen, prolactin) crossing the placenta; harmless, settles in weeks - do not squeeze", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-s2', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A patient visited the medical OPD with history of tremor of hands and weight loss for a duration of one month. On examination he had tachycardia and looked very anxious.

a) Give three differential diagnoses. (1.5 marks)', 'a) 1. Hyperthyroidism (thyrotoxicosis) - the most likely diagnosis: tremor, weight loss despite good appetite, tachycardia and anxiety. 2. Generalised anxiety or panic disorder. 3. Pheochromocytoma (episodic palpitations, sweating, hypertension). Others: alcohol withdrawal, drugs (excess thyroxine, salbutamol, caffeine, amphetamines) and uncontrolled diabetes. (The diagnosis is confirmed with thyroid function tests: low TSH with raised free T4/ T3.)', null, '[{"point": "Any three (0.5 each): hyperthyroidism/ thyrotoxicosis (most likely); anxiety disorder/ panic disorder; pheochromocytoma; alcohol withdrawal; drugs (excess thyroxine, salbutamol, caffeine, amphetamines); diabetes mellitus (weight loss)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-s3', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A patient visited the medical OPD with history of tremor of hands and weight loss for a duration of one month. On examination he had tachycardia and looked very anxious.

b) Write two causes of the above diagnosis. (2 marks)', 'b) Causes of hyperthyroidism: Graves'' disease (autoimmune - TSH-receptor stimulating antibodies; the commonest), toxic multinodular goitre, toxic adenoma (solitary toxic nodule); also thyroiditis (subacute, postpartum), excess thyroxine intake and iodine/ amiodarone-induced thyrotoxicosis.', null, '[{"point": "Any two: Graves'' disease, toxic multinodular goitre, toxic adenoma (solitary toxic nodule), thyroiditis (subacute/ postpartum), excess thyroxine intake, amiodarone/ iodine", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-s3', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A patient visited the medical OPD with history of tremor of hands and weight loss for a duration of one month. On examination he had tachycardia and looked very anxious.

c) Name one drug used for this disease and how it acts. (1.5 marks)', 'c) Carbimazole (5-15 mg two or three times daily at first, then reduced) - a thionamide that inhibits thyroid peroxidase and so blocks the synthesis of thyroid hormones (methimazole and propylthiouracil act in the same way; PTU is preferred in the first trimester of pregnancy). Propranolol is given at the start to control tremor, tachycardia and anxiety until the patient is euthyroid.', null, '[{"point": "Carbimazole (or methimazole, propylthiouracil) - blocks thyroid peroxidase and so thyroid hormone synthesis; or propranolol - beta-blocker for symptom control (tremor, tachycardia, anxiety)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-s3', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A primi at 10 weeks is brought to emergency with bleeding per vagina. On examination, there were products of conception coming out of the cervical os and the BP was 80/60 mmHg.

a) What is the diagnosis? (1 mark)', 'a) Incomplete abortion (an inevitable abortion in progress, with products of conception in the cervical os) complicated by haemorrhagic shock (BP 80/60 mmHg). Management: resuscitate (two large-bore cannulae, fluids, blood), remove the products from the os with sponge forceps (this also relieves cervical shock), oxytocics and evacuation of the uterus (manual vacuum aspiration or misoprostol), anti-D if Rh negative.', null, '[{"point": "Incomplete (inevitable) abortion with haemorrhagic shock (hypovolaemia)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-s4', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A primi at 10 weeks is brought to emergency with bleeding per vagina. On examination, there were products of conception coming out of the cervical os and the BP was 80/60 mmHg.

b) What are the complications of early pregnancy? List five. (2.5 marks)', 'b) Complications of early pregnancy: 1. spontaneous abortion (miscarriage) in its various forms; 2. ectopic pregnancy; 3. hydatidiform (molar) pregnancy; 4. hyperemesis gravidarum; 5. septic abortion and pelvic infection. Others: anaemia, urinary tract infection, subchorionic haematoma/ bleeding.', null, '[{"point": "Any five (0.5 each): miscarriage/ spontaneous abortion, ectopic pregnancy, hydatidiform (molar) pregnancy, hyperemesis gravidarum, septic abortion/ infection, anaemia, urinary tract infection, bleeding/ subchorionic haematoma", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-s4', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A primi at 10 weeks is brought to emergency with bleeding per vagina. On examination, there were products of conception coming out of the cervical os and the BP was 80/60 mmHg.

c) What is the most common cause of spontaneous abortion? (1.5 marks)', 'c) Chromosomal (genetic) abnormalities of the conceptus cause about half of first-trimester spontaneous abortions - mostly autosomal trisomies (e.g. trisomy 16), then monosomy X (45,X) and triploidy. They usually occur by chance and do not recur. (Other causes: uterine anomalies, cervical incompetence, uncontrolled diabetes or thyroid disease, infections, antiphospholipid syndrome.)', null, '[{"point": "Chromosomal (genetic) abnormalities of the embryo - about half of first-trimester miscarriages, mostly autosomal trisomies, then monosomy X and polyploidy (1); usually random, not recurring (0.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-s4', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 35 year old lady a mother of 2 children was brought to the emergency department with acute onset of abdominal pain for one day. She had fever and vomiting.

1. What other relevant questions would you ask the patient? (2 marks)', 'Ask about: the pain - site, onset, character (colicky or constant), radiation (to back, shoulder, groin), aggravating and relieving factors; the last menstrual period (possibility of pregnancy), vaginal discharge or bleeding and contraception; bowel habit (last stool, flatus, diarrhoea, blood) and urinary symptoms (dysuria, frequency, haematuria); vomiting (content - bile, blood); previous similar episodes, past surgery, known gallstones or peptic ulcer, alcohol intake and drugs such as NSAIDs.', null, '[{"point": "Any four (0.5 each): site, onset, character, radiation and progression of pain; last menstrual period/ chance of pregnancy, vaginal discharge or bleeding; bowel habit/ last stool and flatus, urinary symptoms; previous episodes, surgery, alcohol, gallstones/ peptic ulcer, drugs (NSAIDs)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-case1', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 35 year old lady a mother of 2 children was brought to the emergency department with acute onset of abdominal pain for one day. She had fever and vomiting.

2. Write five differential diagnosis of non traumatic cause for the case. (5 marks)', '1. Acute appendicitis. 2. Acute cholecystitis (or ascending cholangitis). 3. Acute pancreatitis. 4. Pelvic inflammatory disease or tubo-ovarian abscess. 5. Acute pyelonephritis (or infected ureteric colic). Others: perforated peptic ulcer with peritonitis, acute intestinal obstruction, acute gastroenteritis, ruptured ectopic pregnancy and torsion of an ovarian cyst.', null, '[{"point": "Any five (1 each): acute appendicitis; acute cholecystitis/ cholangitis; acute pancreatitis; pelvic inflammatory disease/ tubo-ovarian abscess; acute pyelonephritis or ureteric colic with infection; perforated peptic ulcer/ peritonitis; acute intestinal obstruction; acute gastroenteritis; ruptured ectopic pregnancy (if pregnant); twisted ovarian cyst", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-case1', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 35 year old lady a mother of 2 children was brought to the emergency department with acute onset of abdominal pain for one day. She had fever and vomiting.

3. How will you proceed with the examination of the patient? (5 marks)', 'General examination: general appearance and position (lying still - peritonitis; restless - colic), level of consciousness, pallor, jaundice, dehydration; vital signs - pulse, blood pressure, temperature, respiratory rate and oxygen saturation, looking for shock or sepsis.
Abdominal examination (with the patient supine and the abdomen exposed): inspection - distension, movement with respiration, scars, visible peristalsis, hernial orifices; palpation - start away from the pain; tenderness and its site, guarding, rigidity, rebound tenderness, Murphy''s sign (gallbladder), tenderness at McBurney''s point and Rovsing''s sign (appendix), masses, liver, spleen and renal angle tenderness; percussion - tympany, shifting dullness, loss of liver dullness (free gas); auscultation - bowel sounds (absent in peritonitis, high-pitched in obstruction).
Pelvic and other examination: per rectal examination; per vaginal examination (speculum and bimanual - discharge, cervical motion tenderness, adnexal mass or tenderness); examination of the chest and heart for thoracic causes of abdominal pain.', null, '[{"point": "General: appearance, consciousness, pallor, jaundice, dehydration; vitals - pulse, BP, temperature, respiratory rate, SpO2 (signs of shock/ sepsis)", "marks": 1.5}, {"point": "Abdomen: inspection (distension, movement with respiration, scars, hernial orifices), palpation (tenderness, guarding, rigidity, rebound, Murphy''s sign, McBurney''s point, masses, organomegaly, renal angle), percussion (shifting dullness, loss of liver dullness), auscultation (bowel sounds)", "marks": 2.5}, {"point": "Per rectal and per vaginal (speculum/ bimanual - cervical motion tenderness, adnexal mass) examination; chest and cardiovascular examination", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-case1', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 35 year old lady a mother of 2 children was brought to the emergency department with acute onset of abdominal pain for one day. She had fever and vomiting.

4. List the investigations you would do to guide to diagnosis. (5 marks)', 'Blood tests: complete blood count (raised white cells in infection, haemoglobin), C-reactive protein, serum amylase or lipase (pancreatitis), liver function tests (cholecystitis, cholangitis), urea, creatinine and electrolytes (dehydration from vomiting), random blood sugar, blood culture if septic, and blood grouping and cross-matching if surgery is likely.
Urine: urine pregnancy test (to exclude ectopic pregnancy) and urine routine examination and culture (pyelonephritis, stones).
Imaging: ultrasound of the abdomen and pelvis (appendicitis, gallstones and gallbladder wall thickening, free fluid, tubo-ovarian mass, hydronephrosis); erect chest X-ray (free air under the diaphragm in perforation, lower-lobe pneumonia) and plain abdominal X-ray (dilated loops and fluid levels in obstruction); CT scan of the abdomen if the diagnosis remains unclear. Also an ECG (inferior myocardial infarction) and a Covid-19 test according to the protocol.', null, '[{"point": "Blood: complete blood count (leucocytosis, Hb), CRP, serum amylase/ lipase, liver function tests, renal function and electrolytes, blood glucose, blood culture, blood group and cross-match", "marks": 2}, {"point": "Urine: urine pregnancy test (essential in a woman of reproductive age), urine routine/ microscopy and culture", "marks": 1}, {"point": "Imaging: ultrasound of the abdomen and pelvis (gallbladder, appendix, free fluid, adnexa); erect chest X-ray (free gas under the diaphragm) and abdominal X-ray (obstruction); CT abdomen if unclear; ECG; Covid-19 test as per protocol", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-case1', 4, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 35 year old lady a mother of 2 children was brought to the emergency department with acute onset of abdominal pain for one day. She had fever and vomiting.

5. What would be your immediate management? (3 marks)', '1. Resuscitate: assess airway, breathing and circulation; insert an IV cannula, take blood samples and start IV fluids (Ringer''s lactate or normal saline); oxygen if hypoxic; monitor pulse, BP, temperature and urine output.
2. Keep nil by mouth; give analgesia (IV paracetamol or an opioid - pain relief does not mask the diagnosis), an antiemetic (e.g. ondansetron or metoclopramide) and a nasogastric tube if vomiting persists or obstruction is suspected; start IV antibiotics if there are signs of sepsis or peritonitis; reduce fever.
3. Send the investigations, call the surgeon (and gynaecologist if needed) early, and prepare the patient for theatre (consent, cross-match) if a surgical cause is found.', null, '[{"point": "Resuscitation: ABC, IV access and IV fluids (Ringer''s lactate/ normal saline), oxygen if needed, monitor vitals and urine output", "marks": 1}, {"point": "Nil by mouth, analgesia (e.g. IV paracetamol/ opioid), antiemetic, nasogastric tube if persistent vomiting or obstruction; IV antibiotics if sepsis/ peritonitis", "marks": 1}, {"point": "Send investigations, early surgical (and gynaecological) review, consent and prepare for surgery if needed", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-case1', 5, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 35 year old lady a mother of 2 children was brought to the emergency department with acute onset of abdominal pain for one day. She had fever and vomiting.

6. Write the management of one of the differential diagnosis (10 marks)', 'Management of acute appendicitis (any one differential, fully managed, is acceptable):
Confirm the diagnosis: typical history (periumbilical pain shifting to the right iliac fossa, anorexia, vomiting, low-grade fever), tenderness and rebound at McBurney''s point, Rovsing''s sign; Alvarado score; raised white cell count and CRP; ultrasound (non-compressible appendix more than 6 mm, periappendiceal fluid) or CT if unclear; negative pregnancy test and normal urine to exclude other causes.
Pre-operative care: admit; nil by mouth; IV fluids to correct dehydration; analgesia (IV paracetamol, opioid) and an antiemetic; IV antibiotics covering gut organisms (e.g. ceftriaxone plus metronidazole, or as per hospital protocol); informed consent; blood grouping, and anaesthetic assessment.
Definitive treatment: early appendicectomy - open (gridiron or Lanz incision) or laparoscopic. If perforated with generalised peritonitis: laparotomy (or laparoscopy) with appendicectomy, thorough peritoneal lavage and drain if needed, and continued IV antibiotics. If an appendicular mass is found (late presentation): conservative management (Ochsner-Sherren regimen - rest, fluids, antibiotics, monitoring of the mass and vitals) and interval appendicectomy after 6-8 weeks. If an appendicular abscess: ultrasound-guided or surgical drainage.
Post-operative care: monitor vitals, analgesia, early mobilisation, start oral fluids and diet when bowel sounds return, antibiotics for 24 hours (simple) or 5-7 days (complicated), wound care; watch for complications - wound infection, pelvic or subphrenic abscess, paralytic ileus, faecal fistula, adhesive obstruction; discharge with advice and follow-up, send the specimen for histopathology.', null, '[{"point": "Choice stated with diagnosis confirmed (e.g. acute appendicitis - clinical findings, Alvarado score, CBC, ultrasound/ CT, pregnancy test negative)", "marks": 2}, {"point": "Pre-operative: admit, nil by mouth, IV fluids, analgesia, antiemetic, IV antibiotics (e.g. ceftriaxone + metronidazole), consent, investigations for anaesthesia", "marks": 2.5}, {"point": "Definitive: appendicectomy (open or laparoscopic) as early as possible; for perforation/ peritonitis - laparotomy/ peritoneal lavage, drain; appendicular mass - conservative (Ochsner-Sherren), interval appendicectomy; abscess - drainage", "marks": 3}, {"point": "Post-operative: monitoring, analgesia, early mobilisation and oral feeding, antibiotics as indicated, wound care, watch for complications (wound infection, pelvic/ residual abscess, ileus, adhesions), discharge advice and follow-up", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-case1', 6, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 35 year old lady a mother of 2 children was brought to the emergency department with acute onset of abdominal pain for one day. She had fever and vomiting.

7. If the patient had come from a Covid-19 Red zone area, how would you manage the patient? (5 marks)', 'A Red zone was a high-risk area with community transmission under the Covid-19 rules of 2020-2021. Such a patient is treated as a suspected Covid-19 case while her emergency is managed:
1. Screen and triage at the entry (flu clinic/ screening desk): history of exposure and symptoms (fever, cough); give her a medical mask and move her to a designated isolation area or emergency isolation room.
2. Infection prevention: all staff wear full PPE (N95 respirator, gown, gloves, face shield/ goggles); limit the number of staff; hand hygiene.
3. Testing: rapid antigen test and RT-PCR (nasopharyngeal swab) according to the national protocol; inform the hospital Covid-19 focal person/ rapid response team.
4. Do not delay emergency care: resuscitate, investigate and treat the abdominal emergency in isolation. If surgery is needed before the result, operate in the designated Covid-19 theatre with full precautions; admit to an isolation ward; manage her as a Covid-19 case if positive.
5. Afterwards: disinfection of the areas and equipment, contact tracing and quarantine of contacts (including attendants), and record and report as per the guideline.', null, '[{"point": "Triage at the entrance and screening (symptoms, exposure); treat as suspected Covid-19 - mask the patient, isolate in a designated isolation/ flu area or room", "marks": 1.5}, {"point": "Health workers use full PPE (N95, gown, gloves, eye protection); test (rapid antigen and RT-PCR/ RT-PCR as per protocol); inform the Covid-19 focal person/ rapid response team", "marks": 1.5}, {"point": "Do not delay emergency care: resuscitate and manage in isolation; surgery/ procedures in the designated Covid-19 theatre or ward with infection-control measures; disinfection, contact tracing and quarantine of contacts, follow the national protocol", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-case1', 7, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 35 year old lady a mother of 2 children was brought to the emergency department with acute onset of abdominal pain for one day. She had fever and vomiting.

8. If the patient is a HIV patient, name the possible opportunistic infections patient can have? (5 marks)', 'Abdominal causes in an HIV patient: abdominal tuberculosis (tuberculous peritonitis, ileocaecal TB, abdominal lymphadenitis) - the most important in our setting; cytomegalovirus (CMV) colitis or enteritis (can perforate); Mycobacterium avium complex (MAC) infection; parasitic infections causing chronic diarrhoea - Cryptosporidium, Isospora (Cystoisospora), microsporidia; Candida oesophagitis; non-typhoidal Salmonella infection; HIV/ AIDS cholangiopathy (CMV, Cryptosporidium).
Other opportunistic infections (especially with CD4 below 200): pulmonary and disseminated tuberculosis, Pneumocystis jirovecii pneumonia, cerebral toxoplasmosis, cryptococcal meningitis, oral candidiasis, herpes zoster and herpes simplex; associated malignancies - Kaposi sarcoma and lymphoma.', null, '[{"point": "Abdominal/ gastrointestinal (any): abdominal tuberculosis (TB peritonitis, ileocaecal TB, TB lymphadenitis), CMV colitis/ enteritis, Mycobacterium avium complex, cryptosporidiosis/ isosporiasis/ microsporidiosis (chronic diarrhoea), Candida oesophagitis, Salmonella (non-typhoidal) bacteraemia, HIV-related cholangiopathy", "marks": 3}, {"point": "Other common opportunistic infections: pulmonary/ disseminated TB, Pneumocystis jirovecii pneumonia, cerebral toxoplasmosis, cryptococcal meningitis, herpes zoster/ HSV, oral candidiasis (also Kaposi sarcoma, lymphoma)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-case1', 8, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 35 year old lady a mother of 2 children was brought to the emergency department with acute onset of abdominal pain for one day. She had fever and vomiting.

9. Mention five thoracic causes of abdominal pain. (5 marks)', '1. Inferior wall myocardial infarction (epigastric pain). 2. Lower lobe pneumonia (especially in children). 3. Pleurisy (diaphragmatic pleurisy) or empyema. 4. Pulmonary embolism. 5. Acute pericarditis. Others: aortic dissection, oesophagitis or oesophageal rupture (Boerhaave syndrome), pneumothorax and congestive heart failure (hepatic congestion).', null, '[{"point": "Any five (1 each): inferior wall myocardial infarction/ angina; lower lobe pneumonia; pleurisy/ pleural effusion or empyema; pulmonary embolism; pericarditis; aortic dissection; oesophagitis/ oesophageal rupture (Boerhaave); spontaneous pneumothorax", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-case1', 9, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A 35 year old lady a mother of 2 children was brought to the emergency department with acute onset of abdominal pain for one day. She had fever and vomiting.

10. Mention five traumatic causes of abdominal pain. (5 marks)', '1. Splenic rupture or laceration (commonest after blunt trauma). 2. Liver laceration. 3. Perforation of a hollow viscus (small bowel, stomach, colon). 4. Mesenteric tear with haemoperitoneum. 5. Renal injury. Others: pancreatic or duodenal injury, bladder rupture, rectus sheath haematoma, retroperitoneal haematoma, diaphragmatic rupture and fractures of the lower ribs.', null, '[{"point": "Any five (1 each): splenic rupture/ laceration; liver laceration; hollow viscus perforation (bowel, stomach); mesenteric tear with haemoperitoneum; renal injury; pancreatic or duodenal injury; bladder rupture; rectus sheath haematoma; retroperitoneal haematoma; diaphragmatic rupture; lower rib fractures", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-case1', 10, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C1Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 60-year-old man presented with productive cough, fever and breathlessness for a duration of three days. He is a diabetic and hypertensive on treatment. The temperature was 38.8°C. His diabetes and hypertension is under control. There is no travel history within or outside the country. On examination of the chest, there was a decreased breath sounds on the left side of the chest with dullness on percussion.

1. What is the most probable diagnosis? (1 marks)', 'Community-acquired pneumonia of the left lower lobe with a parapneumonic pleural effusion (decreased breath sounds and dullness on percussion), in a diabetic patient.', null, '[{"point": "Left lower lobe community-acquired pneumonia with (parapneumonic) pleural effusion", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-case2', 1, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 60-year-old man presented with productive cough, fever and breathlessness for a duration of three days. He is a diabetic and hypertensive on treatment. The temperature was 38.8°C. His diabetes and hypertension is under control. There is no travel history within or outside the country. On examination of the chest, there was a decreased breath sounds on the left side of the chest with dullness on percussion.

2. List down five lung conditions as predisposing factors. (5 marks)', '1. Chronic obstructive pulmonary disease (chronic bronchitis, emphysema). 2. Bronchiectasis. 3. Bronchial asthma. 4. Bronchial obstruction - lung cancer or an inhaled foreign body. 5. Post-tuberculosis lung damage (fibrosis, cavities). Others: cystic fibrosis, interstitial lung disease and a recent viral infection such as influenza. (Non-lung factors in this patient: diabetes, age, smoking, alcohol.)', null, '[{"point": "Any five (1 each): COPD (chronic bronchitis, emphysema); bronchiectasis; bronchial asthma; lung cancer/ bronchial obstruction (tumour, foreign body); old/ post-tuberculosis lung damage; cystic fibrosis; interstitial lung disease; preceding viral infection (influenza)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-case2', 2, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 60-year-old man presented with productive cough, fever and breathlessness for a duration of three days. He is a diabetic and hypertensive on treatment. The temperature was 38.8°C. His diabetes and hypertension is under control. There is no travel history within or outside the country. On examination of the chest, there was a decreased breath sounds on the left side of the chest with dullness on percussion.

3. Mention five radiological findings in the disease. (5 marks)', 'Chest X-ray (PA view): a homogeneous opacity (consolidation) in the left lower zone with air bronchograms; silhouette sign - loss of the outline of the left hemidiaphragm with the left heart border preserved (lower lobe). Pleural effusion: blunting of the left costophrenic angle with a concave upper border (meniscus sign); a large effusion pushes the mediastinum to the opposite side. Other findings: cavitation or lung abscess (Staphylococcus aureus, Klebsiella), pneumatocoeles (Staphylococcus), patchy bilateral shadows in bronchopneumonia. Chest ultrasound shows the effusion and loculations or septations suggesting empyema and guides the tap; CT chest is used for complicated cases.', null, '[{"point": "Chest X-ray: homogeneous opacity/ consolidation of the left lower lobe with air bronchogram; silhouette sign (loss of the left hemidiaphragm outline, preserved heart border)", "marks": 2}, {"point": "Pleural effusion: blunting of the costophrenic angle, meniscus sign; large effusion - mediastinal shift away", "marks": 1.5}, {"point": "Others: cavitation/ abscess (Staph, Klebsiella), pneumatocoeles, multilobar or bronchopneumonic patchy shadows; ultrasound - effusion, loculations/ septations (empyema); CT if complicated", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-case2', 3, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 60-year-old man presented with productive cough, fever and breathlessness for a duration of three days. He is a diabetic and hypertensive on treatment. The temperature was 38.8°C. His diabetes and hypertension is under control. There is no travel history within or outside the country. On examination of the chest, there was a decreased breath sounds on the left side of the chest with dullness on percussion.

4. Name the causative organism that is resistant to methicillin. (1 marks)', 'Staphylococcus aureus - methicillin-resistant Staphylococcus aureus (MRSA), treated with vancomycin or linezolid.', null, '[{"point": "Staphylococcus aureus - MRSA (methicillin-resistant Staphylococcus aureus)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-case2', 4, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 60-year-old man presented with productive cough, fever and breathlessness for a duration of three days. He is a diabetic and hypertensive on treatment. The temperature was 38.8°C. His diabetes and hypertension is under control. There is no travel history within or outside the country. On examination of the chest, there was a decreased breath sounds on the left side of the chest with dullness on percussion.

5. How would you confirm your diagnosis? (5 marks)', '1. Chest X-ray PA view: consolidation of the left lower lobe and pleural effusion (chest ultrasound to confirm and assess the effusion).
2. Microbiology: sputum Gram stain and culture with sensitivity; sputum for acid-fast bacilli/ GeneXpert MTB/RIF to exclude tuberculosis; two sets of blood cultures before antibiotics; urinary antigen tests (pneumococcal, Legionella) where available; Covid-19 test as per protocol.
3. Diagnostic pleural aspiration (thoracocentesis) under ultrasound guidance: appearance (straw-coloured or pus), protein and LDH (Light''s criteria - exudate), glucose (low), pH (below 7.2 means complicated effusion/ empyema needing drainage), cell count, Gram stain and culture, adenosine deaminase and AFB.
4. Supporting tests: complete blood count (neutrophil leucocytosis), CRP, blood glucose and HbA1c, urea, creatinine and electrolytes, liver function, oxygen saturation or arterial blood gas; severity assessed by CURB-65.', null, '[{"point": "Chest X-ray PA (consolidation and effusion) ± chest ultrasound", "marks": 1.5}, {"point": "Microbiology: sputum Gram stain and culture/ sensitivity, sputum for AFB/ GeneXpert (exclude TB), blood culture; (urinary antigen where available); Covid-19 test", "marks": 1.5}, {"point": "Diagnostic pleural tap: appearance, protein, LDH (Light''s criteria - exudate), glucose, pH, cell count, Gram stain and culture, ADA/ AFB", "marks": 1}, {"point": "Supporting: CBC (leucocytosis), CRP, blood glucose, renal function and electrolytes, SpO2/ arterial blood gas; CURB-65 for severity", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-case2', 5, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 60-year-old man presented with productive cough, fever and breathlessness for a duration of three days. He is a diabetic and hypertensive on treatment. The temperature was 38.8°C. His diabetes and hypertension is under control. There is no travel history within or outside the country. On examination of the chest, there was a decreased breath sounds on the left side of the chest with dullness on percussion.

6. What other respiratory diseases could mimic the diagnosis? (5 marks)', '1. Pulmonary tuberculosis with tuberculous pleural effusion (common in Bhutan; consider if cough lasts more than 2 weeks). 2. Bronchogenic carcinoma with post-obstructive pneumonia or malignant pleural effusion (older smoker). 3. Pulmonary embolism with infarction (pleuritic pain, haemoptysis, effusion). 4. Viral pneumonia, including Covid-19. 5. Lung abscess or empyema. Also: collapse of the left lower lobe, and heart failure with pulmonary oedema and pleural effusion (not primarily respiratory but a common mimic).', null, '[{"point": "Any five (1 each): pulmonary tuberculosis (with tuberculous pleural effusion); lung cancer with post-obstructive pneumonia/ malignant effusion; pulmonary embolism with infarction; viral pneumonia including Covid-19; lung abscess/ empyema; (cardiac failure with pulmonary oedema and effusion; collapse of a lobe)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-case2', 6, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 60-year-old man presented with productive cough, fever and breathlessness for a duration of three days. He is a diabetic and hypertensive on treatment. The temperature was 38.8°C. His diabetes and hypertension is under control. There is no travel history within or outside the country. On examination of the chest, there was a decreased breath sounds on the left side of the chest with dullness on percussion.

7. How would you manage the patient including counselling? (10 marks)', '1. Assess severity: CURB-65 (confusion, urea, respiratory rate, BP, age 65 or more) and oxygen saturation. With diabetes, effusion and age 60 he should be admitted.
2. General care: oxygen to keep SpO2 94-98%; IV fluids if dehydrated; paracetamol for fever and pain; monitor temperature, pulse, BP, respiratory rate, SpO2, fluid balance and blood glucose.
3. Antibiotics (start early, after blood and sputum cultures): for moderate-severe community-acquired pneumonia, IV amoxicillin-clavulanate or ceftriaxone plus a macrolide (azithromycin or clarithromycin) or doxycycline, according to the national/ hospital guideline; change according to culture results (vancomycin or linezolid for MRSA); switch to oral when afebrile and improving; total 5-7 days for simple pneumonia, longer (2-6 weeks) for empyema.
4. Pleural effusion: diagnostic tap; if the fluid is purulent, has organisms or pH below 7.2 (complicated parapneumonic effusion or empyema), insert an intercostal chest drain; refer for surgery if it fails.
5. Comorbidities: control blood glucose (switch to or add insulin while acutely ill; stop metformin if severely unwell or renal impairment), continue antihypertensives unless hypotensive, thromboprophylaxis, chest physiotherapy, adequate nutrition and early mobilisation.
6. Follow-up: clinical review and a repeat chest X-ray after about 6 weeks to make sure the shadow has cleared (exclude underlying cancer or TB).
Counselling: explain the illness, the treatment and why admission is needed; take the full antibiotic course; good control of diabetes and blood pressure (medication, diet, glucose monitoring); stop smoking and alcohol if he uses them; get influenza (yearly) and pneumococcal vaccines; cough etiquette and hand hygiene; adequate fluids and nutrition; return at once if breathlessness, chest pain, confusion or high fever recur; keep follow-up appointments.', null, '[{"point": "Assess severity (CURB-65; age 60, diabetic, effusion) - admit; oxygen to SpO2 94-98%, IV fluids, antipyretic/ analgesic, monitor vitals, SpO2, glucose", "marks": 2}, {"point": "Antibiotics after cultures: e.g. IV amoxicillin-clavulanate or ceftriaxone plus a macrolide (azithromycin/ clarithromycin) or doxycycline; adjust to culture; switch to oral when improving; 5-7 days (longer if complicated/ empyema); MRSA - vancomycin", "marks": 3}, {"point": "Pleural effusion: diagnostic tap; complicated effusion/ empyema (pus, pH <7.2, organisms) - intercostal chest drain; comorbidities: insulin/ adjust diabetes drugs, continue antihypertensives, DVT prophylaxis, chest physiotherapy, nutrition; follow-up chest X-ray after 6 weeks", "marks": 2.5}, {"point": "Counselling: explain the illness and plan, complete the antibiotic course, control of diabetes and BP (diet, drugs, glucose monitoring), stop smoking/ alcohol, influenza and pneumococcal vaccination, hygiene/ cough etiquette, warning signs to return, follow-up", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-case2', 7, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 60-year-old man presented with productive cough, fever and breathlessness for a duration of three days. He is a diabetic and hypertensive on treatment. The temperature was 38.8°C. His diabetes and hypertension is under control. There is no travel history within or outside the country. On examination of the chest, there was a decreased breath sounds on the left side of the chest with dullness on percussion.

8. If the patient had come from a Covid-19 Red zone area how would you manage the patient? (5 marks)', 'A Red zone was a high-risk area with community transmission under the Covid-19 rules of 2020-2021. With fever, cough and breathlessness this patient must be treated as a suspected Covid-19 case:
1. Screen and triage at entry; give him a medical mask and move him to the flu clinic/ isolation area or isolation room.
2. Staff wear full PPE (N95 respirator, gown, gloves, eye protection), with hand hygiene and minimal staff contact; avoid aerosol-generating procedures where possible (nebulisers), or do them with precautions.
3. Test: rapid antigen test and RT-PCR (nasopharyngeal swab) as per national protocol; chest X-ray and oxygen saturation; inform the Covid-19 focal person/ rapid response team.
4. Treat in isolation without delay: oxygen, antibiotics for the bacterial pneumonia, glucose and BP control; if Covid-19 positive, manage according to the national Covid-19 clinical guideline (oxygen, steroids such as dexamethasone if hypoxic, thromboprophylaxis) and refer to the designated Covid-19 hospital/ ICU if severe. He is at high risk (age, diabetes, hypertension).
5. Disinfect the area and equipment, trace and quarantine contacts (attendants, staff), and report as required.', null, '[{"point": "Triage at the entrance and screening (symptoms, exposure); treat as suspected Covid-19 - mask the patient, isolate in a designated isolation/ flu area or room", "marks": 1.5}, {"point": "Health workers use full PPE (N95, gown, gloves, eye protection); test (rapid antigen and RT-PCR/ RT-PCR as per protocol); inform the Covid-19 focal person/ rapid response team", "marks": 1.5}, {"point": "Do not delay emergency care: resuscitate and manage in isolation; surgery/ procedures in the designated Covid-19 theatre or ward with infection-control measures; disinfection, contact tracing and quarantine of contacts, follow the national protocol", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-case2', 8, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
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
  values ('ME', 'passage', 'CASE II
A 60-year-old man presented with productive cough, fever and breathlessness for a duration of three days. He is a diabetic and hypertensive on treatment. The temperature was 38.8°C. His diabetes and hypertension is under control. There is no travel history within or outside the country. On examination of the chest, there was a decreased breath sounds on the left side of the chest with dullness on percussion.

9. What are the preventive measures to prevent the disease? (3 marks)', '1. Vaccination: pneumococcal vaccine and yearly influenza vaccine (and Covid-19 vaccine) for older people, diabetics and others with chronic illness; PCV and Hib vaccines for children in the national immunisation programme.
2. Healthy lifestyle and control of risk factors: stop smoking, avoid excess alcohol, keep diabetes and other chronic diseases well controlled, good nutrition.
3. Infection control: hand washing, cough etiquette and masks, avoid indoor air pollution (smoke from wood stoves) and overcrowding, good ventilation, and early treatment of respiratory infections.', null, '[{"point": "Vaccination: pneumococcal (PCV/ PPSV23) and yearly influenza vaccine (and Covid-19) for elderly, diabetics, chronic disease; childhood PCV and Hib", "marks": 1}, {"point": "Stop smoking, limit alcohol, good control of diabetes and other chronic diseases, good nutrition", "marks": 1}, {"point": "Hand hygiene, cough etiquette/ masks, avoid indoor smoke and overcrowding, good ventilation; early treatment of respiratory infections", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-case2', 9, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q9' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C2Q9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 60-year-old man presented with productive cough, fever and breathlessness for a duration of three days. He is a diabetic and hypertensive on treatment. The temperature was 38.8°C. His diabetes and hypertension is under control. There is no travel history within or outside the country. On examination of the chest, there was a decreased breath sounds on the left side of the chest with dullness on percussion.

10. List the five complications of the disease. (5 marks)', '1. Parapneumonic effusion and empyema. 2. Lung abscess. 3. Sepsis and septic shock (with bacteraemia). 4. Respiratory failure and acute respiratory distress syndrome (ARDS). 5. Pneumothorax or pyopneumothorax (bronchopleural fistula). Others: metastatic infection (pericarditis, endocarditis, meningitis, septic arthritis), acute kidney injury, uncontrolled hyperglycaemia or diabetic ketoacidosis in this diabetic, and delayed resolution.', null, '[{"point": "Any five (1 each): parapneumonic effusion/ empyema; lung abscess; sepsis/ septic shock; respiratory failure/ ARDS; pneumothorax/ pyopneumothorax; pericarditis/ endocarditis, meningitis (spread); acute kidney injury; diabetic ketoacidosis/ hyperglycaemia in a diabetic; organising pneumonia/ bronchiectasis", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-case2', 10, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q10' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q10';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 60-year-old man presented with productive cough, fever and breathlessness for a duration of three days. He is a diabetic and hypertensive on treatment. The temperature was 38.8°C. His diabetes and hypertension is under control. There is no travel history within or outside the country. On examination of the chest, there was a decreased breath sounds on the left side of the chest with dullness on percussion.

11. Which of the above complications need surgical intervention and how is it done? (5 marks)', 'Empyema (and complicated parapneumonic effusion or pyopneumothorax) needs surgical drainage; a lung abscess usually settles with antibiotics and postural drainage and needs surgery only rarely.
Intercostal chest drain (tube thoracostomy): explain and take consent; position the patient sitting or semi-reclined with the arm raised; mark the site with ultrasound - in the ''safe triangle'' (bounded by the lateral border of pectoralis major, the anterior border of latissimus dorsi and a line at the level of the nipple - usually the 4th/5th intercostal space in the mid-axillary line); clean and drape, infiltrate local anaesthetic; make an incision and bluntly dissect over the upper border of the rib (to avoid the neurovascular bundle) into the pleura; insert the tube (large or small bore), connect it to an underwater seal drain, secure it with sutures and confirm the position with a chest X-ray. Monitor drainage and swinging; intrapleural fibrinolytics (tissue plasminogen activator with DNase) may be used for loculated collections.
If the empyema does not drain or the lung does not expand (organised, thick peel): video-assisted thoracoscopic surgery (VATS) or open thoracotomy with debridement and decortication of the pleural peel. A lung abscess that fails to resolve may need percutaneous drainage or, rarely, lobectomy.', null, '[{"point": "Empyema/ complicated parapneumonic effusion (and pyopneumothorax): needs drainage", "marks": 1}, {"point": "Intercostal tube drainage: consent, ultrasound-guided, in the ''safe triangle'' (4th/ 5th intercostal space, mid-axillary line, just above the upper border of the rib), under local anaesthesia, connected to an underwater seal; chest X-ray to confirm position; intrapleural fibrinolytics (tPA + DNase) for loculations", "marks": 2.5}, {"point": "If drainage fails: video-assisted thoracoscopic surgery (VATS) or open thoracotomy with decortication; lung abscess not resolving - percutaneous drainage or lobectomy (rare)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, MBBS / Medicine", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mbbs2020-case2', 11, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'C2Q11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q11' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a patient bitten by a snake, the 20-minute whole blood clotting test (20WBCT) is used to detect', null, 'If blood in a clean dry glass tube has not clotted after 20 minutes, there is venom-induced consumption coagulopathy (viper envenoming) and antivenom is indicated; the test is repeated to monitor treatment.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Allergy to antivenom', false, 1), ('B', 'Acute kidney injury', false, 2), ('C', 'Venom-induced coagulopathy, typical of viper bites', true, 3), ('D', 'Neurotoxic paralysis, typical of krait bites', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT one of the components of the CURB-65 severity score for community-acquired pneumonia?', null, 'CURB-65: Confusion, Urea >7 mmol/L, Respiratory rate >=30/min, low Blood pressure (systolic <90 or diastolic <=60 mmHg) and age >=65 years. Heart rate is not included.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Respiratory rate of 30/min or more', false, 1), ('B', 'Heart rate above 100/min', true, 2), ('C', 'New confusion', false, 3), ('D', 'Blood urea above 7 mmol/L', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common site of ectopic pregnancy is the', null, 'About 95% of ectopic pregnancies are tubal, and most of these (about 70-80%) are in the ampulla.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ampulla of the fallopian tube', true, 1), ('B', 'Cervix', false, 2), ('C', 'Ovary', false, 3), ('D', 'Isthmus of the fallopian tube', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The earliest and most reliable clinical sign of acute compartment syndrome after a tibial fracture is', null, 'Severe pain, worse on passive stretch of the compartment''s muscles, is the earliest sign; loss of pulses, pallor and paralysis are late. Treatment is urgent fasciotomy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pallor of the foot', false, 1), ('B', 'Pain out of proportion to the injury, made worse by passive stretching of the muscles', true, 2), ('C', 'Complete paralysis of the limb', false, 3), ('D', 'Absent distal pulses', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In paracetamol overdose, liver damage is caused by the toxic metabolite', null, 'When glucuronidation and sulphation are saturated, more paracetamol is oxidised by cytochrome P450 to NAPQI; once glutathione is used up, NAPQI damages hepatocytes. N-acetylcysteine replenishes glutathione.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Glucuronide conjugate', false, 1), ('B', 'Sulphate conjugate', false, 2), ('C', 'Acetylsalicylic acid', false, 3), ('D', 'N-acetyl-p-benzoquinone imine (NAPQI)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The World Health Organization (2021) recommends which test as the preferred primary screening test for cervical cancer?', null, 'WHO (2021) recommends HPV DNA detection as the primary screening test (from age 30, every 5-10 years in the general population), with VIA or cytology where HPV testing is not yet available.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mbbs-medicine'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, MBBS / Medicine): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mbbs-medicine'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'HPV DNA test', true, 1), ('B', 'Serum CA-125', false, 2), ('C', 'Chest X-ray', false, 3), ('D', 'Colposcopy for every woman', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
commit;

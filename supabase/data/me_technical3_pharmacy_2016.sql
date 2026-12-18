-- ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'pharmacy', 'Pharmacy' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'pharmacy') is null then raise exception 'unknown specialisation pharmacy'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following beta blockers does not require dose adjustment in renal impairment?', null, 'Metoprolol is cleared by hepatic metabolism, so no renal dose change is needed; atenolol is renally excreted, and bisoprolol/nebivolol need lower doses in severe renal impairment.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bisoprolol', false, 1), ('B', 'Metoprolol', true, 2), ('C', 'Nevibolol', false, 3), ('D', 'Atenolol', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following should be known, to determine the loading dose of a drug?', null, 'Loading dose = Vd x target plasma concentration (divided by bioavailability for oral doses).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'AUC & peak plasma concentration', false, 1), ('B', 'Elimination half life & AUC', false, 2), ('C', 'Fraction of drug eliminated unchanged in urine', false, 3), ('D', 'Apparent volume of distribution & desired drug plasma concentration', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the third generation cephalosporins is highly protein bound?', null, 'Ceftriaxone is about 85-95% protein bound, which also gives its long half-life (once daily dosing).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ceftazidime', false, 1), ('B', 'Cefotaxime', false, 2), ('C', 'Ceftriaxone', true, 3), ('D', 'Cefpodoxme', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following antibiotic’s bactericidal effect is concentration-dependent?', null, 'Aminoglycosides such as amikacin kill in a concentration-dependent way (high peak/MIC); beta-lactams and vancomycin are time-dependent.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ampicillin', false, 1), ('B', 'Ceftazidime', false, 2), ('C', 'Vancomycin', false, 3), ('D', 'Amikacin', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following statements about olanzapine are correct, EXCEPT:', null, 'Olanzapine is licensed to treat mania; it is atypical, metabolised by CYP1A2 and causes weight gain.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It is metabolized by CYP450 oxidation.', false, 1), ('B', 'It is contraindicated in mania.', true, 2), ('C', 'It can cause weight gain.', false, 3), ('D', 'It is an atypical antipsychotic.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following antiviral agent is also useful in Parkinson’s disease?', null, 'Amantadine (an influenza A antiviral) releases dopamine and blocks NMDA receptors, so it helps Parkinson''s disease and dyskinesia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ganciclovir', false, 1), ('B', 'Amantadine', true, 2), ('C', 'Oseltamivir', false, 3), ('D', 'Ribaverin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a NOT a pro-drug?', null, 'Nifedipine is active as given; carbimazole (to methimazole), enalapril (to enalaprilat) and clopidogrel (to its thiol metabolite) are prodrugs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Clopidogrel', false, 1), ('B', 'Enalapril', false, 2), ('C', 'Nifedipine', true, 3), ('D', 'Carbimazole', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All the following statements pertaining to volume of distribution (VD) are true, EXCEPT:', null, 'Ionised drugs stay in plasma/ extracellular water and have a SMALLER Vd; the other statements are true.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Polar drugs have smaller VD', false, 1), ('B', 'Drugs which are highly protein bound have smaller VD', false, 2), ('C', 'Drugs with higher rate of ionization have larger VD', true, 3), ('D', 'Drugs with high lipid solubility have larger VD', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following interaction can lead to decrease in therapeutic effect of the either drug?', null, 'Rifampicin induces CYP3A4/2B6 and lowers nevirapine levels (risk of HIV treatment failure); the other pairs add toxicity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Erythromycin and fluconazole', false, 1), ('B', 'Rifampcin and nevirapine', true, 2), ('C', 'Simvastatin and gemfibrozil', false, 3), ('D', 'Alcohol and antihistamines', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mr. A 42/M, a type II diabetes patient is on following medication:
I. Metformin 1gm twice daily
II. Glipizide 5mg twice daily
III. Enalapril 5mg daily
IV. Atorvastatin 20mg daily
On his recent visit, his serum creatinine was found to be 1.5mg/dL, an increase by 0.3mg/dL in a month. Which drug is the chief suspect?', null, 'ACE inhibitors reduce efferent arteriolar tone and can raise creatinine; a rise of about 0.3 mg/dL (up to 30%) after starting points to enalapril.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'III', true, 1), ('B', 'I', false, 2), ('C', 'II', false, 3), ('D', 'IV', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not an indication of carbonic anhydrase inhibitors?', null, 'Acetazolamide is used for glaucoma, ocular hypertension and altitude sickness, not motion sickness.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Glaucoma', false, 1), ('B', 'Ocular hypertension', false, 2), ('C', 'Motion sickness', true, 3), ('D', 'Altitude sickness', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Following are the statements about Piperacillin
I. It is an unreidopencillin.
II. It is an extended-spectrum penicillin and act mainly against gram positive organisms.
III. It has anti-pseudomonal activity.
IV. It is usually combined with tazobactam.
V. It is available both as oral and parenteral formulations.
Which of the two statements above are FALSE?', null, 'Statement II is false (piperacillin is mainly for Gram-negatives including Pseudomonas) and V is false (it is given by injection only).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'I & III', false, 1), ('B', 'II & V', true, 2), ('C', 'III & IV', false, 3), ('D', 'I & II', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Decreased level of one of the following lipoproteins is associated with increased risk of acute coronary syndrome:', null, 'Low HDL (''good'' cholesterol) is a risk factor for coronary disease; high LDL, VLDL and triglycerides raise risk.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'LDL', false, 1), ('B', 'VLDL', false, 2), ('C', 'Triglyceride', false, 3), ('D', 'HDL', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following diuretics act mainly at the proximal renal tubule?', null, 'None of these: carbonic anhydrase inhibitors (and osmotic diuretics) act at the proximal tubule; loop diuretics act on the thick ascending limb, thiazides on the distal tubule, aldosterone antagonists on the collecting duct.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Aldosterone antagonist', false, 1), ('B', 'Thiazide diuretics', false, 2), ('C', 'Loop diuretics', false, 3), ('D', 'None', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is both substrate and inhibitor of CYP450?', null, 'Fluoxetine is metabolised by CYP2D6 and strongly inhibits CYP2D6; rifampicin and carbamazepine are inducers, warfarin is only a substrate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fluoxetine', true, 1), ('B', 'Rifampicin', false, 2), ('C', 'Warfarin', false, 3), ('D', 'Carbamazepine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All the following are risks associated Hormone Replacement Therapy, EXCEPT:', null, 'HRT protects against osteoporosis; it increases VTE, breast cancer and (in women over 65) dementia risk.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Osteoporosis', true, 1), ('B', 'Dementia', false, 2), ('C', 'Breast cancer', false, 3), ('D', 'Venous thromboembolism', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is an antidote for methanol poisoning?', null, 'Ethanol (or fomepizole) competes for alcohol dehydrogenase and stops methanol being converted to toxic formic acid.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ethylene glycol', false, 1), ('B', 'Ethanol', true, 2), ('C', 'Penicillamine', false, 3), ('D', 'Acetylcysteine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One of the following laxatives is also used for prophylaxis and treatment of hepatic encephalopathy:', null, 'Lactulose acidifies the colon, traps ammonia as ammonium and speeds transit, so it is used in hepatic encephalopathy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lactulose', true, 1), ('B', 'Bisacodyl', false, 2), ('C', 'Sennosides', false, 3), ('D', 'Ispaghula husk', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following anticancer agent is associated with high incidences of emetogenicity?', null, 'Cisplatin is highly emetogenic (over 90% of patients without prophylaxis).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bleomycin', false, 1), ('B', 'Cisplatin', true, 2), ('C', 'Etoposide', false, 3), ('D', 'Vincristine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following doses of cefixime is the most appropriate for treatment of uncomplicated gonorrhoea?', null, 'Cefixime 400 mg as a single oral dose (given with azithromycin in current guidelines).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '400mg twice daily for 5 days, orally', false, 1), ('B', '400mgy twice daily for 5 days, by IM injection', false, 2), ('C', '400mg single dose, orally', true, 3), ('D', '400mg single dose, by IM injection', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following antifungal agents do not contain triazole ring in its chemical structure?', null, 'Clotrimazole is an imidazole (two nitrogens in the azole ring); fluconazole, posaconazole and voriconazole are triazoles.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Clotrimazole', true, 1), ('B', 'Fluconazole', false, 2), ('C', 'Posaconazole', false, 3), ('D', 'Voriconazole', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Goldbeater’s skin test is an identification test for which of the following class of compounds?', null, 'Tannins precipitate proteins, so they ''tan'' goldbeater''s skin (animal membrane), which turns brown/black with ferrous sulphate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Glycosides', false, 1), ('B', 'Monoterpenes', false, 2), ('C', 'Alkaloids', false, 3), ('D', 'Tannins', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT a criteria that an over-the-counter drug must satisfy:', null, 'OTC medicines must be safe, effective and suitable for self-care; low price is not a criterion.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It must be useful in conditions that the patients can mange without supervision of a health professional.', false, 1), ('B', 'It must be effective', false, 2), ('C', 'It must be cheap', true, 3), ('D', 'It must be safe', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '“Testing of drug is done on healthy volunteers, often in sub-therapeutic dose to check whether the drug is safe for check of efficacy”. Which of the following phases of clinical trial correlates well with the statement?', null, 'Phase I: first in humans, small numbers of healthy volunteers, low doses, to test safety, tolerability and pharmacokinetics.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Phase III', false, 1), ('B', 'Phase IV', false, 2), ('C', 'Phase II', false, 3), ('D', 'Phase I', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe the mechanism of action of NSAIDs. Enlist (at least 4 each) their indications and class-related adverse effects, respectively. (3 + 2)', 'Mechanism (3 marks): NSAIDs inhibit the cyclo-oxygenase enzymes COX-1 and COX-2, which convert arachidonic acid (released from membrane phospholipids by phospholipase A2) into prostaglandin H2 and then into prostaglandins (PGE2, PGI2) and thromboxane A2. Less PGE2 and PGI2 at the site of injury reduces vasodilatation, oedema and sensitisation of pain nerve endings (anti-inflammatory and analgesic effect); less PGE2 in the hypothalamus lowers the raised temperature set point in fever (antipyretic effect). COX-1 is the ''housekeeping'' enzyme that protects the stomach lining, keeps renal blood flow in volume depletion and makes platelet thromboxane, so blocking it causes the typical adverse effects; COX-2 is induced in inflammation, and selective COX-2 inhibitors (celecoxib, etoricoxib) cause fewer GI ulcers but more thrombotic risk. Most NSAIDs inhibit COX reversibly; aspirin acetylates it irreversibly, so its antiplatelet effect lasts for the life of the platelet (7-10 days).
Indications (1 mark): mild to moderate pain (musculoskeletal, dental, headache, dysmenorrhoea, postoperative), inflammatory joint disease (rheumatoid arthritis, osteoarthritis flares, ankylosing spondylitis), acute gout, fever, renal and biliary colic, low-dose aspirin for prevention of myocardial infarction and stroke, and indomethacin/ ibuprofen for closure of patent ductus arteriosus.
Class adverse effects (1 mark): dyspepsia, gastric and duodenal ulcers and GI bleeding; acute kidney injury, sodium and water retention, oedema and hyperkalaemia (worse with ACE inhibitors and diuretics); worsening of hypertension and heart failure and increased risk of myocardial infarction and stroke; prolonged bleeding; bronchospasm in aspirin-sensitive asthma; skin rashes and hypersensitivity; Reye''s syndrome with aspirin in children.', null, '[{"point": "Mechanism: inhibit cyclo-oxygenase (COX-1 and COX-2), reducing conversion of arachidonic acid to prostaglandins, prostacyclin and thromboxane", "marks": 1.5}, {"point": "Link to effects: less PGE2 gives analgesic, anti-inflammatory and antipyretic action (hypothalamic set point); COX-1 inhibition causes GI/ renal/ platelet effects, COX-2 selectivity (coxibs) spares the gut; aspirin acetylates COX irreversibly", "marks": 1.5}, {"point": "Indications (any 4): pain (musculoskeletal, dental, dysmenorrhoea, postoperative), inflammatory arthritis (RA, OA, ankylosing spondylitis), acute gout, fever, renal colic, low-dose aspirin for antiplatelet prophylaxis, PDA closure in neonates", "marks": 1}, {"point": "Adverse effects (any 4): dyspepsia, peptic ulcer and GI bleeding; renal impairment, sodium and fluid retention, hyperkalaemia; raised blood pressure and cardiovascular thrombotic risk; bleeding (platelet effect); bronchospasm in aspirin-sensitive asthma; hypersensitivity; Reye''s syndrome with aspirin in children", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are “Drug enantiomers”? Discuss with a suitable example, the role of enantiomers in pharmacology. (2 + 3)', 'Drug enantiomers (2 marks): many drugs contain a chiral centre, usually a carbon atom bonded to four different groups. Such a molecule exists as two stereoisomers that are non-superimposable mirror images of each other, like the left and right hands - these are enantiomers. They have the same formula, the same physical and chemical properties in a non-chiral setting, but rotate plane-polarised light in opposite directions (dextro/ laevo, or R and S by the Cahn-Ingold-Prelog rules). A 50:50 mixture is a racemate, and many older drugs are marketed as racemates.
Role in pharmacology (3 marks): receptors, enzymes and transport proteins are themselves chiral, so the two enantiomers of a drug can behave as different drugs. (1) Pharmacodynamics: one enantiomer (the eutomer) may carry most of the activity while the other (the distomer) is inactive, antagonistic or toxic - for example S-warfarin is 3-5 times more potent than R-warfarin; levosalbutamol (R) is the active bronchodilator; S-citalopram (escitalopram) gives the SSRI effect. (2) Pharmacokinetics: enantiomers may be absorbed, bound, metabolised and excreted differently - S-warfarin is metabolised by CYP2C9 and R-warfarin by CYP3A4/1A2, which explains different interactions (e.g. amiodarone, fluconazole); inactive R-ibuprofen is partly converted to active S-ibuprofen in the body. (3) Toxicity: thalidomide - the R form is sedative while the S form is teratogenic (phocomelia), and because they interconvert in the body even a pure enantiomer would not have been safe. (4) ''Chiral switch'': single-enantiomer products such as esomeprazole, levocetirizine, levofloxacin and escitalopram are developed to give a cleaner profile, a lower dose or a new patent. Regulators therefore ask manufacturers to study each enantiomer of a new chiral drug.', null, '[{"point": "Definition: a pair of stereoisomers of a chiral drug (asymmetric carbon) that are non-superimposable mirror images; same formula and physical properties but rotate plane-polarised light in opposite directions (R/S, d/l); racemate = 50:50 mixture", "marks": 2}, {"point": "Role: enantiomers can differ in receptor binding (potency/ efficacy), metabolism and toxicity because receptors and enzymes are chiral", "marks": 1}, {"point": "Example(s) explained: e.g. thalidomide (R sedative, S teratogenic, interconvert in vivo); S-warfarin 3-5x more potent, metabolised by CYP2C9; S-citalopram/ escitalopram, esomeprazole, levocetirizine, levosalbutamol - chiral switch to the active enantiomer; S-ibuprofen active with R to S conversion", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What do you understand by the term P-drug? How do you distinguish P drugs from the concept of Essential drugs? What are the benefits of having P-drugs? (1+ 2 + 2)', 'P-drug (1 mark): the term comes from the WHO Guide to Good Prescribing. A P-drug (''personal drug'') is the drug a prescriber has selected in advance, after a careful comparison of efficacy, safety, suitability and cost, to prescribe regularly as first choice for a given condition - including the active substance, dosage form, dosage schedule and duration of treatment.
P-drugs versus essential drugs (2 marks): essential medicines are selected at national or institutional level (for example Bhutan''s National Essential Medicines List) to meet the priority health needs of the whole population; the list is decided by a committee using public-health relevance, evidence of efficacy and safety and comparative cost-effectiveness, and it guides procurement and supply. P-drugs are selected by the individual prescriber for his own practice and patients; they are usually chosen from the essential medicines list, but the choice is narrower (one drug for one indication) and more detailed (form, dose, duration), and it reflects the prescriber''s own experience and patient group. One is a public list for supply; the other is a personal formulary for prescribing.
Benefits (2 marks): the prescriber knows the P-drug thoroughly - dose, adverse effects, contraindications and interactions - so prescribing is quicker, more consistent and safer; repeated weighing of options for every patient is avoided; it promotes rational, evidence-based and economical prescribing; fewer different medicines are needed, which helps stock management; and, because the choice is checked for suitability in each patient (the next step of the WHO process), it can be changed when the patient''s condition requires.', null, '[{"point": "P-drug (personal drug, WHO Guide to Good Prescribing): the drug a prescriber has chosen in advance to prescribe regularly for a given condition, after comparing efficacy, safety, suitability and cost", "marks": 1}, {"point": "Difference: essential medicines are chosen at national/ institutional level for the needs of the population (public health relevance, efficacy, safety, cost-effectiveness) - a list; P-drugs are chosen by the individual prescriber, usually from the essential list, for a specific indication, with dosage form, schedule and duration, fitting his own patients and experience", "marks": 2}, {"point": "Benefits: rational prescribing; prescriber knows the drug well (dose, ADRs, interactions) so fewer errors; saves time; consistency and lower cost; fewer drugs to stock; basis for teaching and for checking the ''step'' of suitability for each patient", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What do you understand by the term “Bioequivalence”? Discuss the setting in which principle of bioequivalence is applied. (2 + 3)', 'Bioequivalence (2 marks): two medicinal products are bioequivalent when they are pharmaceutically equivalent (same active substance, strength and dosage form) or pharmaceutical alternatives, and their bioavailability - the rate and extent to which the active substance reaches the systemic circulation - is so similar after the same molar dose that their efficacy and safety can be expected to be essentially the same. It is shown in a crossover study, usually in healthy volunteers, by comparing the peak concentration (Cmax) and the area under the plasma concentration-time curve (AUC); the 90% confidence interval for the ratio of test to reference should lie within 80-125% (narrower limits, e.g. 90-111%, for narrow therapeutic index drugs).
Settings (3 marks): (1) Registration of generic medicines: a generic manufacturer submits a bioequivalence study against the innovator (reference) product instead of repeating clinical trials, so its efficacy and safety can be accepted (abridged registration). (2) Interchangeability: bioequivalent products can be substituted for each other in dispensing and in public procurement (tenders), which lowers cost - important for national programmes. (3) Post-approval changes: a significant change in formulation, excipients, manufacturing process, site or batch scale, or a new strength or dosage form, needs bioequivalence with the earlier product. (4) Biowaivers: for immediate-release products of highly soluble (BCS class I, sometimes III) drugs, comparative in vitro dissolution can replace an in vivo study. (5) Clinical concern: switching brands of narrow therapeutic index drugs (phenytoin, carbamazepine, levothyroxine, ciclosporin, warfarin) depends on proven bioequivalence, and therapeutic drug monitoring may be advised after a switch.', null, '[{"point": "Definition: two pharmaceutically equivalent (or alternative) products are bioequivalent when the rate and extent of absorption of the active ingredient (Cmax, AUC; Tmax) do not differ significantly when given at the same molar dose under similar conditions - 90% confidence interval of the test/ reference ratio within 80-125%", "marks": 2}, {"point": "Settings: approval/ registration of generic medicines (abridged dossier) against the innovator reference product; generic substitution and procurement of interchangeable products", "marks": 1.5}, {"point": "Other settings: change of formulation, manufacturing process, site or scale-up; new strengths/ dosage forms; BCS-based biowaivers (in vitro dissolution) for highly soluble drugs; narrow therapeutic index drugs (tighter limits)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A 78 year old man was admitted to hospital with symptoms of nausea and excessive diarrhoea, which started since three days ago. Medicines on admission included the following:
i. Digoxin 0.25mg once in the morning
ii. Enalapril 5mg twice daily
iii. Furosemide 40mg twice daily
iv. Erythromycin 500mg four times daily (started 5 days ago)
v. Fluoxetine 40mg once daily
His past medical history included heart failure, anxiety and depression.
On admission, he was found to be confused. He was frequently passing loose stools and vomited on one occasion. He appeared dehydrated and lethargic. His blood pressure was 130/80 mmHg and his pulse was regular at 96 beats per minute. His body temperature was 37.8 degree Celsius.
His laboratory investigations revealed the following data (reference range in brackets):
Haemoglobin 13.5g/dL (13.0-18.0)
WBC 15.2 x 10^9/L (4 x 11 x 10^9)
Platelets 250 x 10^9/L (150 – 450 x 10^9)
Plasma sodium 145mmol/L (135 -145)
Plasma potassium 4.5mmol/L (3.5 – 5)
Plasma urea 19.5mmol/L (3.3 – 6)
Plasma creatinine 4.1mg/dL (0.8 – 1.4)
Plasma glucose (random) 131mg/dL (110 - 160)
Alkaline phosphatise 165IU/L (<140)
Alkaline aminotransferase 47IU/L (<59)
Bilirubin 15µmol/L (<59)
An initial diagnosis of acute renal failure secondary to dehydration was made. He was started on intravenous sodium chloride 0.9%, 500ml every 4 hours.

(i) Which of the above laboratory test data is relevant to the diagnosis of acute renal failure? (2)
(ii) Explain the link between acute renal failure and diarrhoea? (3)
(iii) What do you think is the probable cause of diarrhoea? Could it be drug induced? If so, discuss the possible drug related cause(s)? (6) (11 marks)', '(i) The relevant tests are the plasma urea (19.5 mmol/L, more than three times the upper limit) and plasma creatinine (4.1 mg/dL, about three times normal). A urea rising more than creatinine suggests a pre-renal cause such as dehydration; the plasma sodium at the top of the range (145 mmol/L) supports water loss.
(ii) Three days of profuse diarrhoea and vomiting remove water and sodium from the body, so the circulating volume falls. The kidneys receive less blood, the glomerular filtration pressure drops and the GFR falls - pre-renal acute kidney injury. In this man two of his medicines make it worse: furosemide keeps removing salt and water, and enalapril blocks angiotensin II, which normally constricts the efferent arteriole to keep filtration going when perfusion is low. If the poor perfusion continues, the tubules become ischaemic and acute tubular necrosis (intrinsic AKI) can follow.
(iii) The diarrhoea is probably drug-induced. Erythromycin was started five days ago, two days before the diarrhoea began: it stimulates motilin receptors in the gut and commonly causes cramps, nausea and diarrhoea; like any antibiotic it can also cause antibiotic-associated diarrhoea and Clostridioides difficile infection, which fits his low-grade fever (37.8°C) and raised white cell count (15.2 x 10^9/L) - a stool sample for C. difficile toxin should be sent. Digoxin toxicity is another strong possibility: nausea, vomiting, diarrhoea, confusion and lethargy are classic symptoms; erythromycin increases digoxin levels (inhibits P-glycoprotein and kills the gut bacteria that inactivate digoxin), and the falling GFR further reduces digoxin excretion, so a serum digoxin level and ECG are needed. Fluoxetine (SSRI) can also cause diarrhoea and nausea. An infective gastroenteritis should still be excluded by stool examination.', null, '[{"point": "(i) Raised plasma urea 19.5 mmol/L and creatinine 4.1 mg/dL (high urea:creatinine ratio suggests pre-renal); high-normal sodium 145 supports dehydration", "marks": 2}, {"point": "(ii) Diarrhoea and vomiting cause loss of water and sodium -> hypovolaemia -> reduced renal perfusion and GFR -> pre-renal AKI; worsened by furosemide (more fluid loss) and enalapril (removes efferent arteriolar compensation); prolonged hypoperfusion can cause acute tubular necrosis", "marks": 3}, {"point": "(iii) Likely drug-induced: erythromycin (motilin-receptor agonist, increases gut motility; started 5 days before diarrhoea) and antibiotic-associated/ Clostridioides difficile diarrhoea (fever 37.8, WBC 15.2 - send stool for C. difficile toxin); digoxin toxicity (nausea, vomiting, diarrhoea, confusion) made likely by erythromycin raising digoxin levels (P-gp inhibition, less gut inactivation) and by renal failure; SSRIs (fluoxetine) also cause diarrhoea; infective gastroenteritis to be excluded", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 11,
    1188, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 Guidelines for the diagnosis and treatment of acute and chronic heart failure https://academic.oup.com/eurheartj/article/42/36/3599/6358045"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2016-case1', 1, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A 78 year old man was admitted to hospital with symptoms of nausea and excessive diarrhoea, which started since three days ago. Medicines on admission included the following:
i. Digoxin 0.25mg once in the morning
ii. Enalapril 5mg twice daily
iii. Furosemide 40mg twice daily
iv. Erythromycin 500mg four times daily (started 5 days ago)
v. Fluoxetine 40mg once daily
His past medical history included heart failure, anxiety and depression.
On admission, he was found to be confused. He was frequently passing loose stools and vomited on one occasion. He appeared dehydrated and lethargic. His blood pressure was 130/80 mmHg and his pulse was regular at 96 beats per minute. His body temperature was 37.8 degree Celsius.
His laboratory investigations revealed the following data (reference range in brackets):
Haemoglobin 13.5g/dL (13.0-18.0)
WBC 15.2 x 10^9/L (4 x 11 x 10^9)
Platelets 250 x 10^9/L (150 – 450 x 10^9)
Plasma sodium 145mmol/L (135 -145)
Plasma potassium 4.5mmol/L (3.5 – 5)
Plasma urea 19.5mmol/L (3.3 – 6)
Plasma creatinine 4.1mg/dL (0.8 – 1.4)
Plasma glucose (random) 131mg/dL (110 - 160)
Alkaline phosphatise 165IU/L (<140)
Alkaline aminotransferase 47IU/L (<59)
Bilirubin 15µmol/L (<59)
An initial diagnosis of acute renal failure secondary to dehydration was made. He was started on intravenous sodium chloride 0.9%, 500ml every 4 hours.

(iv) Enlist the causes of acute renal failure. (5)
(v) Describe the role of digoxin, enalapril and furosemide in treatment of heart failure. (8) (13 marks)', '(iv) Causes of acute renal failure (acute kidney injury): Pre-renal (reduced renal perfusion): hypovolaemia from diarrhoea, vomiting, haemorrhage, burns or excessive diuretics; hypotension and shock (septic, cardiogenic); severe heart failure; renal artery stenosis; and drugs that impair renal autoregulation (NSAIDs, ACE inhibitors, ARBs), especially in combination with diuretics. Intrinsic (renal): acute tubular necrosis from prolonged ischaemia or nephrotoxins (aminoglycosides, iodinated contrast, cisplatin, amphotericin B, myoglobin from rhabdomyolysis); acute glomerulonephritis and vasculitis; acute interstitial nephritis (penicillins, cephalosporins, PPIs, NSAIDs); haemolytic uraemic syndrome. Post-renal (obstruction): benign prostatic hypertrophy, stones, tumours of the bladder/ prostate/ cervix, retroperitoneal fibrosis and blocked urinary catheters.
(v) Digoxin: a cardiac glycoside that inhibits the Na+/K+-ATPase pump of myocardial cells; intracellular sodium rises, less calcium is removed by the Na+/Ca2+ exchanger, and the stored calcium increases the force of contraction (positive inotrope). It also increases vagal tone and slows AV-node conduction, so it controls the ventricular rate in atrial fibrillation. In heart failure with reduced ejection fraction it relieves symptoms and reduces hospital admissions but does not reduce mortality, so it is an add-on for patients still symptomatic on optimal therapy or with AF. It has a narrow therapeutic index; toxicity is increased by hypokalaemia, renal impairment, old age and interacting drugs (erythromycin, amiodarone, verapamil).
Enalapril: an ACE inhibitor that stops angiotensin I being converted to angiotensin II and reduces bradykinin breakdown. This dilates arterioles and veins (reducing afterload and preload), lowers aldosterone (less salt and water retention), reduces sympathetic activity and slows adverse remodelling of the ventricle. ACE inhibitors are first-line, disease-modifying therapy in heart failure with reduced ejection fraction: they reduce mortality and hospital admissions. They are started at a low dose and titrated up, with checks of blood pressure, creatinine and potassium; they are withheld temporarily in dehydration or acute kidney injury, as now.
Furosemide: a loop diuretic that blocks the Na+/K+/2Cl- co-transporter in the thick ascending limb of the loop of Henle, producing a strong diuresis. It relieves fluid overload - pulmonary congestion (breathlessness, orthopnoea) and peripheral oedema - and given intravenously it also dilates veins in acute pulmonary oedema. It improves symptoms but does not improve survival, so the lowest dose that keeps the patient free of congestion is used, and the dose is reduced or stopped when the patient is dehydrated. It causes hypokalaemia, hyponatraemia, hypomagnesaemia, dehydration and pre-renal kidney injury, and low potassium increases the risk of digoxin toxicity.', null, '[{"point": "(iv) Pre-renal: hypovolaemia (diarrhoea, vomiting, haemorrhage, burns, diuretics), hypotension/ shock, heart failure, sepsis, renal artery stenosis, drugs reducing renal perfusion (NSAIDs, ACEI/ ARB)", "marks": 2}, {"point": "(iv) Intrinsic: acute tubular necrosis (prolonged ischaemia, nephrotoxins - aminoglycosides, contrast, cisplatin, amphotericin), glomerulonephritis, acute interstitial nephritis (penicillins, PPIs, NSAIDs), rhabdomyolysis, vasculitis; post-renal: obstruction - prostatic hypertrophy, stones, tumours, blocked catheter", "marks": 3}, {"point": "(v) Digoxin: inhibits Na+/K+-ATPase, raises intracellular calcium -> positive inotrope; slows AV conduction (vagal) - for rate control in AF with HF and for symptoms in HFrEF; reduces hospital admissions, no mortality benefit; narrow therapeutic index", "marks": 2.5}, {"point": "(v) Enalapril: ACE inhibitor - blocks angiotensin II formation, reduces afterload and preload, aldosterone and sympathetic activation, prevents remodelling; first-line in HFrEF, reduces mortality and admissions; titrate up, monitor creatinine and potassium", "marks": 3}, {"point": "(v) Furosemide: loop diuretic (Na-K-2Cl inhibitor) - relieves congestion and oedema (breathlessness, ankle swelling), venodilator in acute pulmonary oedema; symptomatic only, no mortality benefit; use lowest dose keeping euvolaemia; watch electrolytes, renal function", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 13,
    1404, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 Guidelines for the diagnosis and treatment of acute and chronic heart failure https://academic.oup.com/eurheartj/article/42/36/3599/6358045"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2016-case1', 2, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A 78 year old man was admitted to hospital with symptoms of nausea and excessive diarrhoea, which started since three days ago. Medicines on admission included the following:
i. Digoxin 0.25mg once in the morning
ii. Enalapril 5mg twice daily
iii. Furosemide 40mg twice daily
iv. Erythromycin 500mg four times daily (started 5 days ago)
v. Fluoxetine 40mg once daily
His past medical history included heart failure, anxiety and depression.
On admission, he was found to be confused. He was frequently passing loose stools and vomited on one occasion. He appeared dehydrated and lethargic. His blood pressure was 130/80 mmHg and his pulse was regular at 96 beats per minute. His body temperature was 37.8 degree Celsius.
His laboratory investigations revealed the following data (reference range in brackets):
Haemoglobin 13.5g/dL (13.0-18.0)
WBC 15.2 x 10^9/L (4 x 11 x 10^9)
Platelets 250 x 10^9/L (150 – 450 x 10^9)
Plasma sodium 145mmol/L (135 -145)
Plasma potassium 4.5mmol/L (3.5 – 5)
Plasma urea 19.5mmol/L (3.3 – 6)
Plasma creatinine 4.1mg/dL (0.8 – 1.4)
Plasma glucose (random) 131mg/dL (110 - 160)
Alkaline phosphatise 165IU/L (<140)
Alkaline aminotransferase 47IU/L (<59)
Bilirubin 15µmol/L (<59)
An initial diagnosis of acute renal failure secondary to dehydration was made. He was started on intravenous sodium chloride 0.9%, 500ml every 4 hours.

(vi) What are the other antihypertensives that can be used in heat failure? Discuss in sufficient detail, at least three of them. (6)
(vii) To what pharmacological category does fluoxetine belong? Why do you think the patient is receiving it? (3)
(viii) Do you see any significant drug interaction in his prescription? If so, describe the scenario of drug interaction. What changes would you recommend in the prescription? (6) (15 marks)', '(vi) Other antihypertensive drugs used in heart failure (with reduced ejection fraction): (1) Beta-blockers - bisoprolol, carvedilol and metoprolol succinate (nebivolol in older patients). They block the harmful chronic sympathetic stimulation, slow the heart rate, reduce arrhythmias and sudden death, and improve ejection fraction and survival. They are started at a very low dose when the patient is stable and euvolaemic and increased slowly every 2-4 weeks. (2) Angiotensin receptor blockers - candesartan, losartan, valsartan - are used when an ACE inhibitor causes cough or angioedema; they block the AT1 receptor and give similar benefits. The angiotensin receptor-neprilysin inhibitor sacubitril-valsartan is now recommended in place of an ACE inhibitor for symptomatic patients, because blocking neprilysin increases natriuretic peptides and further reduces deaths and admissions (36 hours'' gap after stopping an ACE inhibitor). (3) Mineralocorticoid receptor antagonists - spironolactone and eplerenone - block aldosterone, reducing fibrosis, sodium retention and potassium loss; added to ACE inhibitor/ beta-blocker they reduce mortality; potassium and creatinine must be monitored (hyperkalaemia), and spironolactone can cause gynaecomastia. (4) Hydralazine with isosorbide dinitrate - arterial plus venous dilatation - for patients who cannot take ACE inhibitors/ ARBs (e.g. renal failure, hyperkalaemia). Non-dihydropyridine calcium channel blockers (verapamil, diltiazem) are negatively inotropic and should be avoided; amlodipine is neutral and can be used only for blood pressure or angina. (SGLT2 inhibitors - dapagliflozin, empagliflozin - are now also recommended for all patients with HFrEF.)
(vii) Fluoxetine is a selective serotonin reuptake inhibitor (SSRI) antidepressant. He is receiving it for his depression and anxiety disorder recorded in his past history; SSRIs are first-line for both and are preferred over tricyclic antidepressants in heart disease because they have little effect on cardiac conduction and blood pressure.
(viii) Yes. (1) Erythromycin and digoxin: erythromycin inhibits P-glycoprotein (less renal and biliary secretion of digoxin) and kills the gut bacteria (Eggerthella lenta) that inactivate digoxin, so digoxin levels rise; with his acute renal failure, which further reduces digoxin clearance, he is at high risk of digoxin toxicity - his nausea, vomiting, diarrhoea, confusion and lethargy fit this. (2) Erythromycin and fluoxetine (and electrolyte changes) both prolong the QT interval and erythromycin inhibits CYP3A4, raising the risk of arrhythmias. (3) Furosemide and enalapril in a dehydrated patient worsen pre-renal kidney injury; furosemide-induced hypokalaemia would also make digoxin more toxic. Recommendations: stop erythromycin (if an antibiotic is still needed choose one without these interactions, and treat C. difficile if the stool test is positive); withhold digoxin and measure the serum digoxin level, potassium and an ECG - restart later at a reduced dose (e.g. 62.5-125 micrograms daily in an elderly man with poor renal function) if still needed; withhold furosemide and enalapril while he is dehydrated and his kidneys recover, then restart at low doses with monitoring; review fluoxetine 40 mg (a lower dose is often enough in the elderly; check sodium and QT). Monitor fluid balance, renal function and electrolytes daily.', null, '[{"point": "(vi) Beta-blockers (bisoprolol, carvedilol, metoprolol succinate): reduce sympathetic drive, heart rate, arrhythmias and mortality; start low, titrate slowly when euvolaemic", "marks": 1.5}, {"point": "(vi) ARBs (losartan, candesartan, valsartan) if ACE inhibitor not tolerated (cough/ angioedema); ARNI sacubitril-valsartan replaces ACEI in symptomatic HFrEF; mineralocorticoid antagonists (spironolactone, eplerenone) reduce mortality - monitor potassium", "marks": 3}, {"point": "(vi) Hydralazine + isosorbide dinitrate (when ACEI/ ARB contraindicated, e.g. renal failure); avoid non-dihydropyridine CCBs (verapamil, diltiazem); amlodipine only for BP/ angina, neutral", "marks": 1.5}, {"point": "(vii) Selective serotonin reuptake inhibitor (SSRI) antidepressant", "marks": 1}, {"point": "(vii) For his depression and anxiety (past history); SSRIs are first-line and safer than tricyclics in heart disease", "marks": 2}, {"point": "(viii) Erythromycin + digoxin: erythromycin raises digoxin levels (P-gp inhibition, reduced gut flora metabolism) - with renal failure, risk of digoxin toxicity (nausea, diarrhoea, confusion, arrhythmia); erythromycin + fluoxetine: both prolong QT; furosemide + enalapril in dehydration worsen pre-renal AKI; furosemide-induced hypokalaemia would add to digoxin toxicity", "marks": 3.5}, {"point": "(viii) Changes: stop erythromycin (choose a non-interacting antibiotic if still needed, treat C. difficile if confirmed); withhold digoxin and check level, ECG, potassium; withhold furosemide and enalapril until rehydrated and renal function recovers, then restart at low dose; review fluoxetine dose (40 mg in the elderly; hyponatraemia, QT); monitor daily", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 Guidelines for the diagnosis and treatment of acute and chronic heart failure https://academic.oup.com/eurheartj/article/42/36/3599/6358045"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2016-case1', 3, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A 78 year old man was admitted to hospital with symptoms of nausea and excessive diarrhoea, which started since three days ago. Medicines on admission included the following:
i. Digoxin 0.25mg once in the morning
ii. Enalapril 5mg twice daily
iii. Furosemide 40mg twice daily
iv. Erythromycin 500mg four times daily (started 5 days ago)
v. Fluoxetine 40mg once daily
His past medical history included heart failure, anxiety and depression.
On admission, he was found to be confused. He was frequently passing loose stools and vomited on one occasion. He appeared dehydrated and lethargic. His blood pressure was 130/80 mmHg and his pulse was regular at 96 beats per minute. His body temperature was 37.8 degree Celsius.
His laboratory investigations revealed the following data (reference range in brackets):
Haemoglobin 13.5g/dL (13.0-18.0)
WBC 15.2 x 10^9/L (4 x 11 x 10^9)
Platelets 250 x 10^9/L (150 – 450 x 10^9)
Plasma sodium 145mmol/L (135 -145)
Plasma potassium 4.5mmol/L (3.5 – 5)
Plasma urea 19.5mmol/L (3.3 – 6)
Plasma creatinine 4.1mg/dL (0.8 – 1.4)
Plasma glucose (random) 131mg/dL (110 - 160)
Alkaline phosphatise 165IU/L (<140)
Alkaline aminotransferase 47IU/L (<59)
Bilirubin 15µmol/L (<59)
An initial diagnosis of acute renal failure secondary to dehydration was made. He was started on intravenous sodium chloride 0.9%, 500ml every 4 hours.

(ix) Which drug (that the patient is on) can cause serotonin syndrome? What are the symptoms? (5)
(x) Do you think the patient will need anti-diarrhoeal agent? If so, recommend an anti-diarrhoeal agent appropriate to his condition. (4)
(xi) What parameters should be monitored in patients with heart failure (2) (11 marks)', '(ix) Fluoxetine, an SSRI, can cause serotonin syndrome, especially when combined with other serotonergic drugs (tramadol, pethidine, MAO inhibitors, linezolid, triptans, St John''s wort) or when its levels rise. Serotonin syndrome is a triad: (1) mental-status changes - agitation, restlessness, anxiety, confusion; (2) autonomic instability - fever, sweating, tachycardia, labile blood pressure, flushing, diarrhoea, dilated pupils; (3) neuromuscular hyperactivity - tremor, hyperreflexia, inducible and ocular clonus, myoclonus and muscle rigidity. Severe cases have hyperthermia above 40°C, seizures, rhabdomyolysis and can be fatal. Treatment is stopping the drug, supportive care, benzodiazepines and, if needed, cyproheptadine.
(x) He does not need an antidiarrhoeal drug routinely. The priority is to replace the lost fluid and electrolytes (the IV sodium chloride already started, then oral rehydration salts) and to remove the likely cause - stopping erythromycin and correcting digoxin toxicity. Because an infective cause, including Clostridioides difficile, has not been excluded (fever, raised white cells), antimotility agents such as loperamide should be avoided: they slow the clearance of toxins and can precipitate toxic megacolon. If the stool test confirms C. difficile, treat with oral vancomycin 125 mg four times daily for 10 days (fidaxomicin, or metronidazole where these are not available). If infection is excluded and the diarrhoea persists after the cause is removed, a short course of loperamide (2 mg after each loose stool, maximum 16 mg a day) may be used with caution.
(xi) Monitoring in heart failure: symptoms and functional class (breathlessness, orthopnoea, exercise tolerance), daily body weight and fluid balance, peripheral oedema and chest signs; blood pressure (including postural) and heart rate/ rhythm; renal function (creatinine, urea, eGFR) and electrolytes (potassium, sodium, magnesium), especially after dose changes of ACE inhibitors, diuretics and aldosterone antagonists; serum digoxin level when toxicity is suspected; ECG; and adherence to medicines, salt and fluid advice.', null, '[{"point": "(ix) Fluoxetine (SSRI) - risk increased with other serotonergic drugs (tramadol, MAOIs, linezolid, triptans) or CYP inhibition", "marks": 1}, {"point": "(ix) Symptoms (triad): mental changes - agitation, confusion, anxiety; autonomic - fever, sweating, tachycardia, BP changes, diarrhoea, mydriasis; neuromuscular - tremor, hyperreflexia, clonus (inducible/ ocular), myoclonus, rigidity; severe: hyperthermia, seizures", "marks": 4}, {"point": "(x) Not routinely: first correct fluid and electrolyte loss (IV saline, oral rehydration salts) and stop the cause (erythromycin); antimotility agents should be avoided while infective/ C. difficile diarrhoea is possible (risk of toxic megacolon); if C. difficile confirmed treat with oral vancomycin (or fidaxomicin/ metronidazole); loperamide only short-term once infection excluded", "marks": 4}, {"point": "(xi) Symptoms (breathlessness, NYHA class), daily weight and fluid balance/ oedema, BP and heart rate/ rhythm, renal function, potassium and sodium, digoxin level when indicated, ECG; adherence", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 11,
    1188, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ESC 2021 Guidelines for the diagnosis and treatment of acute and chronic heart failure https://academic.oup.com/eurheartj/article/42/36/3599/6358045"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2016-case1', 4, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.5, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Ms. Khandu, a 58 year old lady is a known case of rheumatoid arthritis (RA). Her past medical histories include hypothyroidism and epilepsy. She has come to the pharmacy for refill of her medications after review by a medical specialist. She is currently on following medications:
i. Methotrexate 7.5mg once weekly
ii. Hydroxychloroquine 200mg once daily
iii. Prednisolone 5mg once daily
iv. Thyroxine 50mcg once daily
v. Carbamazepine 200mg twice daily
vi. Conjugated estrogen 0.625mg once daily
vii. Folic acid 5mg once daily
viii. Omeprazole 20mg twice daily
Data of her laboratory investigations are as follows (reference range in brackets):
Haemoglobin 9.8g/dL (11.5-16.0)
WBC 10.2 x 10^9/L (4 x 11 x 10^9)
Platelets 151 x 10^9/L (150 – 450 x 10^9)
Plasma sodium 136mmol/L (135 -145)
Plasma potassium 4.2mmol/L (3.5 – 5)
Plasma urea 5mmol/L (3.3 – 6)
Plasma creatinine 1.1mg/dL (0.8 – 1.4)
Alkaline phosphatase 133IU/L (<140)
Alkaline aminotransferase 42IU/L (<59)
Bilirubin 15µmol/L (<59)
Thyroid stimulating hormone 0.2mU/L (0.2 – 5)
Free thyroxine 28pmol/L (9 – 25)

(i) What are the important adverse effects associated with its long term use of chloroquine? Enlist at least 2 indications other than RA (5)
(ii) What is the role of steroids in RA? Does Khandu’s past medical history explain possibility of any alternate indication? (4)
(iii) Why do you think Khandu is on conjugated estrogen? (2) (11 marks)', '(i) Long-term use of chloroquine/ hydroxychloroquine (she takes hydroxychloroquine, which has the same actions but less toxicity): the most important is retinal toxicity - an irreversible ''bull''s-eye'' maculopathy, with risk rising with daily dose (above 5 mg/kg real body weight for hydroxychloroquine) and duration over 5 years, renal impairment and tamoxifen use; reversible corneal deposits (vortex keratopathy) causing haloes and glare; difficulty focusing; ototoxicity (tinnitus, deafness); blue-grey skin pigmentation, bleaching of hair, rashes and worsening of psoriasis; neuromyopathy and cardiomyopathy; QT prolongation; GI upset; haemolysis in G6PD deficiency; rare bone marrow suppression; and hypoglycaemia. Indications other than RA: malaria (treatment of chloroquine-sensitive P. vivax and P. malariae, and prophylaxis), systemic and discoid lupus erythematosus, Sjögren''s syndrome, photosensitive skin diseases (polymorphic light eruption), and chloroquine for hepatic amoebiasis.
(ii) Corticosteroids have a strong, rapid anti-inflammatory and immunosuppressive effect. In RA they are used (a) as ''bridging'' therapy - low-dose oral prednisolone for a few weeks or months while slow-acting DMARDs like methotrexate start to work; (b) for flares, orally, intramuscularly or as intra-articular injections into one or two active joints; and (c) occasionally at low maintenance doses (≤5-7.5 mg) when the disease cannot be controlled otherwise. They should be given at the lowest dose for the shortest time and then tapered, because long-term use causes osteoporosis, diabetes, hypertension, weight gain, cataract, infection and adrenal suppression. Khandu''s past history does not suggest another indication: hypothyroidism and epilepsy are not treated with prednisolone, so RA is the reason (an adrenal insufficiency or another inflammatory disease would have to be documented to justify it).
(iii) Conjugated estrogen 0.625 mg is a hormone replacement therapy dose. At 58 she is post-menopausal, so it is most likely prescribed for menopausal vasomotor symptoms (hot flushes, night sweats, vaginal dryness) and/ or to prevent osteoporosis, to which she is particularly prone because of long-term prednisolone, RA itself and her suppressed TSH (thyroxine over-replacement). If she still has a uterus, estrogen alone is not appropriate - a progestogen must be added to protect the endometrium.', null, '[{"point": "(i) Long-term (hydroxy)chloroquine: retinopathy/ bull''s-eye maculopathy (irreversible), corneal deposits, ototoxicity, skin and hair pigmentation/ rash, myopathy and cardiomyopathy, QT prolongation, GI upset, haemolysis in G6PD deficiency, bone marrow suppression (rare)", "marks": 3}, {"point": "(i) Other indications: malaria (treatment of P. vivax, prophylaxis), SLE and discoid lupus, Sjogren''s syndrome, photosensitive skin disorders; chloroquine for extra-intestinal amoebiasis (liver abscess)", "marks": 2}, {"point": "(ii) Role: low-dose oral or intra-articular steroids rapidly suppress inflammation - bridging therapy until DMARDs work (weeks-months), treatment of flares; lowest dose, shortest time, taper; not disease-modifying alone and long-term ADRs (osteoporosis, diabetes)", "marks": 2.5}, {"point": "(ii) Past history: hypothyroidism and epilepsy are not indications for prednisolone, so RA is its only indication (unless adrenal insufficiency/ other illness is documented)", "marks": 1.5}, {"point": "(iii) Hormone replacement therapy for menopausal (vasomotor) symptoms at 58, and/ or to protect bone - she is at high osteoporosis risk (long-term prednisolone, RA, post-menopausal, possible over-replacement of thyroxine); unopposed estrogen needs a progestogen if she has a uterus", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 11,
    1188, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ACR 2021 Guideline for the Treatment of Rheumatoid Arthritis https://www.rheumatology.org/Practice-Quality/Clinical-Support/Clinical-Practice-Guidelines/Rheumatoid-Arthritis", "Source: AAO 2016 Recommendations on Screening for Chloroquine and Hydroxychloroquine Retinopathy https://www.aao.org/clinical-statement/revised-recommendations-on-screening-chloroquine-h"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2016-case2', 1, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.5, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Ms. Khandu, a 58 year old lady is a known case of rheumatoid arthritis (RA). Her past medical histories include hypothyroidism and epilepsy. She has come to the pharmacy for refill of her medications after review by a medical specialist. She is currently on following medications:
i. Methotrexate 7.5mg once weekly
ii. Hydroxychloroquine 200mg once daily
iii. Prednisolone 5mg once daily
iv. Thyroxine 50mcg once daily
v. Carbamazepine 200mg twice daily
vi. Conjugated estrogen 0.625mg once daily
vii. Folic acid 5mg once daily
viii. Omeprazole 20mg twice daily
Data of her laboratory investigations are as follows (reference range in brackets):
Haemoglobin 9.8g/dL (11.5-16.0)
WBC 10.2 x 10^9/L (4 x 11 x 10^9)
Platelets 151 x 10^9/L (150 – 450 x 10^9)
Plasma sodium 136mmol/L (135 -145)
Plasma potassium 4.2mmol/L (3.5 – 5)
Plasma urea 5mmol/L (3.3 – 6)
Plasma creatinine 1.1mg/dL (0.8 – 1.4)
Alkaline phosphatase 133IU/L (<140)
Alkaline aminotransferase 42IU/L (<59)
Bilirubin 15µmol/L (<59)
Thyroid stimulating hormone 0.2mU/L (0.2 – 5)
Free thyroxine 28pmol/L (9 – 25)

(iv) What are the risks associated with long term use of estrogen? (5)
(v) Khandu has no medical history of peptic ulcer disease but is on proton pump inhibitor. What could be the possible reason(s)? (3)
(vi) Which of the above drug is associated with corneal changes or deposits leading to visual disturbance? How frequently should her vision be checked? (3) (11 marks)', '(iv) Risks of long-term estrogen: unopposed estrogen in a woman with a uterus causes endometrial hyperplasia and endometrial cancer (so a progestogen must be added); breast cancer risk increases, mainly with combined estrogen-progestogen HRT and with longer use; venous thromboembolism (deep vein thrombosis, pulmonary embolism), especially with oral estrogen and in the first year; ischaemic stroke; coronary heart disease when HRT is started more than 10 years after the menopause or after 60; gallbladder disease; a small increase in ovarian cancer; and, in women starting after 65, possible dementia. Minor effects include breast tenderness, nausea, fluid retention, headache and raised blood pressure. Oral estrogen also increases thyroid-binding globulin, so a woman on thyroxine may need a dose review.
(v) Possible reasons for the PPI: (1) gastroprotection because she takes long-term prednisolone - corticosteroids add to ulcer risk, especially with age over 55 and if she also takes NSAIDs for RA pain (NSAIDs are often used in RA, prescribed or bought OTC); (2) dyspepsia or nausea from methotrexate or other medicines; (3) it may simply have been continued after an earlier short course. The dose of 20 mg twice daily is a treatment dose, not a prophylactic dose, so the indication should be reviewed and the dose stepped down to 20 mg once daily or stopped; long-term PPIs can cause B12 and magnesium deficiency, fractures and C. difficile infection, and her anaemia (Hb 9.8 g/dL) should be investigated.
(vi) Hydroxychloroquine is the drug associated with corneal deposits (and the more serious retinopathy). She should have a baseline eye examination - visual acuity, fundus, automated visual fields and spectral-domain OCT - within the first year of starting treatment, and then annual screening once she has taken it for 5 years; annual screening should start earlier if she has risk factors (dose above 5 mg/kg/day, renal impairment, tamoxifen, pre-existing macular disease). She should report any blurring, difficulty reading or change in colour vision immediately.', null, '[{"point": "(iv) Endometrial hyperplasia and carcinoma (unopposed estrogen in women with a uterus); breast cancer (mainly combined HRT, with duration); venous thromboembolism (oral route); stroke; coronary heart disease when started >10 years after menopause/ over 60", "marks": 3.5}, {"point": "(iv) Others: gallbladder disease, possibly ovarian cancer, raised blood pressure, fluid retention, breast tenderness, dementia in women over 65; reduced effect of thyroxine (raises thyroid-binding globulin)", "marks": 1.5}, {"point": "(v) Gastroprotection with long-term prednisolone (and with any NSAID she uses for RA pain) - risk factors: age, steroids, RA; to reduce dyspepsia from methotrexate/ other drugs; note 20 mg twice daily is a treatment (not prophylactic) dose - review and step down to 20 mg daily; long-term PPI risks (B12/ magnesium deficiency, fractures, C. difficile)", "marks": 3}, {"point": "(vi) Hydroxychloroquine (corneal deposits; retinopathy)", "marks": 1}, {"point": "(vi) Baseline eye examination (fundus, visual fields, OCT) within the first year of starting, then yearly screening after 5 years of use (yearly from the start if risk factors - high dose, renal impairment, tamoxifen, retinal disease); report any visual change at once", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 11,
    1188, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ACR 2021 Guideline for the Treatment of Rheumatoid Arthritis https://www.rheumatology.org/Practice-Quality/Clinical-Support/Clinical-Practice-Guidelines/Rheumatoid-Arthritis", "Source: AAO 2016 Recommendations on Screening for Chloroquine and Hydroxychloroquine Retinopathy https://www.aao.org/clinical-statement/revised-recommendations-on-screening-chloroquine-h"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2016-case2', 2, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Ms. Khandu, a 58 year old lady is a known case of rheumatoid arthritis (RA). Her past medical histories include hypothyroidism and epilepsy. She has come to the pharmacy for refill of her medications after review by a medical specialist. She is currently on following medications:
i. Methotrexate 7.5mg once weekly
ii. Hydroxychloroquine 200mg once daily
iii. Prednisolone 5mg once daily
iv. Thyroxine 50mcg once daily
v. Carbamazepine 200mg twice daily
vi. Conjugated estrogen 0.625mg once daily
vii. Folic acid 5mg once daily
viii. Omeprazole 20mg twice daily
Data of her laboratory investigations are as follows (reference range in brackets):
Haemoglobin 9.8g/dL (11.5-16.0)
WBC 10.2 x 10^9/L (4 x 11 x 10^9)
Platelets 151 x 10^9/L (150 – 450 x 10^9)
Plasma sodium 136mmol/L (135 -145)
Plasma potassium 4.2mmol/L (3.5 – 5)
Plasma urea 5mmol/L (3.3 – 6)
Plasma creatinine 1.1mg/dL (0.8 – 1.4)
Alkaline phosphatase 133IU/L (<140)
Alkaline aminotransferase 42IU/L (<59)
Bilirubin 15µmol/L (<59)
Thyroid stimulating hormone 0.2mU/L (0.2 – 5)
Free thyroxine 28pmol/L (9 – 25)

(vii) Carbamazepine is an inducer of enzyme cytochrome P450. Which are the drugs in the prescription whose metabolism will be induced? Enlist at least 4 examples of drugs other than carbamazepine (not restricted to the prescription) which can induce cytochrome P 450. (4)
(viii) Discuss the clinical manifestations of hypothyroidism? What are the possible causes of hypothyroidism? (6) (10 marks)', '(vii) Carbamazepine is a strong inducer of CYP3A4 (and CYP1A2, 2C9, 2C19 and UGT enzymes). In Khandu''s prescription it will increase the metabolism of: prednisolone (lower steroid levels - RA control may suffer); conjugated estrogen (reduced HRT effect, breakthrough bleeding); thyroxine (increased hepatic glucuronidation and clearance - higher doses may be needed, so TFTs should be checked after starting or stopping carbamazepine); and omeprazole (CYP2C19/3A4). It also induces its own metabolism (auto-induction), so its half-life falls over the first weeks. Other CYP450 inducers: rifampicin, phenytoin, phenobarbitone and primidone, St John''s wort, efavirenz and nevirapine, griseofulvin, chronic alcohol use, cigarette smoking (CYP1A2) and modafinil.
(viii) Clinical manifestations of hypothyroidism come from a slowed metabolism: tiredness and lethargy, cold intolerance, weight gain with poor appetite, constipation, dry, coarse, cool skin, hair thinning and loss of the outer eyebrows, hoarse voice, puffy face and non-pitting oedema (myxoedema), bradycardia, slow-relaxing tendon reflexes, carpal tunnel syndrome, menorrhagia and infertility, depression, poor memory and slow thinking, raised cholesterol and anaemia; goitre may be present; severe untreated cases can develop myxoedema coma (hypothermia, drowsiness). Causes: primary (thyroid gland failure, TSH high) - autoimmune Hashimoto''s thyroiditis (the commonest cause where iodine intake is adequate), iodine deficiency (endemic goitre in mountainous regions), after radioactive iodine treatment or thyroidectomy, transient thyroiditis (post-partum, viral), drugs (lithium, amiodarone, carbimazole/ propylthiouracil overtreatment, interferon, tyrosine kinase inhibitors) and congenital hypothyroidism; secondary/ tertiary (TSH low or normal) - pituitary or hypothalamic disease (tumour, surgery, radiotherapy, Sheehan''s syndrome). (In Khandu the TSH of 0.2 mU/L and free T4 of 28 pmol/L show she is now over-replaced, so her thyroxine dose should be reviewed.)', null, '[{"point": "(vii) Drugs in her prescription induced: prednisolone (CYP3A4 - less steroid effect), conjugated estrogen (CYP3A4 - less effective), thyroxine (increased hepatic metabolism/ glucuronidation - may need higher dose), omeprazole (CYP2C19/3A4); carbamazepine also induces itself (auto-induction)", "marks": 2}, {"point": "(vii) Other inducers (any 4): rifampicin, phenytoin, phenobarbitone/ primidone, St John''s wort, efavirenz/ nevirapine, griseofulvin, chronic alcohol, tobacco smoking (CYP1A2), modafinil", "marks": 2}, {"point": "(viii) Manifestations: fatigue, lethargy, cold intolerance, weight gain, constipation, dry coarse skin, hair loss, hoarse voice, bradycardia, menorrhagia, depression, slow thinking/ memory loss, puffy face, non-pitting oedema (myxoedema), slow-relaxing reflexes, carpal tunnel, raised cholesterol, anaemia; myxoedema coma in severe cases", "marks": 3}, {"point": "(viii) Causes: primary - autoimmune (Hashimoto''s) thyroiditis, iodine deficiency (endemic goitre), post radioactive iodine/ thyroidectomy, drugs (lithium, amiodarone, carbimazole, interferon), congenital; secondary - pituitary or hypothalamic disease", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ACR 2021 Guideline for the Treatment of Rheumatoid Arthritis https://www.rheumatology.org/Practice-Quality/Clinical-Support/Clinical-Practice-Guidelines/Rheumatoid-Arthritis", "Source: AAO 2016 Recommendations on Screening for Chloroquine and Hydroxychloroquine Retinopathy https://www.aao.org/clinical-statement/revised-recommendations-on-screening-chloroquine-h"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2016-case2', 3, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Ms. Khandu, a 58 year old lady is a known case of rheumatoid arthritis (RA). Her past medical histories include hypothyroidism and epilepsy. She has come to the pharmacy for refill of her medications after review by a medical specialist. She is currently on following medications:
i. Methotrexate 7.5mg once weekly
ii. Hydroxychloroquine 200mg once daily
iii. Prednisolone 5mg once daily
iv. Thyroxine 50mcg once daily
v. Carbamazepine 200mg twice daily
vi. Conjugated estrogen 0.625mg once daily
vii. Folic acid 5mg once daily
viii. Omeprazole 20mg twice daily
Data of her laboratory investigations are as follows (reference range in brackets):
Haemoglobin 9.8g/dL (11.5-16.0)
WBC 10.2 x 10^9/L (4 x 11 x 10^9)
Platelets 151 x 10^9/L (150 – 450 x 10^9)
Plasma sodium 136mmol/L (135 -145)
Plasma potassium 4.2mmol/L (3.5 – 5)
Plasma urea 5mmol/L (3.3 – 6)
Plasma creatinine 1.1mg/dL (0.8 – 1.4)
Alkaline phosphatase 133IU/L (<140)
Alkaline aminotransferase 42IU/L (<59)
Bilirubin 15µmol/L (<59)
Thyroid stimulating hormone 0.2mU/L (0.2 – 5)
Free thyroxine 28pmol/L (9 – 25)

(ix) When should monoclonal antibodies be considered in treatment of RA? What are the current drawbacks of their use in RA? (4)
(x) What are the options of non pharmacological management of RA that Khandu could consider? (4) (8 marks)', '(ix) Monoclonal antibodies (biological DMARDs) - anti-TNF agents such as infliximab, adalimumab, golimumab and certolizumab, the anti-CD20 antibody rituximab, and the anti-IL-6 receptor antibody tocilizumab - are considered when RA remains moderately or severely active despite an adequate trial (about 3-6 months at target dose) of conventional synthetic DMARDs, including methotrexate, usually after at least two csDMARDs or a combination, or earlier when there are poor prognostic factors (high disease activity, early erosions, high RF/ anti-CCP). They are normally given together with methotrexate to improve effect and reduce antibody formation. Drawbacks: very high cost and poor availability in low-income health systems such as Bhutan''s; given by injection or IV infusion, needing cold-chain storage and trained staff; increased risk of serious infections, reactivation of latent tuberculosis and hepatitis B (screening is required before starting); infusion and injection-site reactions; immunogenicity with loss of response; possible long-term malignancy and other rare effects (demyelination, heart failure with anti-TNF); and the need for specialist monitoring.
(x) Non-pharmacological options for Khandu: education about RA and her medicines, and self-management; regular exercise - range-of-motion, muscle-strengthening and low-impact aerobic exercise (walking, swimming, hydrotherapy), tailored by a physiotherapist; occupational therapy for joint protection, energy conservation, splints and assistive devices for daily tasks; heat or cold applications for pain and stiffness; rest during flares and good sleep; keeping a healthy weight and a balanced diet (fish/ omega-3 oils, adequate calcium and vitamin D for bone protection on steroids); stopping smoking and limiting alcohol (especially with methotrexate); proper footwear and orthotics; psychological support; and surgery (synovectomy, tendon repair, joint replacement) if joints are badly damaged.', null, '[{"point": "(ix) When: active, moderate-severe RA despite an adequate trial (about 3-6 months) of conventional DMARDs including methotrexate (usually ≥2 csDMARDs/ combination), or poor prognostic features; given with methotrexate. Examples: anti-TNF (infliximab, adalimumab), rituximab (anti-CD20), tocilizumab (anti-IL-6R)", "marks": 2}, {"point": "(ix) Drawbacks: very high cost and limited availability (not on many essential lists), injection/ infusion and cold chain, serious infections and TB/ hepatitis B reactivation (screening needed), infusion reactions, immunogenicity/ loss of response, long-term malignancy concerns, need for specialist monitoring", "marks": 2}, {"point": "(x) Patient education and self-management; regular exercise - range of motion, strengthening, aerobic, hydrotherapy; physiotherapy and occupational therapy (joint protection, splints, assistive devices)", "marks": 2}, {"point": "(x) Weight control and balanced diet (omega-3 fish oils), stopping smoking, heat/ cold therapy, rest during flares, good sleep, foot care/ orthotics, psychological support; surgery (synovectomy, joint replacement) for damaged joints", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ACR 2021 Guideline for the Treatment of Rheumatoid Arthritis https://www.rheumatology.org/Practice-Quality/Clinical-Support/Clinical-Practice-Guidelines/Rheumatoid-Arthritis", "Source: AAO 2016 Recommendations on Screening for Chloroquine and Hydroxychloroquine Retinopathy https://www.aao.org/clinical-statement/revised-recommendations-on-screening-chloroquine-h"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2016-case2', 4, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Ms. Khandu, a 58 year old lady is a known case of rheumatoid arthritis (RA). Her past medical histories include hypothyroidism and epilepsy. She has come to the pharmacy for refill of her medications after review by a medical specialist. She is currently on following medications:
i. Methotrexate 7.5mg once weekly
ii. Hydroxychloroquine 200mg once daily
iii. Prednisolone 5mg once daily
iv. Thyroxine 50mcg once daily
v. Carbamazepine 200mg twice daily
vi. Conjugated estrogen 0.625mg once daily
vii. Folic acid 5mg once daily
viii. Omeprazole 20mg twice daily
Data of her laboratory investigations are as follows (reference range in brackets):
Haemoglobin 9.8g/dL (11.5-16.0)
WBC 10.2 x 10^9/L (4 x 11 x 10^9)
Platelets 151 x 10^9/L (150 – 450 x 10^9)
Plasma sodium 136mmol/L (135 -145)
Plasma potassium 4.2mmol/L (3.5 – 5)
Plasma urea 5mmol/L (3.3 – 6)
Plasma creatinine 1.1mg/dL (0.8 – 1.4)
Alkaline phosphatase 133IU/L (<140)
Alkaline aminotransferase 42IU/L (<59)
Bilirubin 15µmol/L (<59)
Thyroid stimulating hormone 0.2mU/L (0.2 – 5)
Free thyroxine 28pmol/L (9 – 25)

(xi) Give counselling points for any of the four medicines below:
(1) Methotrexate
(2) Hydroxychloroquine
(3) Prednisolone
(4) Thyroxine
(5) Carbamazepine
The counselling points should include the details of (1) whether to be taken with or without food, (2) expected adverse effects and (3) any other advice unique to a particular drug. (10) (10 marks)', 'Any four, 2.5 marks each.
(1) Methotrexate 7.5 mg: take it ONCE A WEEK on the same day (for example every Monday) - never daily, because daily dosing has caused fatal overdoses; take with or after food to reduce nausea. Expected adverse effects: nausea, loss of appetite, mouth ulcers, mild hair thinning; serious effects are liver damage, bone marrow suppression and lung inflammation. Other advice: report sore throat, fever, mouth ulcers, unusual bruising or bleeding, a new dry cough or breathlessness at once; have regular blood tests (full blood count, liver and kidney function); avoid alcohol; do not take cotrimoxazole/ trimethoprim or extra NSAIDs without asking; take folic acid on a different day of the week as prescribed; use contraception (teratogenic) and avoid live vaccines.
(2) Hydroxychloroquine 200 mg: take with food or a glass of milk to reduce stomach upset. Adverse effects: nausea, diarrhoea, abdominal cramps, headache, skin rash or pigmentation, and rarely visual changes. Other advice: it takes 2-3 months to work, so continue it; have a baseline and regular eye examinations and report blurred vision, difficulty reading or seeing colours; separate from antacids by at least 4 hours; keep out of reach of children, since small amounts can be fatal to a child.
(3) Prednisolone 5 mg: take as a single dose in the morning with or after breakfast (fits the body''s natural cortisol rhythm and reduces stomach irritation). Adverse effects: indigestion, increased appetite and weight gain, mood and sleep changes, raised blood sugar and blood pressure, thin skin and bruising, increased infections and, long-term, osteoporosis and cataract. Other advice: never stop suddenly - the dose must be reduced gradually (adrenal suppression); carry a steroid treatment card and tell any doctor or dentist; report signs of infection; take calcium/ vitamin D and do weight-bearing exercise for bone protection; have blood sugar, blood pressure and eye checks.
(4) Thyroxine 50 micrograms: take on an empty stomach, 30-60 minutes before breakfast, with water, at the same time every day. Adverse effects are mainly signs of too high a dose: palpitations, fast heartbeat, tremor, sweating, heat intolerance, weight loss, insomnia, diarrhoea and chest pain (her current blood results suggest slight over-replacement). Other advice: separate it by at least 4 hours from calcium, iron, antacids and other binding medicines; it is lifelong treatment - do not stop; blood tests (TSH) every 6-12 months or after any dose change; tell the doctor that carbamazepine and estrogen can change the dose needed.
(5) Carbamazepine 200 mg: take with or after food, at regular times, swallowing modified-release tablets whole. Adverse effects: dizziness, drowsiness, double vision, unsteadiness, nausea, low sodium (headache, confusion); serious - skin rash (stop and report at once: Stevens-Johnson syndrome), blood disorders (fever, sore throat, bruising) and liver problems. Other advice: never stop suddenly (risk of seizures); avoid driving until the seizures are controlled and as the law requires; avoid alcohol; it interacts with many medicines - it reduces the effect of estrogen, prednisolone, thyroxine and hormonal contraceptives - so always mention it to prescribers and pharmacists; regular blood tests.', null, '[{"point": "Methotrexate: ONCE WEEKLY on the same day (never daily); with or after food; ADRs - nausea, mouth ulcers, hair thinning, liver toxicity, bone marrow suppression, lung toxicity; report sore throat/ fever/ bruising/ cough/ breathlessness; regular blood tests (FBC, LFT, renal); avoid alcohol, NSAIDs/ cotrimoxazole without advice; folic acid on a different day; contraception; no live vaccines", "marks": 2.5}, {"point": "Hydroxychloroquine: with food or milk (reduces GI upset); ADRs - nausea, diarrhoea, rash, headache, visual changes; eye checks; slow onset (weeks-months); keep away from children (toxic in overdose); separate from antacids by 4 hours; report blurred vision", "marks": 2.5}, {"point": "Prednisolone: in the morning with/ after food; ADRs - indigestion, increased appetite/ weight, mood change, raised blood sugar and BP, infections, osteoporosis; do not stop suddenly; carry steroid card; report infections; bone protection, sugar checks", "marks": 2.5}, {"point": "Thyroxine: on an empty stomach 30-60 min before breakfast with water, same time daily; ADRs (if dose too high) - palpitations, tremor, sweating, weight loss, insomnia; separate from calcium, iron, antacids, PPIs by 4 hours; lifelong, regular TFTs. OR Carbamazepine: with food; ADRs - dizziness, drowsiness, double vision, nausea, hyponatraemia, rash (SJS - stop and report), blood disorders; do not stop suddenly; many interactions (enzyme inducer - estrogen/ steroid/ thyroxine effect reduced); avoid driving until stable", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: ACR 2021 Guideline for the Treatment of Rheumatoid Arthritis https://www.rheumatology.org/Practice-Quality/Clinical-Support/Clinical-Practice-Guidelines/Rheumatoid-Arthritis", "Source: AAO 2016 Recommendations on Screening for Chloroquine and Hydroxychloroquine Retinopathy https://www.aao.org/clinical-statement/revised-recommendations-on-screening-chloroquine-h"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Pharmacy", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2016-case2', 5, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following drug - long term adverse effect pairs is INCORRECT?', null, 'Long-term hydralazine causes a drug-induced lupus syndrome (and reflex tachycardia, fluid retention), not hyperkalaemia; the other pairs are correct.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hydralazine: Hyperkalaemia', true, 1), ('B', 'Ethambutol: Optic neuritis', false, 2), ('C', 'Lithium: Hypothyroidism', false, 3), ('D', 'Amiodarone: Pulmonary fibrosis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Methyldopa lowers blood pressure mainly by', null, 'Methyldopa is a prodrug; alpha-methylnoradrenaline acts on brainstem alpha-2 receptors to reduce sympathetic outflow. It is still used for hypertension in pregnancy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'blocking L-type calcium channels', false, 1), ('B', 'blocking peripheral alpha-1 receptors', false, 2), ('C', 'inhibiting angiotensin converting enzyme', false, 3), ('D', 'its metabolite (alpha-methylnoradrenaline) stimulating central alpha-2 receptors', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following counselling points is NOT appropriate for a patient starting oral alendronate tablets?', null, 'Calcium, milk, antacids and food block bisphosphonate absorption; these must be taken at a different time. The upright position prevents oesophagitis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Take it with milk or a calcium tablet to improve its absorption', true, 1), ('B', 'Report any difficulty or pain on swallowing, or new heartburn', false, 2), ('C', 'Stay upright (sitting or standing) for at least 30 minutes after the dose', false, 3), ('D', 'Take it first thing in the morning on an empty stomach with a full glass of plain water', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Approximately how many millimoles of potassium are contained in 1 g of potassium chloride (KCl, molecular weight 74.5)?', null, '1000 mg / 74.5 mg per mmol = about 13.4 mmol of K+ (and 13.4 mmol of Cl-).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '13.4 mmol', true, 1), ('B', '20 mmol', false, 2), ('C', '26.8 mmol', false, 3), ('D', '6.7 mmol', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Heavy alcohol intake increases the risk of lactic acidosis in a patient taking which of the following drugs?', null, 'Alcohol impairs hepatic lactate clearance and adds to metformin''s effect on lactate; patients on metformin should avoid binge or heavy drinking.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Amlodipine', false, 1), ('B', 'Metformin', true, 2), ('C', 'Losartan', false, 3), ('D', 'Atorvastatin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following biological sources is INCORRECTLY matched with its main active constituent?', null, 'Ipecacuanha owes its emetic action to the isoquinoline alkaloids emetine and cephaeline, not tannins.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cinchona bark: Quinoline alkaloids (quinine)', false, 1), ('B', 'Digitalis purpurea leaf: Cardiac glycosides (digitoxin)', false, 2), ('C', 'Ipecacuanha root: Tannins (gallotannin)', true, 3), ('D', 'Senna leaf: Anthraquinone glycosides (sennosides)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
insert into public.question_appearances (question_id, year, note) select q.id, 2016, 'Also asked in BCSE 2016 Main Examination, Technical Paper III, Pharmacy (2016 MCQ 15)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'Clonidine is ____________, which causes reduction in HR, BP and renal') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2016, 'Also asked in BCSE 2016 Main Examination, Technical Paper III, Pharmacy (2016 MCQ 19)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'Which of the following is a proper dietary counseling for patients bein') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2016, 'Also asked in BCSE 2016 Main Examination, Technical Paper III, Pharmacy (2016 MCQ 25)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'Alcohol is recommended to be completely avoided while taking metronidaz') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2016, 'Also asked in BCSE 2016 Main Examination, Technical Paper III, Pharmacy (2016 Case 1 f)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2019' and strpos(q.stem, 'What are the signs and symptoms that indicate the presence and severity') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2016, 'Also asked in BCSE 2016 Main Examination, Technical Paper III, Pharmacy (2016 Case 1 g)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2019' and strpos(q.stem, 'Discuss the current evidence on use of ACE inhibitors in treatment of h') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2016, 'Also asked in BCSE 2016 Main Examination, Technical Paper III, Pharmacy (2016 Case 1 g)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2019' and strpos(q.stem, 'What is the maxiumum daily dose of enalapril that can be used in heart') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2016, 'Also asked in BCSE 2016 Main Examination, Technical Paper III, Pharmacy (2016 Case 1 i)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2019' and strpos(q.stem, 'What is the role of loop diuretics in treatment of heart failure? How s') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2016, 'Also asked in BCSE 2016 Main Examination, Technical Paper III, Pharmacy (2016 Case 1 j)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2019' and strpos(q.stem, 'Discuss the non-pharmacological treatment of heart failure.') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2016, 'Also asked in BCSE 2016 Main Examination, Technical Paper III, Pharmacy (2016 Case 2 a)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2018' and strpos(q.stem, 'What is rheumatoid arthritis? Describe the clinical features of RA?') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2016, 'Also asked in BCSE 2016 Main Examination, Technical Paper III, Pharmacy (2016 Case 2 b)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2018' and strpos(q.stem, 'Why is folic acid supplementation given in patients taking methrotrexat') > 0 on conflict do nothing;
commit;

-- ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'pharmacy', 'Pharmacy' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'pharmacy') is null then raise exception 'unknown specialisation pharmacy'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What does therapeutic index indicate?', null, 'Therapeutic index (TD50/ED50) is a measure of a drug''s safety margin.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Potency', false, 1), ('B', 'Safety', true, 2), ('C', 'Toxicity', false, 3), ('D', 'Efficacy', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the effect on Vmax and Km in non-competitive inhibition?', null, 'A non-competitive inhibitor lowers Vmax; substrate binding (Km) is unchanged.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vmax remains unchanged while the Km increases', false, 1), ('B', 'Vmax increases while the Km remains unchanged', false, 2), ('C', 'Vmax remains unchanged while the Km decreases', false, 3), ('D', 'Vmax decreases while the Km remains unchanged', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following are the effect or pathways through which G-protein coupled receptors function, EXCEPT', null, 'GPCRs act through G proteins on adenylyl cyclase, phospholipase C and ion channels; direct gene regulation is the mechanism of nuclear (intracellular) receptors.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gene expression regulation', true, 1), ('B', 'Adenylyl cyclise: cAMP pathway', false, 2), ('C', 'Ion channel regulation', false, 3), ('D', 'Phospholipase C: IP3-DAG pathway', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following agents causes ‘dissociative anaesthesia’?', null, 'Ketamine, an NMDA antagonist, causes dissociative anaesthesia (profound analgesia, amnesia, patient appears awake).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Propofol', false, 1), ('B', 'Ketamine', true, 2), ('C', 'Thiopental sodium', false, 3), ('D', 'Midazolam', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the daily dose of folic acid supplementation recommended for prevention of neural tube defect?', null, '0.4 mg (400 micrograms) daily before conception and in early pregnancy; 4-5 mg only for high-risk women (previous NTD).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '40mg', false, 1), ('B', '400mg', false, 2), ('C', '4mg', false, 3), ('D', '0.4mg', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following conditions is use of cannabidiol supported by RCT evidences?', null, 'Randomised controlled trials support cannabidiol (Epidiolex) in Lennox-Gastaut and Dravet syndromes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Huntington’s disease', false, 1), ('B', 'Turner’s syndrome', false, 2), ('C', 'Lennox-Gastaut syndrome', true, 3), ('D', 'Sturge Weber syndrome', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the drug of choice for malignant hyperthermia?', null, 'Dantrolene blocks calcium release from the sarcoplasmic reticulum (ryanodine receptor) in skeletal muscle.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Prilocaine', false, 1), ('B', 'Etomidate', false, 2), ('C', 'Dantrolene', true, 3), ('D', 'Clonidine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Agonistic effect for which of the following opioid receptor is responsible for euphoria?', null, 'Mu-receptor agonism produces euphoria, analgesia, respiratory depression and dependence; kappa causes dysphoria.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mu', true, 1), ('B', 'Kappa', false, 2), ('C', 'Delta', false, 3), ('D', 'Epsilon', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Activity of all the following skeletal muscles can be blocked by neostigmine, EXCEPT', null, 'Neostigmine reverses non-depolarising blockers; it prolongs (does not reverse) the depolarising block of suxamethonium.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Atracurium', false, 1), ('B', 'Suxamethonium', true, 2), ('C', 'Vecuronium', false, 3), ('D', 'Rocuronium', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bromocriptine is indicated in all of the following, EXCEPT', null, 'Bromocriptine is used in hyperprolactinaemia/ galactorrhoea, acromegaly and Parkinson''s disease, not Graves'' disease.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Grave’s disease', true, 1), ('B', 'Acromegaly', false, 2), ('C', 'Parkinson’s disease', false, 3), ('D', 'Galactorrhea', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following beta blockers is used to manage symptoms of thyroid storm?', null, 'Propranolol controls adrenergic symptoms and also reduces peripheral conversion of T4 to T3.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Metoprolol', false, 1), ('B', 'Carvedilol', false, 2), ('C', 'Propranolol', true, 3), ('D', 'Atenolol', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following anti-diabetic agents is not likely to cause hypoglycaemic symptoms?', null, 'Biguanides (metformin) do not increase insulin secretion, so they rarely cause hypoglycaemia alone.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Biguanides', true, 1), ('B', 'Meglitinides', false, 2), ('C', 'Sulfonylureas', false, 3), ('D', 'Insulin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a side effect of steroid?', null, 'Corticosteroids cause hypertension (salt and water retention), not hypotension; telangiectasia occurs with topical steroids.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hypotension', true, 1), ('B', 'Diabetes', false, 2), ('C', 'Osteoporosis', false, 3), ('D', 'Telengectesia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following anti-epileptics can cause gum hypertrophy?', null, 'Phenytoin causes gingival hyperplasia in a large share of long-term users.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gabapentin', false, 1), ('B', 'Sodium valproate', false, 2), ('C', 'Carbamazepine', false, 3), ('D', 'Phenytoin', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following anti-epileptics is not an inducer of cytochrome P450?', null, 'Gabapentin is not metabolised and does not induce CYP450; carbamazepine, phenobarbitone and phenytoin are strong inducers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gabapentin', true, 1), ('B', 'Phenytoin', false, 2), ('C', 'Phenobarbitone', false, 3), ('D', 'Carbamazepine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the optimal serum level of lithium recommended for maintenance treatment of bipolar disease?', null, 'Maintenance lithium levels are about 0.6-1.2 mEq/L (often 0.6-1.0); above 1.5 risks toxicity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1.8 – 2.4 mEq/L', false, 1), ('B', '1.2 – 1.8 mEq/L', false, 2), ('C', '2.4 – 3.0 mEq/L', false, 3), ('D', '0.6 – 1.2 mEq/L', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following protozoal infection is pyrimethamine + sulfadiazine, a drug of choice?', null, 'Pyrimethamine plus sulfadiazine (with folinic acid) is the treatment of choice for toxoplasmosis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pneumocystis jiroveci', false, 1), ('B', 'Toxoplasmosis gondii', true, 2), ('C', 'Leshmaniasis donovani', false, 3), ('D', 'Giardia lamblia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following monoclonal antibodies does not match with the indication provided?', null, 'Bevacizumab (anti-VEGF) is used in colorectal, lung and other cancers, not multiple myeloma.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rituximab – Non-Hodgkin lymphoma', false, 1), ('B', 'Cetuximab – Colorectal cancer', false, 2), ('C', 'Tratuzumab –Breast cancer', false, 3), ('D', 'Bevacizumab – Multiple myeloma', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'First-pass metabolism happens in the liver for all the following, EXCEPT', null, 'Benzylpenicillin is destroyed by gastric acid and given by injection; it does not undergo significant hepatic first-pass metabolism.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Propranolol', false, 1), ('B', 'Benzylpenicillin', true, 2), ('C', 'Cimetidine', false, 3), ('D', 'Nitroglycerine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following poisoning is dimercaprol (BAL) contraindicated?', null, 'Dimercaprol forms toxic complexes with iron (and cadmium, selenium); desferrioxamine is used for iron.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mercury', false, 1), ('B', 'Iron', true, 2), ('C', 'Lead', false, 3), ('D', 'Arsenic', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Following are the mechanisms through which antidiabetic agents work:
i. Inhibition of glycogenolyis
ii. Stimulation of glucose uptake and utilization
iii. Inhibition of intestinal glucose absorption
iv. Inhibition of reabsorption of glucose from the renal tubule
Which mechanisms correspond to that of metformin?', null, 'Metformin reduces hepatic glucose output, increases peripheral glucose uptake and reduces intestinal glucose absorption; renal glucose reabsorption inhibition is SGLT2 inhibitors.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'i, ii & iii', true, 1), ('B', 'ii, iii & iv', false, 2), ('C', 'i, iii & iv', false, 3), ('D', 'i, ii & iv', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following types of allergic reaction is cell-mediated?', null, 'Type IV (delayed) hypersensitivity is T-cell (cell) mediated, e.g. contact dermatitis, tuberculin test.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Type I', false, 1), ('B', 'Type II', false, 2), ('C', 'Type IV', true, 3), ('D', 'Type III', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the biological source of powder locally known as “Yungwa”?', null, 'Yungwa is turmeric - the dried rhizome of Curcuma longa (Menjong Sorig Pharmaceuticals markets ''Yungwa/ Turmeric'').', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "flag", "issues": ["Uncertain: a fact in this answer could not be confirmed from a reliable source; the subject expert must check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dried inner bark of Cinnamomum tamala', false, 1), ('B', 'Dried rhizome of Curcuma longa', true, 2), ('C', 'Dried fruit of Capsicum annuum', false, 3), ('D', 'Dried fruit of Zanthoxylum armatum', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the ideal HLB range recommended for surfactants to be used as an emulsifying agent for water in oil emulsion?', null, 'Water-in-oil emulsifiers have low HLB (about 3-6); 8-18 suits oil-in-water emulsions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '7 – 9', false, 1), ('B', '10 – 18', false, 2), ('C', '4 – 6', true, 3), ('D', '0 – 3', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the Rotary-Die process used for?', null, 'The rotary-die (Scherer) process forms, fills and seals soft gelatin capsules continuously.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Compressed tablets', false, 1), ('B', 'Hard gelatin capsule', false, 2), ('C', 'Soft gelatin capsule', true, 3), ('D', 'Suppository', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'There are concerns that poor access to essential medicines in developing countries are being exacerbated by implementation of intellectual property rights. Discuss. (5 marks)', 'Intellectual property rights, especially patents, give the inventor an exclusive right to make and sell a medicine for 20 years. Under the WTO TRIPS Agreement (1995) all WTO members must grant pharmaceutical patents, so countries such as India can no longer copy new medicines freely. Concerns: monopoly pricing makes new medicines unaffordable in poor countries (e.g. ARVs cost over US$10,000 per patient-year before generic competition; hepatitis C and cancer medicines today); generic entry is delayed; companies may not register or supply products in small markets; ''TRIPS-plus'' provisions in trade agreements (data exclusivity, patent term extensions, evergreening by minor changes) extend monopolies further. Safeguards: the Doha Declaration on TRIPS and Public Health (2001) affirmed that TRIPS should be applied to protect public health, allowing compulsory licensing, parallel importation, strict patentability criteria and the Bolar exception; least-developed countries have an extended transition period for pharmaceutical patents. Indian generic ARVs, made possible by such policy space, brought prices below US$100 per year and enabled mass HIV treatment. On the other hand, IPR provides incentives for research and development of new medicines, and most essential medicines on the WHO list are off-patent - access is also limited by poverty, weak health financing, supply chains, regulation and rational use. Balanced solutions: use TRIPS flexibilities, voluntary licences and the Medicines Patent Pool, tiered pricing, pooled procurement, strong NEML-based selection and support for generic medicines.', null, '[{"point": "Patents (TRIPS, 1995) give 20-year market monopoly → high prices, no generic competition, delayed availability of new medicines (e.g. ARVs, hepatitis C, cancer drugs)", "marks": 1.5}, {"point": "TRIPS-plus measures: data exclusivity, patent term extension, evergreening, restrictions in free trade agreements", "marks": 1}, {"point": "Flexibilities to protect access: Doha Declaration 2001 - compulsory licensing, parallel importation, LDC transition period, Bolar exception; example of Indian generic ARVs cutting prices", "marks": 1.5}, {"point": "Balanced view: IPR rewards R&D; access also limited by poverty, weak supply chains, regulation and health financing; solutions - voluntary licences, Medicines Patent Pool, pooled procurement, NEML", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Enlist all the known B vitamins. Give the indications and dosing range for at least TWO of B vitamins. (2+3 marks)', 'The B vitamins are: B1 - thiamine; B2 - riboflavin; B3 - niacin (nicotinic acid and nicotinamide); B5 - pantothenic acid; B6 - pyridoxine (pyridoxal, pyridoxamine); B7 - biotin; B9 - folic acid (folate); B12 - cobalamin (cyanocobalamin, hydroxocobalamin). Indications and doses: Thiamine (B1) - beriberi, prevention and treatment of Wernicke''s encephalopathy and thiamine deficiency in alcohol dependence and malnutrition: oral 100-300 mg daily in divided doses; suspected Wernicke''s needs high-dose parenteral thiamine (e.g. 200-500 mg IV three times daily) before glucose. Pyridoxine (B6) - prevention of isoniazid-induced peripheral neuropathy 10-25 mg daily (treatment 50-100 mg daily), sideroblastic anaemia, isoniazid poisoning (gram-for-gram IV). Folic acid (B9) - prevention of neural tube defects 0.4 mg daily before conception to 12 weeks (5 mg daily for high-risk women), folate-deficiency megaloblastic anaemia 5 mg daily for 4 months, with methotrexate and in haemolytic states. Vitamin B12 - pernicious anaemia and B12 deficiency: hydroxocobalamin 1 mg IM three times a week for 2 weeks, then 1 mg every 2-3 months for life (oral high-dose cyanocobalamin for dietary deficiency). Niacin - pellagra 100-300 mg daily.', null, '[{"point": "List: B1 thiamine, B2 riboflavin, B3 niacin (nicotinic acid/ nicotinamide), B5 pantothenic acid, B6 pyridoxine, B7 biotin, B9 folic acid, B12 cyanocobalamin/ hydroxocobalamin", "marks": 2}, {"point": "Vitamin 1 with indication and dose, e.g. thiamine - beriberi/ Wernicke''s encephalopathy/ alcohol dependence: 100-300 mg/day orally, high-dose IV for Wernicke''s; or pyridoxine - isoniazid neuropathy prevention 10-25 mg/day (treatment 50-100 mg/day)", "marks": 1.5}, {"point": "Vitamin 2 with indication and dose, e.g. folic acid - NTD prevention 0.4 mg/day (5 mg high risk), megaloblastic anaemia 5 mg daily for 4 months; or vitamin B12 - pernicious anaemia hydroxocobalamin 1 mg IM (loading then every 2-3 months)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe the principles of IR spectroscopy. What are the applications of IR spectroscopy in pharmaceutical analysis? (2+3 marks)', 'Principle: infrared spectroscopy measures the absorption of infrared radiation (usually mid-IR, 4000-400 cm-1) by molecules. Covalent bonds vibrate (stretching - symmetric and asymmetric; bending - scissoring, rocking, wagging, twisting) at characteristic frequencies; when the frequency of the radiation matches a vibrational frequency and the vibration changes the dipole moment of the molecule, energy is absorbed and the molecule moves to a higher vibrational level. The spectrum (transmittance against wavenumber) shows bands from functional groups (e.g. O-H about 3200-3600, C=O about 1700 cm-1) in the 4000-1500 cm-1 region and a unique ''fingerprint region'' below about 1500 cm-1. Instrument: IR source (Nernst glower, Globar), Michelson interferometer in FTIR, sample as KBr disc, Nujol mull, film or by attenuated total reflectance (ATR), and detector (DTGS, MCT). Applications in pharmaceutical analysis: identity test of drug substances and excipients by matching with a reference spectrum (IP, BP, USP); identification of functional groups and structure elucidation of new compounds; detection of polymorphs, solvates and hydrates which affect solubility; detection of impurities and degradation products and checking purity; quantitative analysis of components; NIR for rapid raw-material identification, blend uniformity and moisture during manufacture (process analytical technology); identification of packaging materials and detection of counterfeit medicines.', null, '[{"point": "Principle: molecules absorb IR radiation (about 4000-400 cm-1) at frequencies matching their vibrational transitions (stretching, bending); only vibrations that change the dipole moment are IR-active; functional group region and fingerprint region (below ~1500 cm-1); instrument - source, (FT) interferometer, sample (KBr disc, mull, ATR), detector", "marks": 2}, {"point": "Applications: identification of drugs/ raw materials by comparison with reference spectrum (pharmacopoeial identity test)", "marks": 1}, {"point": "Functional group/ structure elucidation; detection of polymorphs and hydrates; impurity/ degradation and purity checks", "marks": 1}, {"point": "Quantitative analysis, reaction and process monitoring (NIR for blend uniformity, moisture), packaging/ excipient identification, counterfeit detection", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Fill in the blanks with correct medical gas or colour coding of cylinders as per the Indian Standard for colour identification coding for medical gas cylinders in the table below. (5 marks)
Gas - Colour code
1. Air - ………………..
2. ………………… - Blue
3. Carbon dioxide - …………………
4. ………………… - Black body with white shoulders
5. Nitrogen - ………………………', 'As per IS 3933 (colour identification of medical gas cylinders, the version used in Indian and Bhutanese pharmacy training): 1. Air - grey body with white and black quartered shoulder. 2. Blue cylinder - nitrous oxide. 3. Carbon dioxide - grey body (grey shoulder). 4. Black body with white shoulder - oxygen. 5. Nitrogen - grey body with black shoulder. (Note: the 2021 revision of IS 3933 aligns with ISO 32, under which the shoulder colour identifies the gas - oxygen white, nitrous oxide blue, carbon dioxide grey, nitrogen black, air white and black - so newer oxygen cylinders may have a white body; the shoulder colours are the same.)', null, '[{"point": "1. Air: grey body with white and black (quartered) shoulder", "marks": 1}, {"point": "2. Blue: nitrous oxide", "marks": 1}, {"point": "3. Carbon dioxide: grey", "marks": 1}, {"point": "4. Black body with white shoulders: oxygen", "marks": 1}, {"point": "5. Nitrogen: grey body with black shoulder", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "flag", "issues": ["Uncertain: a fact in this answer could not be confirmed from a reliable source; the subject expert must check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Tshewang, a 48-year-old man presents to a community pharmacy with complaints of heartburn for four to five times a week over the last few months. Other symptoms includes episodes of regurgitation with an acidic taste in his mouth. The heartburn and regurgitation usually occurs after meals and occasionally between meals. These symptoms often wake him up at night. He has no difficulty swallowing. He has been taking Digene TM syrup upon the recommendation of the pharmacist during his last visit to the pharmacy. He is looking for other medication that could ‘completely relieve’ his ongoing symptoms.
He was diagnosed GERD and prescribed with ranitidine 150mg along with the routine medications during the last review with the physician. His past medical history include hypertension and hypercholesterolemia. He is an occasional drinker and currently smokes two sticks per day on an average. He is currently on the following medications:
• Losartan 50mg once daily
• Aspirin 75mg once daily
• Atorvastatin 20mg once at bed time
• Ranitidine 150mg twice daily for 2 weeks

1. What is GERD? What are the common symptoms? (2+3 marks)
2. How his symptoms correlate with the disease severity? Is there any alarm symptoms present? (3+2 marks) (10 marks)', '1. Gastro-oesophageal reflux disease (GERD) is a condition in which reflux of gastric contents (acid, pepsin, bile) into the oesophagus causes troublesome symptoms and/ or complications such as erosive oesophagitis, stricture or Barrett''s oesophagus; it is caused mainly by transient relaxations or low pressure of the lower oesophageal sphincter, hiatus hernia and delayed clearance. Common symptoms: typical - heartburn (burning behind the sternum, worse after meals, lying down or bending) and regurgitation of sour or bitter fluid; others - water brash, non-cardiac chest pain, belching, nausea, dysphagia in complicated disease; extra-oesophageal - chronic cough, hoarseness, sore throat, asthma worsening, dental erosion and sleep disturbance. 2. Tshewang has heartburn 4-5 times a week for several months, regurgitation, symptoms after meals and between meals, and night-time symptoms that wake him; antacids have not been enough. Frequency of two or more times a week, nocturnal symptoms and duration of months indicate frequent, moderate-to-severe GERD rather than mild episodic reflux, so standard-dose PPI therapy and medical review are needed (symptom severity does not always predict the degree of oesophagitis). Alarm symptoms: none are described - he has no difficulty swallowing; no painful swallowing, weight loss, vomiting, haematemesis, melaena or anaemia are reported, and he is under 55-60 years - but the pharmacist must ask specifically, especially because he takes aspirin.', null, '[{"point": "1. Definition: condition in which reflux of stomach contents into the oesophagus causes troublesome symptoms and/ or complications (oesophagitis), due to a weak/ transiently relaxing lower oesophageal sphincter", "marks": 2}, {"point": "Symptoms: heartburn, acid regurgitation (typical); chest pain, dysphagia, water brash, nocturnal cough/ hoarseness, asthma, dental erosion (atypical/ extra-oesophageal)", "marks": 3}, {"point": "2. Heartburn 4-5 times/ week for months, nocturnal symptoms waking him, regurgitation and failure of antacids → frequent, moderate-to-severe GERD needing PPI (more severe than occasional mild reflux)", "marks": 3}, {"point": "No alarm symptoms in the history (no dysphagia; no odynophagia, weight loss, GI bleeding/ anaemia, vomiting reported; age under 55-60) - but they must be asked about", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2021-case1', 1, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Tshewang, a 48-year-old man presents to a community pharmacy with complaints of heartburn for four to five times a week over the last few months. Other symptoms includes episodes of regurgitation with an acidic taste in his mouth. The heartburn and regurgitation usually occurs after meals and occasionally between meals. These symptoms often wake him up at night. He has no difficulty swallowing. He has been taking Digene TM syrup upon the recommendation of the pharmacist during his last visit to the pharmacy. He is looking for other medication that could ‘completely relieve’ his ongoing symptoms.
He was diagnosed GERD and prescribed with ranitidine 150mg along with the routine medications during the last review with the physician. His past medical history include hypertension and hypercholesterolemia. He is an occasional drinker and currently smokes two sticks per day on an average. He is currently on the following medications:
• Losartan 50mg once daily
• Aspirin 75mg once daily
• Atorvastatin 20mg once at bed time
• Ranitidine 150mg twice daily for 2 weeks

3. What are the common causes of GERD? What are the factors contributing to the development of GERD symptoms for Tshewang? (3+2 marks)
4. What are the goals of pharmacotherapy for his current clinical conditions? (2 marks)
5. What drug therapy issues can you identify for Tshewang? What changes would you recommend in his drug therapy, if any? (3+2 marks) (12 marks)', '3. Causes of GERD: incompetent lower oesophageal sphincter or frequent transient sphincter relaxations; hiatus hernia; raised intra-abdominal pressure (obesity, pregnancy, tight clothing); delayed gastric emptying; dietary factors - large, fatty or spicy meals, chocolate, peppermint, coffee, citrus, carbonated drinks; alcohol and smoking (reduce sphincter pressure and saliva); lying down or bending soon after meals; drugs - NSAIDs and aspirin, calcium channel blockers, nitrates, anticholinergics, theophylline, benzodiazepines, bisphosphonates, potassium and iron tablets. In Tshewang: smoking, alcohol use, daily aspirin (irritates the mucosa), meals followed by lying down (night symptoms), and possibly diet and weight. 4. Goals: relieve symptoms (heartburn, regurgitation, night waking); heal any oesophagitis; prevent relapse and complications such as stricture, Barrett''s oesophagus and bleeding; improve quality of life and sleep; while keeping his blood pressure and cholesterol controlled and avoiding drug adverse effects and interactions. 5. Drug therapy issues: (a) ineffective therapy - ranitidine 150 mg twice daily is weaker than a PPI for frequent and nocturnal GERD and tolerance develops; moreover ranitidine was withdrawn from the market in 2020 because of NDMA (a probable carcinogen) contamination; (b) aspirin can aggravate GERD and increase upper GI bleeding risk, and he has no gastroprotection - the indication (primary prevention?) should be reviewed; (c) self-medication with an antacid that only gives short relief and can interact with other drugs; (d) lifestyle factors not addressed. Recommendations: replace ranitidine with a PPI, e.g. omeprazole 20 mg (or pantoprazole 40 mg) once daily 30-60 minutes before breakfast for 4-8 weeks, then step down to the lowest effective dose or on-demand use; review the need for aspirin with the physician (continue with PPI if needed for secondary prevention); keep antacid only for breakthrough symptoms and take it 2 hours apart from other medicines; continue losartan and atorvastatin; give lifestyle advice.', null, '[{"point": "3. Causes: LES incompetence/ transient relaxations, hiatus hernia, raised intra-abdominal pressure (obesity, pregnancy), delayed gastric emptying, foods (fatty, spicy, chocolate, coffee, mint), alcohol, smoking, drugs (NSAIDs/ aspirin, CCBs, nitrates, anticholinergics, theophylline, bisphosphonates), large late meals, lying after meals", "marks": 3}, {"point": "Tshewang: smoking, alcohol, aspirin (mucosal injury), meals before lying down/ night symptoms, possibly diet and weight", "marks": 2}, {"point": "4. Goals: relieve symptoms, heal oesophagitis, prevent recurrence and complications (stricture, Barrett''s, bleeding), improve quality of life, while keeping BP and cholesterol controlled and avoiding adverse effects", "marks": 2}, {"point": "5. Issues: H2RA at 150 mg twice daily inadequate for frequent nocturnal GERD (and ranitidine withdrawn in 2020 for NDMA contamination); aspirin aggravates GERD/ GI bleed risk without gastroprotection; self-medication with antacid; smoking/ alcohol", "marks": 3}, {"point": "Changes: switch to PPI (e.g. omeprazole 20 mg once daily 30-60 min before breakfast for 8 weeks, then step down); review need for aspirin; space antacids; lifestyle advice; continue losartan and atorvastatin", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2021-case1', 2, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Tshewang, a 48-year-old man presents to a community pharmacy with complaints of heartburn for four to five times a week over the last few months. Other symptoms includes episodes of regurgitation with an acidic taste in his mouth. The heartburn and regurgitation usually occurs after meals and occasionally between meals. These symptoms often wake him up at night. He has no difficulty swallowing. He has been taking Digene TM syrup upon the recommendation of the pharmacist during his last visit to the pharmacy. He is looking for other medication that could ‘completely relieve’ his ongoing symptoms.
He was diagnosed GERD and prescribed with ranitidine 150mg along with the routine medications during the last review with the physician. His past medical history include hypertension and hypercholesterolemia. He is an occasional drinker and currently smokes two sticks per day on an average. He is currently on the following medications:
• Losartan 50mg once daily
• Aspirin 75mg once daily
• Atorvastatin 20mg once at bed time
• Ranitidine 150mg twice daily for 2 weeks

6. Should this patient be given an alternative empiric drug therapy over-the counter? Discuss pharmacotherapeutic alternatives available for treatment of GERD. (2+3 marks)
7. What are the factors that would compel you to refer this patient to the physician for further evaluation? (3 marks) (8 marks)', '6. He should not simply be given another empiric over-the-counter product. His GERD is physician-diagnosed, frequent (4-5 times a week) and nocturnal, has failed an antacid and an H2-blocker, and he takes daily aspirin; such patients need a proper prescription PPI course and medical review rather than repeated self-treatment (OTC PPIs are meant for short courses in infrequent heartburn). The pharmacist should contact or refer him to the physician, recommending a PPI. Pharmacotherapeutic alternatives for GERD: (1) antacids (aluminium/ magnesium hydroxide, calcium carbonate) and alginates (raft-forming, e.g. sodium alginate) - quick, short relief of mild symptoms; (2) H2-receptor antagonists (famotidine, cimetidine) - for mild to moderate or nocturnal symptoms, tolerance develops; (3) proton pump inhibitors (omeprazole, pantoprazole, esomeprazole, lansoprazole) - most effective for symptom relief and healing, first-line for frequent GERD, then step-down maintenance; (4) prokinetics (domperidone, metoclopramide) - only as adjuncts because of side effects; (5) mucosal protectants such as sucralfate (limited role, mainly pregnancy); (6) baclofen in selected refractory cases; (7) anti-reflux surgery (laparoscopic fundoplication) or endoscopic therapy for refractory disease or large hiatus hernia. 7. Refer him to the physician if there are alarm features - difficulty or pain on swallowing, unintentional weight loss, vomiting, haematemesis or black stools, anaemia, chest pain, a mass; new symptoms after age 55; symptoms continuing or recurring despite 2-4 weeks of appropriate treatment or after a PPI course; very frequent or nocturnal symptoms of long duration (risk of oesophagitis/ Barrett''s); use of aspirin, NSAIDs or anticoagulants (bleeding risk); atypical symptoms (chronic cough, hoarseness, asthma); or suspected adverse drug effects.', null, '[{"point": "6. Not empiric OTC self-treatment: he already has physician-diagnosed GERD, frequent nocturnal symptoms failing antacid/ H2RA and takes aspirin → refer/ coordinate with physician for prescription PPI (OTC PPI only short-term if symptoms are infrequent)", "marks": 2}, {"point": "Alternatives: antacids and alginates (symptom relief), H2-receptor antagonists (famotidine), proton pump inhibitors (most effective, first-line), prokinetics (domperidone/ metoclopramide - adjunct), mucosal protectants (sucralfate), surgery (fundoplication) for refractory cases", "marks": 3}, {"point": "7. Refer if: alarm symptoms (dysphagia, odynophagia, weight loss, GI bleeding/ anaemia, persistent vomiting, chest pain), age >55 with new symptoms, symptoms despite 2-4 weeks of OTC/ PPI, frequent/ nocturnal symptoms for long periods, on aspirin/ NSAIDs or anticoagulants, suspected complications or atypical symptoms", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2021-case1', 3, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Tshewang, a 48-year-old man presents to a community pharmacy with complaints of heartburn for four to five times a week over the last few months. Other symptoms includes episodes of regurgitation with an acidic taste in his mouth. The heartburn and regurgitation usually occurs after meals and occasionally between meals. These symptoms often wake him up at night. He has no difficulty swallowing. He has been taking Digene TM syrup upon the recommendation of the pharmacist during his last visit to the pharmacy. He is looking for other medication that could ‘completely relieve’ his ongoing symptoms.
He was diagnosed GERD and prescribed with ranitidine 150mg along with the routine medications during the last review with the physician. His past medical history include hypertension and hypercholesterolemia. He is an occasional drinker and currently smokes two sticks per day on an average. He is currently on the following medications:
• Losartan 50mg once daily
• Aspirin 75mg once daily
• Atorvastatin 20mg once at bed time
• Ranitidine 150mg twice daily for 2 weeks

8. What is the link between H. Pylori and GERD? Should he be given treatment for eradication of H. Pylori if he tests positive for it? (2+3 marks)
9. DigeneTM contains the following: i. Aluminium hydroxide gel ii. Magnesium hydroxide iii. Simethicone. Answer the following: (i) How do the inorganic salts help in relieving the symptoms of GERD? (2 marks) (ii) Why are the salts of aluminium and magnesium combined in the antacid formulation? (2 marks) (iii) What is the mechanism of action of simethicone? (1 mark) (10 marks)', '8. Helicobacter pylori is not a cause of GERD. The relationship is complex: infection causing corpus-predominant gastritis can reduce acid secretion and may even protect against reflux, while antral gastritis increases acid; eradication of H. pylori has not been shown to cause or worsen GERD in most studies, nor to cure it. Long-term PPI use in infected patients may worsen corpus gastritis and atrophy. If Tshewang tests positive, yes, eradication should be offered (e.g. PPI + amoxicillin + clarithromycin for 14 days, or a quadruple regimen as per local guideline): H. pylori is a class I carcinogen and causes peptic ulcer, and testing and treating is specifically recommended in patients on long-term aspirin or NSAIDs (Maastricht consensus) and before long-term PPI therapy. He must be told that eradication will not relieve his reflux symptoms, which still need PPI therapy and lifestyle changes. 9(i) Aluminium hydroxide and magnesium hydroxide are weak bases that react with hydrochloric acid in the stomach to form water and salts, raising gastric pH; refluxed contents become less acidic, pepsin activity falls, and heartburn is relieved quickly (within minutes) though briefly. (ii) Magnesium hydroxide acts fast but has a laxative effect (osmotic diarrhoea); aluminium hydroxide acts slowly and causes constipation. Combining them balances the effects on the bowel and gives both rapid and longer-lasting neutralisation. (iii) Simethicone is an antifoaming agent that lowers the surface tension of gas bubbles in the gut so small bubbles join into larger ones that are easily expelled by belching or flatus, relieving bloating and flatulence.', null, '[{"point": "8. H. pylori does not cause GERD; the relation is complex - corpus gastritis can reduce acid (possibly protective), and eradication neither causes nor cures GERD; PPIs in infected patients may worsen corpus gastritis", "marks": 2}, {"point": "Yes, if he tests positive, eradicate it (triple/ quadruple therapy) - to reduce peptic ulcer and gastric cancer risk, especially as he takes long-term aspirin (Maastricht guidance); explain it will not by itself relieve GERD, which needs PPI", "marks": 3}, {"point": "9(i) Weak bases neutralise gastric acid, raise gastric pH so refluxed material is less acidic and pepsin less active → quick relief of heartburn", "marks": 2}, {"point": "9(ii) Aluminium hydroxide is slow-acting and constipating; magnesium hydroxide fast-acting and laxative; the combination balances bowel effects and gives fast and prolonged action", "marks": 2}, {"point": "9(iii) Simethicone (antifoaming agent) lowers the surface tension of gas bubbles so they coalesce and are released by belching/ flatus - relieves bloating", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2021-case1', 4, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Tshewang, a 48-year-old man presents to a community pharmacy with complaints of heartburn for four to five times a week over the last few months. Other symptoms includes episodes of regurgitation with an acidic taste in his mouth. The heartburn and regurgitation usually occurs after meals and occasionally between meals. These symptoms often wake him up at night. He has no difficulty swallowing. He has been taking Digene TM syrup upon the recommendation of the pharmacist during his last visit to the pharmacy. He is looking for other medication that could ‘completely relieve’ his ongoing symptoms.
He was diagnosed GERD and prescribed with ranitidine 150mg along with the routine medications during the last review with the physician. His past medical history include hypertension and hypercholesterolemia. He is an occasional drinker and currently smokes two sticks per day on an average. He is currently on the following medications:
• Losartan 50mg once daily
• Aspirin 75mg once daily
• Atorvastatin 20mg once at bed time
• Ranitidine 150mg twice daily for 2 weeks

10. What is the mechanism of action of prokinetic agents? Discuss the role of prokinetic agents in treatment of GERD. (2+3 marks)
11. Discuss the non-pharmacological interventions Tshewang can consider. (5 marks) (10 marks)', '10. Prokinetic agents increase gastrointestinal motility. Metoclopramide blocks dopamine D2 receptors in the gut (and chemoreceptor trigger zone) and acts as a 5-HT4 agonist, increasing acetylcholine release from myenteric neurons; domperidone is a peripheral D2 antagonist. They raise lower oesophageal sphincter pressure, improve oesophageal clearance and speed gastric emptying. Role in GERD: they reduce reflux only modestly, are much less effective than PPIs, and are not used alone; they may be added short-term to acid suppression in patients with regurgitation-predominant symptoms, bloating or proven delayed gastric emptying. Their use is limited by adverse effects - metoclopramide causes drowsiness, extrapyramidal reactions and tardive dyskinesia (maximum 5 days in many guidelines), domperidone can prolong the QT interval and cause arrhythmias (avoid in cardiac disease, maximum 10 mg three times daily for a short time). 11. Non-pharmacological measures: stop smoking (nicotine lowers sphincter pressure) and limit or avoid alcohol; avoid personal trigger foods - fatty and fried food, spicy food (chilli/ ema datshi in large amounts), chocolate, coffee and strong tea, peppermint, citrus and carbonated drinks; eat smaller, more frequent meals and do not eat within 2-3 hours of bedtime; raise the head of the bed by 15-20 cm (blocks under the bed legs) or sleep on the left side, since his symptoms wake him at night; lose weight if overweight; avoid tight belts and bending or lying down after meals; manage stress; review medicines that worsen reflux with his doctor.', null, '[{"point": "10. Prokinetics: dopamine D2 antagonists (metoclopramide, domperidone) block inhibitory dopamine in the gut, metoclopramide also 5-HT4 agonism → increased acetylcholine release, raised LES tone, faster gastric emptying and oesophageal clearance", "marks": 2}, {"point": "Role: limited - only as adjunct to acid suppression in patients with delayed gastric emptying/ regurgitation-predominant symptoms; not monotherapy; adverse effects restrict use (metoclopramide extrapyramidal effects/ tardive dyskinesia, domperidone QT prolongation) - short courses, lowest dose", "marks": 3}, {"point": "11. Stop smoking; limit alcohol; avoid trigger foods (fatty, spicy, coffee, chocolate, mint, citrus, carbonated drinks); small frequent meals, no meals 2-3 h before bed; raise the head of the bed 15-20 cm/ sleep on left side; weight loss if overweight; avoid tight clothing and bending after meals; stress reduction", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2021-case1', 5, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mrs Karmo, a 46-year-old lady presents to Emergency Department with complaint of fever, chills and shortness of breath. Her symptoms started about 2 weeks ago. She had undergone incision and drainage of a skin abscess a month ago.
Upon examination by the physician on duty, her blood pressure was found 148/88mmHg, heart rate 112bpm, respiration rate 26 and temperature 39.0°C. S1 and S2 were normal, while S3 and Systolic murmur was heard. Her ECG revealed non-specific T wave changes. Transesophageal echocardiography showed vegetation on mitral valve with regurgitation.
Her past medical histories include diabetes mellitus (10 years) and hypertension (12 years). She is allergic to penicillins.
Following are some of the laboratory parameters (result, reference range):
Haemoglobin 11.5g/dL (11.0-16.0)
WBC 6.2 x 10^9/L (4.0 – 11 x 10^9)
Platelets 280 x 10^9/L (150 – 450 x 10^9)
Plasma sodium 136mmol/L (135 -145)
Plasma potassium 6.5mmol/L (3.5 – 4.5)
Plasma urea 6mmol/L (3.3 – 6)
Plasma creatinine 1.5mg/dL (0.8 – 1.4)
Plasma glucose (random) 172mg/dL (110 - 160)
Alkaline phosphatase 210IU/L (<140)
Alkaline aminotransferase 60IU/L (<59)
Bilirubin 62µmol/L (<59)
Her blood cultures were positive for Staphylococcus aureus. She was diagnosed as S. aureus endocarditis with hyperkalaemia and renal insufficiency. She was empirically started on intravenous vancomycin with dose adjusted for her renal insufficiency. Susceptibility testing subsequently showed the organism to be sensitive to oxacillin and vancomycin.

1. What is endocarditis? What are the signs and symptoms that indicate presence of endocarditis in the patient? (2+3 marks)
2. What risk factors does Mrs Karmo have in developing infective endocarditis? (3 marks)
3. Enlist the common organisms (other than S. aureus) implicated in infective endocarditis? (2 marks) (10 marks)', '1. Infective endocarditis is an infection of the endocardium, mostly the heart valves, in which microorganisms (usually bacteria) settle on damaged or normal endothelium and form vegetations of platelets, fibrin and microbes; it can destroy valves and cause emboli. Signs and symptoms in Mrs Karmo: fever of 39 °C with chills for 2 weeks; tachycardia (112 bpm) and tachypnoea; shortness of breath; a new systolic murmur and S3 (mitral regurgitation and heart failure); transoesophageal echocardiography showing a mitral valve vegetation with regurgitation; and blood cultures positive for Staphylococcus aureus - these fulfil the major modified Duke criteria. 2. Risk factors: recent incision and drainage of a skin abscess a month ago (source of S. aureus bacteraemia); diabetes mellitus for 10 years (impaired immunity, more S. aureus carriage and skin infections); renal insufficiency and long-standing hypertension (possible valve/ endothelial damage); middle age. 3. Other organisms: viridans group streptococci (oral flora, after dental procedures), Streptococcus gallolyticus (bovis, linked to colon cancer), enterococci (E. faecalis, after GI/ GU procedures), coagulase-negative staphylococci such as S. epidermidis (prosthetic valves and devices), HACEK group (Haemophilus, Aggregatibacter, Cardiobacterium, Eikenella, Kingella), and fungi such as Candida and Aspergillus.', null, '[{"point": "1. Infective endocarditis: infection (usually bacterial) of the endocardial surface of the heart, mainly valves, forming vegetations of platelets, fibrin and microbes", "marks": 2}, {"point": "Her signs: fever 39 °C and chills, tachycardia, new systolic murmur (mitral regurgitation) and S3, shortness of breath (heart failure), vegetation on TEE, positive blood cultures for S. aureus", "marks": 3}, {"point": "2. Recent invasive procedure on infected skin (incision and drainage of abscess → S. aureus bacteraemia), diabetes mellitus (impaired immunity), haemodialysis/ renal insufficiency and hypertension as contributory; age", "marks": 3}, {"point": "3. Viridans streptococci, Streptococcus gallolyticus (bovis), enterococci, coagulase-negative staphylococci (prosthetic valves), HACEK organisms, fungi (Candida)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2021-case2', 1, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mrs Karmo, a 46-year-old lady presents to Emergency Department with complaint of fever, chills and shortness of breath. Her symptoms started about 2 weeks ago. She had undergone incision and drainage of a skin abscess a month ago.
Upon examination by the physician on duty, her blood pressure was found 148/88mmHg, heart rate 112bpm, respiration rate 26 and temperature 39.0°C. S1 and S2 were normal, while S3 and Systolic murmur was heard. Her ECG revealed non-specific T wave changes. Transesophageal echocardiography showed vegetation on mitral valve with regurgitation.
Her past medical histories include diabetes mellitus (10 years) and hypertension (12 years). She is allergic to penicillins.
Following are some of the laboratory parameters (result, reference range):
Haemoglobin 11.5g/dL (11.0-16.0)
WBC 6.2 x 10^9/L (4.0 – 11 x 10^9)
Platelets 280 x 10^9/L (150 – 450 x 10^9)
Plasma sodium 136mmol/L (135 -145)
Plasma potassium 6.5mmol/L (3.5 – 4.5)
Plasma urea 6mmol/L (3.3 – 6)
Plasma creatinine 1.5mg/dL (0.8 – 1.4)
Plasma glucose (random) 172mg/dL (110 - 160)
Alkaline phosphatase 210IU/L (<140)
Alkaline aminotransferase 60IU/L (<59)
Bilirubin 62µmol/L (<59)
Her blood cultures were positive for Staphylococcus aureus. She was diagnosed as S. aureus endocarditis with hyperkalaemia and renal insufficiency. She was empirically started on intravenous vancomycin with dose adjusted for her renal insufficiency. Susceptibility testing subsequently showed the organism to be sensitive to oxacillin and vancomycin.

4. What are the goals of pharmacotherapy for endocarditis? (3 marks)
5. Discuss the empirical treatment choices of antibiotics for native valve endocarditis. How is the treatment approach for prosthetic valve endocarditis different from native valve endocarditis? (3+2 marks)
6. Why do you think cloxacillin is not being used for Mrs Karmo despite S. aureus being sensitive to oxacillin? (2 marks) (10 marks)', '4. Goals of pharmacotherapy: eradicate the infecting organism and sterilise the vegetations using bactericidal antibiotics in high doses for a prolonged period (usually 4-6 weeks IV) because organisms deep in vegetations are hard to reach; relieve symptoms and clear bacteraemia; prevent and treat complications such as heart failure, embolism, abscess and renal impairment; avoid drug toxicity (nephro- and ototoxicity) by monitoring; prevent relapse and recurrence. 5. Empirical therapy for native valve endocarditis (before cultures are known; e.g. ESC/ BSAC guidance): amoxicillin or ampicillin with (flu)cloxacillin, with or without gentamicin; in penicillin allergy or suspected MRSA: vancomycin plus gentamicin (or ceftriaxone in some guidelines); acute presentations with sepsis should cover S. aureus. Therapy is then narrowed according to the organism and sensitivity (e.g. flucloxacillin or cefazolin for MSSA, benzylpenicillin or ceftriaxone for sensitive streptococci). Prosthetic valve endocarditis is different: it is more often caused by staphylococci including coagulase-negative staphylococci and MRSA, so empirical therapy is vancomycin plus gentamicin plus rifampicin (rifampicin added after 3-5 days for its activity on biofilm); treatment lasts at least 6 weeks, and early surgery is more often needed. 6. Mrs Karmo is allergic to penicillins. Cloxacillin (like oxacillin) is a penicillinase-resistant penicillin, so it carries the risk of an allergic reaction including anaphylaxis; therefore vancomycin is used. (If the allergy is a non-severe rash, cefazolin or penicillin skin testing/ desensitisation could allow a beta-lactam, which is more effective than vancomycin against MSSA.)', null, '[{"point": "4. Eradicate the organism and sterilise vegetations (bactericidal drugs, high doses, long IV course 4-6 weeks), relieve symptoms, prevent and manage complications (heart failure, emboli, abscess, renal injury), avoid drug toxicity, prevent relapse", "marks": 3}, {"point": "5. Native valve empirical: amoxicillin/ ampicillin + (flu)cloxacillin ± gentamicin, or vancomycin + gentamicin (or ceftriaxone) when penicillin allergic or MRSA likely; adjust to culture result", "marks": 3}, {"point": "Prosthetic valve: covers staphylococci incl. MRSA/ CoNS - vancomycin + gentamicin + rifampicin, longer treatment (≥6 weeks), early surgery more often", "marks": 2}, {"point": "6. She is allergic to penicillins; cloxacillin is a penicillin, so cross-reaction risk → vancomycin (or cefazolin if allergy is non-severe)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2021-case2', 2, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mrs Karmo, a 46-year-old lady presents to Emergency Department with complaint of fever, chills and shortness of breath. Her symptoms started about 2 weeks ago. She had undergone incision and drainage of a skin abscess a month ago.
Upon examination by the physician on duty, her blood pressure was found 148/88mmHg, heart rate 112bpm, respiration rate 26 and temperature 39.0°C. S1 and S2 were normal, while S3 and Systolic murmur was heard. Her ECG revealed non-specific T wave changes. Transesophageal echocardiography showed vegetation on mitral valve with regurgitation.
Her past medical histories include diabetes mellitus (10 years) and hypertension (12 years). She is allergic to penicillins.
Following are some of the laboratory parameters (result, reference range):
Haemoglobin 11.5g/dL (11.0-16.0)
WBC 6.2 x 10^9/L (4.0 – 11 x 10^9)
Platelets 280 x 10^9/L (150 – 450 x 10^9)
Plasma sodium 136mmol/L (135 -145)
Plasma potassium 6.5mmol/L (3.5 – 4.5)
Plasma urea 6mmol/L (3.3 – 6)
Plasma creatinine 1.5mg/dL (0.8 – 1.4)
Plasma glucose (random) 172mg/dL (110 - 160)
Alkaline phosphatase 210IU/L (<140)
Alkaline aminotransferase 60IU/L (<59)
Bilirubin 62µmol/L (<59)
Her blood cultures were positive for Staphylococcus aureus. She was diagnosed as S. aureus endocarditis with hyperkalaemia and renal insufficiency. She was empirically started on intravenous vancomycin with dose adjusted for her renal insufficiency. Susceptibility testing subsequently showed the organism to be sensitive to oxacillin and vancomycin.

7. Do you think vancomycin is appropriate antibiotic choice for Mrs Karmo? Why is dose adjustment required for vancomycin in renal insufficiency? (3+2 marks)
8. What is the mechanism of action of vancomycin? Describe its antimicrobial spectrum. (2+3 marks) (10 marks)', '7. Vancomycin is an acceptable choice for Mrs Karmo because she has a penicillin allergy and it is active against both MSSA and MRSA, which was important before sensitivity results were known. However, for methicillin-sensitive S. aureus, vancomycin is less rapidly bactericidal and associated with more treatment failure than anti-staphylococcal beta-lactams; once the organism is known to be oxacillin-sensitive, the allergy history should be clarified - if it was not anaphylaxis, cefazolin is preferred, or penicillin skin testing and desensitisation can be considered; daptomycin is another alternative. Vancomycin must be monitored by levels. Dose adjustment in renal insufficiency: vancomycin is not metabolised and about 90% is excreted unchanged by glomerular filtration; when creatinine clearance falls its half-life increases greatly (from about 6 hours to several days), so standard doses accumulate and cause nephrotoxicity and ototoxicity. The loading dose stays the same (based on weight) but maintenance doses are reduced or the interval extended according to creatinine clearance and measured trough/ AUC levels. 8. Mechanism: vancomycin is a glycopeptide that binds with high affinity to the D-alanyl-D-alanine terminus of the peptidoglycan precursor units, blocking their incorporation (transglycosylation) and cross-linking (transpeptidation) into the cell wall; the cell wall is weakened and the bacterium dies (slow, time-dependent bactericidal action, bacteriostatic against enterococci). Spectrum: only Gram-positive bacteria, because it is too large to cross the Gram-negative outer membrane - Staphylococcus aureus including MRSA, coagulase-negative staphylococci, streptococci including penicillin-resistant Streptococcus pneumoniae, enterococci (except vancomycin-resistant strains), Clostridioides difficile (oral vancomycin), Corynebacterium (including JK), Listeria and Bacillus species. It has no useful activity against Gram-negative bacteria.', null, '[{"point": "7. Yes, acceptable because of true penicillin allergy and it covers MSSA and MRSA; but it is less rapidly bactericidal than beta-lactams for MSSA - if allergy is mild, cefazolin (or desensitisation) preferred; daptomycin alternative; needs TDM", "marks": 3}, {"point": "Vancomycin is ~90% excreted unchanged by glomerular filtration; in renal impairment it accumulates → nephrotoxicity, ototoxicity; so dose interval/ dose adjusted by CrCl and serum levels", "marks": 2}, {"point": "8. MOA: glycopeptide binds D-alanyl-D-alanine terminal of cell-wall precursors, blocking transglycosylation and transpeptidation → inhibits peptidoglycan synthesis; bactericidal (slowly)", "marks": 2}, {"point": "Spectrum: Gram-positive only - MRSA/ MSSA, coagulase-negative staphylococci, streptococci incl. penicillin-resistant pneumococci, enterococci (not VRE), Clostridioides difficile (oral), Corynebacterium, Listeria; no Gram-negative activity", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2021-case2', 3, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mrs Karmo, a 46-year-old lady presents to Emergency Department with complaint of fever, chills and shortness of breath. Her symptoms started about 2 weeks ago. She had undergone incision and drainage of a skin abscess a month ago.
Upon examination by the physician on duty, her blood pressure was found 148/88mmHg, heart rate 112bpm, respiration rate 26 and temperature 39.0°C. S1 and S2 were normal, while S3 and Systolic murmur was heard. Her ECG revealed non-specific T wave changes. Transesophageal echocardiography showed vegetation on mitral valve with regurgitation.
Her past medical histories include diabetes mellitus (10 years) and hypertension (12 years). She is allergic to penicillins.
Following are some of the laboratory parameters (result, reference range):
Haemoglobin 11.5g/dL (11.0-16.0)
WBC 6.2 x 10^9/L (4.0 – 11 x 10^9)
Platelets 280 x 10^9/L (150 – 450 x 10^9)
Plasma sodium 136mmol/L (135 -145)
Plasma potassium 6.5mmol/L (3.5 – 4.5)
Plasma urea 6mmol/L (3.3 – 6)
Plasma creatinine 1.5mg/dL (0.8 – 1.4)
Plasma glucose (random) 172mg/dL (110 - 160)
Alkaline phosphatase 210IU/L (<140)
Alkaline aminotransferase 60IU/L (<59)
Bilirubin 62µmol/L (<59)
Her blood cultures were positive for Staphylococcus aureus. She was diagnosed as S. aureus endocarditis with hyperkalaemia and renal insufficiency. She was empirically started on intravenous vancomycin with dose adjusted for her renal insufficiency. Susceptibility testing subsequently showed the organism to be sensitive to oxacillin and vancomycin.

9. Enlist the adverse effects associated with vancomycin. What are the clinical and laboratory parameters that should be monitored to avoid adverse effects with vancomycin? (3+2 marks)
10. What is vancomycin flushing syndrome? How can it be prevented? (2+3 marks) (10 marks)', '9. Adverse effects of vancomycin: vancomycin flushing (''red man'') syndrome with fast infusion; nephrotoxicity (acute kidney injury, more likely at high troughs and with aminoglycosides, loop diuretics or piperacillin-tazobactam); ototoxicity (tinnitus, hearing loss, rare); thrombophlebitis at the infusion site; neutropenia and thrombocytopenia with prolonged use; hypersensitivity - drug fever, rash, rarely DRESS, SJS/ TEN, linear IgA dermatosis; hypotension with rapid infusion. Monitoring: serum creatinine and urine output at baseline and at least 2-3 times weekly (more often in her renal impairment); vancomycin trough levels or AUC-guided dosing; complete blood count weekly during long courses; hearing and tinnitus; the infusion site; blood pressure and flushing during infusion; temperature, blood cultures and clinical response to judge efficacy. 10. Vancomycin flushing syndrome (formerly ''red man syndrome'') is an infusion-related reaction, not a true allergy: rapid infusion causes direct, non-IgE-mediated release of histamine from mast cells and basophils, producing flushing, an itchy erythematous rash on the face, neck and upper body, and sometimes hypotension, chest pain, muscle spasm and angioedema. Prevention: give each dose by slow IV infusion over at least 60 minutes (no faster than 10 mg/min; e.g. 1.5-2 g over 2 hours), properly diluted; premedicate with an antihistamine (e.g. diphenhydramine or chlorphenamine, with or without an H2 blocker) in patients who had it before or need large doses; avoid giving at the same time as other histamine-releasing drugs such as opioids and some muscle relaxants. If it occurs, stop the infusion, give an antihistamine and restart at a slower rate; it does not mean the patient can never receive vancomycin.', null, '[{"point": "9. Adverse effects: vancomycin flushing (red man) syndrome, nephrotoxicity (especially with aminoglycosides), ototoxicity, thrombophlebitis, neutropenia/ thrombocytopenia, drug fever/ rash (DRESS, SJS rare), hypotension with rapid infusion", "marks": 3}, {"point": "Monitoring: serum creatinine/ urine output, trough level or AUC (TDM), CBC (long courses), hearing/ tinnitus, infusion site, signs of flushing/ BP during infusion, temperature and clinical response", "marks": 2}, {"point": "10. Infusion-related (not true allergy) non-IgE histamine release from mast cells with rapid infusion → flushing, pruritus and rash of face, neck and upper trunk, possibly hypotension and angioedema", "marks": 2}, {"point": "Prevention: infuse slowly over at least 60 min (≤10 mg/min, longer for doses >1 g), dilute adequately, premedicate with antihistamine (H1 ± H2 blocker) if previously occurred, avoid with other histamine-releasing drugs (opioids, muscle relaxants)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2021-case2', 4, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mrs Karmo, a 46-year-old lady presents to Emergency Department with complaint of fever, chills and shortness of breath. Her symptoms started about 2 weeks ago. She had undergone incision and drainage of a skin abscess a month ago.
Upon examination by the physician on duty, her blood pressure was found 148/88mmHg, heart rate 112bpm, respiration rate 26 and temperature 39.0°C. S1 and S2 were normal, while S3 and Systolic murmur was heard. Her ECG revealed non-specific T wave changes. Transesophageal echocardiography showed vegetation on mitral valve with regurgitation.
Her past medical histories include diabetes mellitus (10 years) and hypertension (12 years). She is allergic to penicillins.
Following are some of the laboratory parameters (result, reference range):
Haemoglobin 11.5g/dL (11.0-16.0)
WBC 6.2 x 10^9/L (4.0 – 11 x 10^9)
Platelets 280 x 10^9/L (150 – 450 x 10^9)
Plasma sodium 136mmol/L (135 -145)
Plasma potassium 6.5mmol/L (3.5 – 4.5)
Plasma urea 6mmol/L (3.3 – 6)
Plasma creatinine 1.5mg/dL (0.8 – 1.4)
Plasma glucose (random) 172mg/dL (110 - 160)
Alkaline phosphatase 210IU/L (<140)
Alkaline aminotransferase 60IU/L (<59)
Bilirubin 62µmol/L (<59)
Her blood cultures were positive for Staphylococcus aureus. She was diagnosed as S. aureus endocarditis with hyperkalaemia and renal insufficiency. She was empirically started on intravenous vancomycin with dose adjusted for her renal insufficiency. Susceptibility testing subsequently showed the organism to be sensitive to oxacillin and vancomycin.

11. What is the recommended trough concentration of vancomycin? (2 marks)
12. What could have contributed to hyperkalaemia in this patient? (3 marks)
13. Who are at high risk of developing infective endocarditis? What are the scenarios in which antibiotic prophylaxis should be considered to prevent endocarditis? (3+2 marks) (10 marks)', '11. Older IDSA guidance recommends vancomycin trough concentrations of 15-20 mg/L for serious infections such as endocarditis, osteomyelitis, meningitis and MRSA pneumonia (10-15 mg/L for less severe infections), and troughs should never be below 10 mg/L to avoid resistance. The 2020 ASHP/ IDSA consensus now recommends AUC-guided dosing with a target AUC24/MIC of 400-600 (MIC 1 mg/L) for serious MRSA infections, because high troughs increase nephrotoxicity without better outcomes. 12. Possible contributors to her hyperkalaemia (6.5 mmol/L): renal insufficiency (creatinine 1.5 mg/dL) reducing potassium excretion; diabetes mellitus - insulin deficiency shifts potassium out of cells, and diabetic nephropathy can cause hyporeninaemic hypoaldosteronism (type 4 renal tubular acidosis); antihypertensive drugs she probably takes such as ACE inhibitors, ARBs or potassium-sparing diuretics (and NSAIDs or potassium supplements if any); sepsis with tissue breakdown and metabolic acidosis; hyperglycaemia (glucose 172 mg/dL). A haemolysed blood sample (pseudohyperkalaemia) should be excluded by repeating the test. 13. Patients at highest risk of infective endocarditis (AHA/ ESC): those with prosthetic heart valves or prosthetic material used for valve repair (including transcatheter valves); previous infective endocarditis; congenital heart disease - unrepaired cyanotic disease, repaired defects with prosthetic material during the first 6 months, or residual defects next to prosthetic material; cardiac transplant recipients with valve disease; also people who inject drugs, and patients with rheumatic heart disease (common in South Asia), on haemodialysis or with indwelling catheters are at increased risk. Antibiotic prophylaxis is recommended only for these highest-risk patients undergoing dental procedures that involve manipulation of the gingival tissue or the periapical region of teeth or perforation of the oral mucosa (e.g. extractions, scaling): amoxicillin 2 g orally (50 mg/kg for children) 30-60 minutes before; in penicillin allergy azithromycin/ clarithromycin 500 mg or doxycycline (clindamycin is no longer recommended by AHA 2021). Routine prophylaxis is not recommended for respiratory, GI or genitourinary procedures, though infected sites being operated on should be treated.', null, '[{"point": "11. 15-20 mg/L for serious infections such as endocarditis (10-15 mg/L for less severe); current guidelines (2020) prefer AUC/MIC 400-600 guided dosing, troughs not below 10 mg/L to avoid resistance", "marks": 2}, {"point": "12. Renal insufficiency (reduced K excretion), diabetes (insulin deficiency, hyporeninaemic hypoaldosteronism/ type 4 RTA), likely ACE inhibitor/ ARB or potassium-sparing drugs for her hypertension, tissue breakdown/ acidosis in sepsis, hyperglycaemia; exclude haemolysed sample (pseudohyperkalaemia)", "marks": 3}, {"point": "13. High risk: prosthetic heart valves/ prosthetic material for valve repair, previous infective endocarditis, certain congenital heart disease (unrepaired cyanotic, repaired with prosthetic material for 6 months or with residual defect), cardiac transplant with valvulopathy; also IV drug users, rheumatic heart disease", "marks": 3}, {"point": "Prophylaxis only for high-risk patients undergoing dental procedures involving manipulation of gingiva/ periapical region or perforation of oral mucosa (amoxicillin 2 g orally 30-60 min before; clindamycin/ azithromycin if allergic); not routinely for GI/ GU procedures (AHA/ ESC)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Pharmacy", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2021-case2', 5, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which potassium-sparing diuretic is also used for hirsutism (for example in polycystic ovary syndrome) because of its anti-androgenic action?', null, 'Spironolactone blocks androgen receptors and reduces androgen production; amiloride and triamterene have no anti-androgen effect.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: FDA label, spironolactone https://dailymed.nlm.nih.gov/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Indapamide', false, 1), ('B', 'Spironolactone', true, 2), ('C', 'Triamterene', false, 3), ('D', 'Amiloride', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Nitrofurantoin is most appropriately used for', null, 'Nitrofurantoin reaches effective levels only in the bladder urine, not in kidney tissue or blood.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'community-acquired pneumonia', false, 1), ('B', 'acute pyelonephritis', false, 2), ('C', 'bacteraemia', false, 3), ('D', 'uncomplicated lower urinary tract infection (cystitis)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which organism is intrinsically resistant to ampicillin?', null, 'Klebsiella produces a chromosomal beta-lactamase (SHV-1) that destroys ampicillin; the others are usually ampicillin-susceptible.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Enterococcus faecalis', false, 1), ('B', 'Streptococcus pyogenes', false, 2), ('C', 'Klebsiella pneumoniae', true, 3), ('D', 'Listeria monocytogenes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most widely used tablet lubricant, normally used at about 0.25-1% w/w, which can slow disintegration and dissolution if over-mixed, is', null, 'Magnesium stearate is hydrophobic; prolonged blending coats particles and delays wetting. Microcrystalline cellulose and lactose are fillers; starch paste is a binder.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Handbook of Pharmaceutical Excipients - magnesium stearate monograph (summary) https://www.ncbi.nlm.nih.gov/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'magnesium stearate', true, 1), ('B', 'lactose', false, 2), ('C', 'starch paste', false, 3), ('D', 'microcrystalline cellulose', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is controlled internationally as a narcotic drug under the UN Single Convention on Narcotic Drugs, 1961?', null, 'Opioids such as morphine are under the 1961 Single Convention; diazepam and phenobarbitone are psychotropic substances under the 1971 Convention.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: UNODC, Single Convention on Narcotic Drugs, 1961 https://www.unodc.org/unodc/en/treaties/single-convention.html"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Diazepam', false, 1), ('B', 'Phenobarbitone', false, 2), ('C', 'Ibuprofen', false, 3), ('D', 'Morphine', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
update public.questions set flagged = true, flag_note = 'Uncertain fact: the subject expert must check the answer before publishing.' where id in (select id from me_q where key in ('M26', 'S4'));
commit;

-- ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'pharmacy', 'Pharmacy' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'pharmacy') is null then raise exception 'unknown specialisation pharmacy'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A diabetic patient was recently initiated on oral hypoglycaemic agent. She comes back to the pharmacy with complaint of intense gastric irritation. Which of the following agent she is most likely to have been put on?', null, 'Metformin (a biguanide) commonly causes GI upset - nausea, abdominal discomfort, diarrhoea; take with meals, titrate slowly.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Meglitinide', false, 1), ('B', 'DPP inhibitor', false, 2), ('C', 'Sulphonylurea', false, 3), ('D', 'Biguanide', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Metronidazole is a drug of choice in all of the following conditions, EXCEPT:', null, 'Metronidazole has no antifungal activity; candidiasis is treated with azoles/ nystatin.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Amoebiasis', false, 1), ('B', 'Clostridium difficile infection', false, 2), ('C', 'Trichomoniasis', false, 3), ('D', 'Candidiasis', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following activity is responsible for extrapyramidal side effects associated with antipsychotics?', null, 'Blocking D2 receptors in the nigrostriatal pathway causes extrapyramidal effects.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Antiadrenergic', false, 1), ('B', 'Antidopaminergic', true, 2), ('C', 'Anticholinergic', false, 3), ('D', 'Seretonnergic', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is in correct descending order of steroids in terms of potency?', null, 'Relative glucocorticoid potency: dexamethasone ~25-30, methylprednisolone 5, prednisolone 4, hydrocortisone 1.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Prednisolone > Dexamethasone > Hydrocortisone > Methylprednisolone', false, 1), ('B', 'Methylpredisolone > Prednisolone > Dexamethasone > Hydrocortisone', false, 2), ('C', 'Dexamethasone > Prednisolone > Methylprednisolone > Hydrocortisone', false, 3), ('D', 'Dexamethasone > Methylprednisolone > Prednisolone > Hydrocortisone', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following opioid analgesics should not be used for long term analgesia?', null, 'Pethidine''s metabolite norpethidine accumulates and causes seizures; short action - not for long-term pain.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Morphine', false, 1), ('B', 'Buprenorphine', false, 2), ('C', 'Codeine', false, 3), ('D', 'Pethidine', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following vaccines requires to be administered annually depending on the strain of organisms expected in the upcoming season?', null, 'Influenza vaccine composition is updated each season, so it is given yearly.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pneumococcal vaccine', false, 1), ('B', 'Influenzae vaccine', true, 2), ('C', 'Varicella vaccine', false, 3), ('D', 'Measles & Rubella vaccine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following sweetener is not suitable for use in patients with phenylketonuria?', null, 'Aspartame is metabolised to phenylalanine - avoid in phenylketonuria.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Saccharin', false, 1), ('B', 'Aspartame', true, 2), ('C', 'Sucrose', false, 3), ('D', 'Mannitol', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The apparent volume of distribution of a drug is 500L. If the target dose required is 2.0µgL-1, what should be the loading dose?', null, 'Loading dose = Vd x target concentration = 500 L x 2.0 µg/L = 1000 µg.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1000µg', true, 1), ('B', '250µg', false, 2), ('C', '2000µg', false, 3), ('D', '500µg', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is an antibiotic of choice for treatment of ricketssial disease?', null, 'Doxycycline is the drug of choice for rickettsial infections (scrub typhus, typhus, spotted fevers).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Doxycycline', true, 1), ('B', 'Ampicillin', false, 2), ('C', 'Vancomycin', false, 3), ('D', 'Erythromycin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All the following statements about tricyclic antidepressants are true, EXCEPT:', null, 'TCAs are not first line (toxicity in overdose, anticholinergic effects); SSRIs are first line.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'They act by inhibiting reuptake of noradrenaline and serotonin.', false, 1), ('B', 'They are associated with anticholinergic side effects.', false, 2), ('C', 'They are the first-line antidepressants currently available.', true, 3), ('D', 'They are also effective in treatment of neuropathic pain.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not an enzyme inducer?', null, 'Erythromycin is a CYP3A4 INHIBITOR; rifampicin, carbamazepine and phenobarbital are inducers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rifampicin', false, 1), ('B', 'Phenobarbitone', false, 2), ('C', 'Carbamazepine', false, 3), ('D', 'Erythromycin', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following antibiotic is not suitable for treatment of MRSA?', null, 'MRSA is resistant to all beta-lactams including carbapenems (except ceftaroline).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Teicoplanin', false, 1), ('B', 'Linezolid', false, 2), ('C', 'Vancomycin', false, 3), ('D', 'Meropenem', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following antipsychotics is least likely to cause metabolic side effects?', null, 'Aripiprazole (partial D2 agonist) has low risk of weight gain, diabetes and dyslipidaemia; olanzapine is the worst.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Aripiprazole', true, 1), ('B', 'Quetiapine', false, 2), ('C', 'Risperidone', false, 3), ('D', 'Olanzepine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Angiontensin converting enzyme inhibitors and angiotensin receptor blockers have in common most of the adverse effects, EXCEPT:', null, 'Dry cough is from bradykinin accumulation with ACE inhibitors; ARBs rarely cause it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dry cough', true, 1), ('B', 'Hyperkalaemia', false, 2), ('C', 'Hypotension', false, 3), ('D', 'Dizziness', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following agent is preferred for rate control in patients with atrial fibrillation and heart failure?', null, 'In AF with heart failure, rate control uses a beta-blocker and/or digoxin; verapamil is negatively inotropic, dofetilide is a rhythm drug.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dofetilide', false, 1), ('B', 'Verapamil', false, 2), ('C', 'Digoxin', true, 3), ('D', 'Amiodarone', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following oral hypoglycaemic agents is contraindicated in heart failure?', null, 'Pioglitazone causes fluid retention and is contraindicated in heart failure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pioglitazone', true, 1), ('B', 'Vildagliptin', false, 2), ('C', 'Glipizide', false, 3), ('D', 'Metformin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A HIV patient recently started on antiretroviral medication reports of occasional hallucination. Which of the following medications would you attribute this to?', null, 'Efavirenz causes CNS effects - vivid dreams, dizziness, hallucinations, depression.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Emtricitabine', false, 1), ('B', 'Efavirenz', true, 2), ('C', 'Zidovudine', false, 3), ('D', 'Nevirapine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All the following statements about fluoxetine is incorrect, EXCEPT:', null, 'Fluoxetine is activating and is usually taken in the morning to avoid insomnia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It is used for treatment of peripheral neuropathies.', false, 1), ('B', 'It is the antidepressant of choice in pregnancy.', false, 2), ('C', 'Its daily dose is preferably given in the morning.', true, 3), ('D', 'It is no longer used as the first-line antidepressant because of extrapyramidal side effects.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The structure given below is a synthetic antibacterial agent:
[structure shown in the figure]
To which class of antibiotics does this compound belong?', null, 'The 4-quinolone-3-carboxylic acid with 6-fluoro, 7-piperazinyl and 1-cyclopropyl groups is ciprofloxacin, a fluoroquinolone.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), '/papers/me/tech3-pharm-2018-ciprofloxacin.png')
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Macrolide', false, 1), ('B', 'Fluoroquinolone', true, 2), ('C', 'Aminoglycoside', false, 3), ('D', 'Nitrofuran', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a catecholamine?', null, 'Phenylephrine lacks the catechol (3,4-dihydroxy) ring - it is a non-catecholamine.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Phenylephrine', true, 1), ('B', 'Dopamine', false, 2), ('C', 'Adrenaline', false, 3), ('D', 'Noradrenaline', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Who is attributed to have isolated and extracted morphine from opium?', null, 'Friedrich Sertürner isolated morphine from opium in 1804-1805.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Heinrich Dreser', false, 1), ('B', 'Felix Hoffmann', false, 2), ('C', 'Friedrich Serturner', true, 3), ('D', 'Charles Wright', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following method is used for evaluation of suppositories?', null, 'Suppositories are tested for melting range, breaking strength (hardness) and liquefaction/ softening time, among others.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Melting range test', false, 1), ('B', 'Liquefaction', false, 2), ('C', 'All of the above', true, 3), ('D', 'Breaking test', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dose dumping is a problem in which of the following formulation?', null, 'Damage to a controlled-release tablet (chewing, alcohol) can release the whole dose at once.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Compressed tablet', false, 1), ('B', 'Controlled release tablet', true, 2), ('C', 'Suppository', false, 3), ('D', 'Sub-lingual tablet', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following method is used for determining moisture content?', null, 'Karl Fischer titration determines water content specifically.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gas Chromatography', false, 1), ('B', 'K-F Method', true, 2), ('C', 'IR spectroscopy', false, 3), ('D', 'Cascade impactor', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following diameter of the mesh aperture is generally recommended by the pharmacopoeias for the disintegration apparatus?', null, 'Pharmacopoeial disintegration basket mesh has about 2 mm (1.8-2.2 mm) apertures.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1mm', false, 1), ('B', '0.5 mm', false, 2), ('C', '2 mm', true, 3), ('D', '3 mm', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In inventory control, which of the following best describes the purpose of ABC analysis?', null, 'ABC analysis ranks items by annual consumption value so the few high-value (A) items get tight control.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It is a categorization of items in terms of monetary value to impose high inventory control on goods with high value.', true, 1), ('B', 'It is a categorization and arrangement of goods by their alphabetical order.', false, 2), ('C', 'It is a categorization of goods in descending order of their quantities.', false, 3), ('D', 'It is a categorization of goods based on their criticality in running of the organization.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are monoclonal antibodies? Discuss their therapeutic applications. (2 + 3=5)', 'Monoclonal antibodies (mAbs) are identical antibodies produced by a single clone of B cells, originally by hybridoma technology (fusing an antibody-producing B cell with a myeloma cell) and now mostly by recombinant DNA technology. Each binds one specific epitope on its target antigen. Their names show their origin: -omab (mouse), -ximab (chimeric), -zumab (humanised), -umab (fully human); humanisation reduces immunogenicity. They act by blocking a ligand or receptor, marking cells for immune killing (complement, antibody-dependent cytotoxicity), or delivering a toxin/ drug (antibody-drug conjugates). Therapeutic applications: (1) Cancer - rituximab (CD20, lymphoma, CLL), trastuzumab (HER2, breast cancer), bevacizumab (VEGF, colorectal cancer), cetuximab (EGFR), immune checkpoint inhibitors (nivolumab, pembrolizumab). (2) Autoimmune and inflammatory diseases - infliximab, adalimumab (TNF-alpha; rheumatoid arthritis, Crohn''s disease, psoriasis), tocilizumab (IL-6 receptor), ustekinumab. (3) Transplant rejection - basiliximab (IL-2 receptor). (4) Infections - palivizumab (RSV prophylaxis in infants), monoclonals for COVID-19 and rabies. (5) Allergy and asthma - omalizumab (IgE), mepolizumab (IL-5). (6) Others - denosumab (RANKL, osteoporosis), erenumab (CGRP, migraine), evolocumab (PCSK9, cholesterol). (7) Antidotes and diagnostics - digoxin-specific Fab, idarucizumab (reverses dabigatran), pregnancy test kits and imaging. Limitations: injections only, cold storage, high cost, infusion reactions and infections.', null, '[{"point": "Definition: identical antibodies from a single B-cell clone (hybridoma/ recombinant), binding one specific epitope; types by suffix - murine -omab, chimeric -ximab, humanised -zumab, human -umab", "marks": 2}, {"point": "Applications with examples: cancer (rituximab, trastuzumab, bevacizumab, cetuximab, checkpoint inhibitors), autoimmune/ inflammatory (infliximab, adalimumab, tocilizumab), transplant (basiliximab), infections (palivizumab, RSV), asthma (omalizumab), osteoporosis (denosumab), migraine, diagnostics/ antidotes (digoxin Fab, idarucizumab)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Describe the types of insulin preparations commercially available based on the onset and duration of action. (5)', 'Insulin preparations are classified by their time-action profile. (1) Rapid-acting insulin analogues - insulin lispro, aspart and glulisine: onset 10-20 minutes, peak 1-2 hours, duration 3-5 hours; injected just before (or straight after) meals to control post-meal glucose and used in pumps. (2) Short-acting - regular (soluble, human) insulin: onset 30-60 minutes, peak 2-4 hours, duration 6-8 hours; injected about 30 minutes before meals; it is the only insulin given intravenously (e.g. diabetic ketoacidosis, hyperkalaemia). (3) Intermediate-acting - NPH (isophane, cloudy suspension with protamine): onset 1-2 hours, peak 4-10 hours, duration 12-18 hours; used once or twice daily for basal cover; must be rolled/ mixed before use. (4) Long-acting analogues - insulin glargine and detemir: onset 1-2 hours, relatively flat profile without a marked peak, duration about 20-24 hours (detemir 12-24); ultra-long-acting degludec lasts over 40 hours; given once daily as basal insulin with less nocturnal hypoglycaemia. (5) Premixed/ biphasic preparations - e.g. 30/70 (30% soluble + 70% NPH), biphasic insulin aspart 30 or lispro 25/75 - give both prandial and basal cover, usually twice daily before breakfast and dinner. Choice depends on the regimen (basal-bolus, premixed, basal only), lifestyle and cost; the National Essential Medicines List mainly includes soluble, NPH and premixed human insulin.', null, '[{"point": "Rapid-acting analogues: lispro, aspart, glulisine - onset 10-20 min, peak 1-2 h, duration 3-5 h; given just before meals", "marks": 1.5}, {"point": "Short-acting: regular/ soluble insulin - onset 30-60 min, peak 2-4 h, duration 6-8 h; 30 min before meals; only type for IV use", "marks": 1}, {"point": "Intermediate-acting: NPH/ isophane - onset 1-2 h, peak 4-10 h, duration 12-18 h", "marks": 1}, {"point": "Long-acting analogues: glargine, detemir, degludec - onset 1-2 h, no peak, 20-24 h (degludec > 40 h); basal; premixed (30/70 soluble/ NPH, biphasic aspart)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'WHO defines palliative care as “an approach that improves the quality of life of patients and their families facing the problems associated with life-threatening illness, through the prevention and relief of suffering by means of early identification and impeccable assessment and treatment of pain and other problems physical, psychosocial and spiritual” Discuss at least five categories of medicines used in palliative care setting to alleviate the problems. (5)', 'Medicines in palliative care relieve physical and psychological symptoms; WHO keeps a palliative care section in its Essential Medicines List. (1) Analgesics, following the WHO approach: non-opioids (paracetamol, ibuprofen/ diclofenac), weak opioids (codeine, tramadol) and strong opioids (oral immediate- and modified-release morphine, subcutaneous morphine, fentanyl patches) with breakthrough doses; adjuvant analgesics - amitriptyline and gabapentin/ pregabalin for neuropathic pain, dexamethasone for nerve compression and raised intracranial pressure, bisphosphonates for bone pain. (2) Antiemetics - metoclopramide (gastric stasis), haloperidol (chemical/ opioid-induced), ondansetron, cyclizine, dexamethasone; and laxatives, because opioid constipation is almost universal - senna and lactulose or bisacodyl prescribed with opioids. (3) Psychological symptoms - anxiolytics and sedatives (diazepam, lorazepam, midazolam for terminal agitation and seizures), antipsychotics for delirium (haloperidol), antidepressants (sertraline, amitriptyline). (4) Respiratory symptoms - low-dose morphine for breathlessness, oxygen when hypoxic, antimuscarinics (hyoscine butylbromide, glycopyrronium) for noisy respiratory secretions at the end of life, corticosteroids. (5) Others - loperamide for diarrhoea; antifungals (nystatin, fluconazole) and mouth care for oral thrush; dexamethasone to improve appetite and energy; anticonvulsants (phenytoin, levetiracetam, midazolam); proton pump inhibitors. When patients cannot swallow, drugs are given subcutaneously, often by a syringe driver. The pharmacist ensures availability of controlled opioids, counselling and safe disposal.', null, '[{"point": "Analgesics (WHO ladder): non-opioids (paracetamol, NSAIDs), weak and strong opioids (codeine/ tramadol, morphine oral/ SC, fentanyl); adjuvants for neuropathic/ bone pain (amitriptyline, gabapentin, dexamethasone, bisphosphonates)", "marks": 1}, {"point": "Antiemetics: metoclopramide, haloperidol, ondansetron, cyclizine; laxatives for opioid constipation (senna, lactulose, bisacodyl)", "marks": 1}, {"point": "Anxiolytics/ sedatives and antipsychotics: diazepam, midazolam (terminal agitation, seizures), lorazepam; haloperidol (delirium); antidepressants (SSRIs, amitriptyline)", "marks": 1}, {"point": "Respiratory: morphine for dyspnoea, oxygen; antimuscarinics for death rattle/ secretions (hyoscine butylbromide, glycopyrronium); corticosteroids (dexamethasone - appetite, oedema, obstruction)", "marks": 1}, {"point": "Others: antidiarrhoeals (loperamide), antifungals for oral candidiasis (nystatin, fluconazole), mouth care, anticonvulsants, appetite stimulants; subcutaneous syringe driver route; WHO EML palliative list", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What do you understand by the term “Good Manufacturing Practice”? Explain its importance in ensuring quality of pharmaceutical products. (2 + 3=5)', 'Good Manufacturing Practice (GMP) is the part of quality assurance which ensures that medicines are consistently produced and controlled to the quality standards appropriate to their intended use and as required by the marketing authorisation (WHO definition). It covers all aspects of production and control: qualified and trained personnel with hygiene rules; suitable premises and equipment designed to avoid contamination (clean rooms, HVAC, water systems); approved starting materials and suppliers; validated processes and cleaning; in-process and finished-product quality control testing; documentation (SOPs, batch manufacturing records, specifications); labelling and packaging control; storage and distribution; handling of complaints, deviations, recalls and self-inspection. Importance: (1) Quality cannot be tested into a product - end-product testing only examines a sample, so GMP builds quality into every step. (2) It prevents the main risks that testing cannot fully detect: contamination (microbial, particulate), cross-contamination between products, mix-ups of labels or materials, and human error. (3) It ensures each batch is consistent in identity, strength, purity and performance (e.g. dissolution) and therefore safe and effective. (4) Records give full traceability, allowing investigation and rapid recall of defective batches. (5) It protects patients from substandard and falsified medicines and maintains public trust. (6) It is a legal requirement: regulators (such as Bhutan''s regulator) require GMP certificates from manufacturers before registering or importing products, and inspections check compliance; it also allows export and mutual recognition between countries.', null, '[{"point": "GMP: part of quality assurance ensuring products are consistently produced and controlled to quality standards appropriate to intended use and as required by the marketing authorisation (WHO); covers premises, personnel, equipment, materials, documentation, validation, QC, complaints/ recalls", "marks": 2}, {"point": "Importance: quality is built in, not tested in; prevents contamination, cross-contamination, mix-ups and errors; ensures consistency batch to batch, traceability (records), validated processes, protects patients from substandard/ falsified medicines, regulatory requirement for registration/ import (GMP certificate), supports export and trust", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Penjor, a 57 year old man was diagnosed as a case of Rheumatoid Arthritis (RA) 3 years ago. He is also hypertensive. His current medications include the following:
a. Methotrexate 15mg PO once weekly
b. Folic acid 5mg PO once daily
c. Hydroxychloroquine 200mg PO once daily
d. Prednisolone 5mg PO once daily
e. Hydrochlorthiazide 25mg once daily
f. Omeprazole 20mg once daily
During his recent review by the rheumatologist, his symptoms were found to have flared up. Following are some of his the recent laboratory results (normal range in brackets):
Haemoglobin 13g/dL (13.0-18.0)
WBC 7.8 x 10^3/µL (4.0 – 11 x 10^3)
Platelets 219 x 10^3/L (150 – 450 x 10^3)
Plasma sodium 142mEq/L (135 -145)
Plasma potassium 4.5mEq/L (3.5 – 4.5)
Plasma urea 8mg/dL (15 – 45)
Plasma creatinine 0.9mg/dL (0.8 – 1.4)
Plasma glucose (random) 131mg/dL (110 - 160)
C-reactive protein 44mg/dL (<10)
Erythrocyte sed. rate 80mm/hr (0 – 20)
His new prescription reads as follows:
a. Prednisolone 30mg PO once daily for 1 week; 20mg PO once daily for 1 week; 10mg PO once daily for 1 week; 5mg PO once daily to be continued
b. Omeprazole 20mg PO twice daily
c. Methotrexate 15mg PO once weekly
d. Folic acid 5mg PO once daily
e. Hydroxychloroquine 200mg PO once daily
f. Sulfasalazine 500mg PO twice daily

1. What is rheumatoid arthritis? Describe the clinical features of RA? (2 + 3)
2. What investigations are performed to confirm the diagnosis of RA? (2)
3. Both rheumatoid arthritis and osteoarthritis involve inflammation of joints. Explain how RA is different from osteoarthritis. (5) (12 marks)', '1. Rheumatoid arthritis is a chronic, systemic autoimmune inflammatory disease that mainly affects the synovial lining of joints, typically in a symmetrical pattern; persistent synovitis (pannus) erodes cartilage and bone, causing pain, deformity and disability. Clinical features: symmetrical pain, swelling and tenderness of small joints of the hands and feet (MCP, PIP, wrists, MTP joints), later larger joints; morning stiffness lasting more than an hour; fatigue, low-grade fever, weight loss; deformities such as ulnar deviation, swan-neck and boutonnière fingers; rheumatoid nodules; extra-articular disease - anaemia of chronic disease, interstitial lung disease, pleural effusion, dry eyes/ scleritis, vasculitis, increased cardiovascular risk, carpal tunnel syndrome. 2. Investigations: rheumatoid factor and anti-cyclic citrullinated peptide (anti-CCP) antibodies (anti-CCP is more specific); ESR and CRP (inflammation - his CRP 44 and ESR 80 show active disease); full blood count (anaemia); X-rays of hands and feet (periarticular osteopenia, erosions), ultrasound or MRI for early synovitis; diagnosis applies the 2010 ACR/EULAR classification criteria. Baseline liver and kidney tests before DMARDs. 3. Differences: RA is an autoimmune, inflammatory systemic disease; OA is a degenerative disease of cartilage (''wear and tear'') with only mild secondary inflammation. RA often starts at 30-50 years and is more common in women; OA increases with age and obesity. RA affects small joints symmetrically (MCP, PIP, wrists) and spares the DIP joints; OA affects weight-bearing joints (knees, hips, spine) and DIP/ PIP joints (Heberden''s and Bouchard''s nodes), often asymmetrically. RA morning stiffness lasts over an hour and improves with activity; OA stiffness is short (under 30 minutes) and pain worsens with use. RA has systemic features, raised ESR/ CRP, RF/ anti-CCP; OA has normal blood tests. X-ray: RA shows erosions, periarticular osteopenia and symmetrical joint-space loss; OA shows osteophytes, subchondral sclerosis and asymmetrical joint-space narrowing. RA needs DMARDs; OA is managed with exercise, weight loss, analgesics and joint replacement.', null, '[{"point": "1. Chronic systemic autoimmune inflammatory disease - symmetrical synovitis of small joints → cartilage/ bone erosion and deformity", "marks": 2}, {"point": "1. Features: symmetrical pain/ swelling of MCP, PIP, wrist, MTP joints; morning stiffness > 1 h; fatigue, fever, weight loss; deformities (ulnar deviation, swan-neck, boutonnière); nodules; extra-articular - anaemia, lung, eye (scleritis), vasculitis, CVD", "marks": 3}, {"point": "2. RF and anti-CCP antibodies; ESR/ CRP; CBC (anaemia); X-ray/ ultrasound/ MRI of hands and feet (erosions); ACR/EULAR 2010 criteria", "marks": 2}, {"point": "3. RA vs OA: autoimmune inflammatory vs degenerative ''wear and tear''; any age (30-50, women) vs elderly; small joints symmetrical vs weight-bearing/ DIP, asymmetrical; morning stiffness > 1 h vs < 30 min, pain worse with use in OA; systemic features and raised ESR/CRP, RF/ anti-CCP in RA vs none; X-ray erosions/ periarticular osteopenia vs osteophytes/ joint space narrowing; treated with DMARDs vs analgesics/ exercise", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2018-case1', 1, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Penjor, a 57 year old man was diagnosed as a case of Rheumatoid Arthritis (RA) 3 years ago. He is also hypertensive. His current medications include the following:
a. Methotrexate 15mg PO once weekly
b. Folic acid 5mg PO once daily
c. Hydroxychloroquine 200mg PO once daily
d. Prednisolone 5mg PO once daily
e. Hydrochlorthiazide 25mg once daily
f. Omeprazole 20mg once daily
During his recent review by the rheumatologist, his symptoms were found to have flared up. Following are some of his the recent laboratory results (normal range in brackets):
Haemoglobin 13g/dL (13.0-18.0)
WBC 7.8 x 10^3/µL (4.0 – 11 x 10^3)
Platelets 219 x 10^3/L (150 – 450 x 10^3)
Plasma sodium 142mEq/L (135 -145)
Plasma potassium 4.5mEq/L (3.5 – 4.5)
Plasma urea 8mg/dL (15 – 45)
Plasma creatinine 0.9mg/dL (0.8 – 1.4)
Plasma glucose (random) 131mg/dL (110 - 160)
C-reactive protein 44mg/dL (<10)
Erythrocyte sed. rate 80mm/hr (0 – 20)
His new prescription reads as follows:
a. Prednisolone 30mg PO once daily for 1 week; 20mg PO once daily for 1 week; 10mg PO once daily for 1 week; 5mg PO once daily to be continued
b. Omeprazole 20mg PO twice daily
c. Methotrexate 15mg PO once weekly
d. Folic acid 5mg PO once daily
e. Hydroxychloroquine 200mg PO once daily
f. Sulfasalazine 500mg PO twice daily

4. Discuss the goals of treatment of RA? (3)
5. Methotrexate belongs to a category of medicines called DMARD. What does DMARD stand for? Describe in brief their mode of action. What are the 2 other medicines in the prescription which belong to the same category? (1 + 2 + 2)
6. Why is folic acid supplementation given in patients taking methrotrexate? (3) (11 marks)', '4. Goals: relieve pain, swelling and stiffness; achieve remission or at least low disease activity using a treat-to-target strategy measured by scores such as DAS28; prevent or slow joint damage and deformity; maintain physical function, work and quality of life; minimise adverse effects of drugs (steroids, DMARDs); and manage comorbidities such as cardiovascular risk and osteoporosis. 5. DMARD stands for Disease-Modifying Anti-Rheumatic Drug. Unlike NSAIDs and analgesics, which only relieve symptoms, DMARDs suppress the underlying autoimmune process - reducing lymphocyte proliferation and the production of inflammatory cytokines (TNF-alpha, IL-1, IL-6) - so they slow or halt joint erosion and change the course of the disease; their effect takes weeks to months. Methotrexate inhibits dihydrofolate reductase and increases adenosine release, which has anti-inflammatory effects. The two other DMARDs in his prescription are hydroxychloroquine and sulfasalazine (triple conventional DMARD therapy). 6. Methotrexate is a folic acid antagonist. Folic acid supplementation reduces folate-deficiency-related adverse effects - mouth ulcers, nausea and other GI effects, raised liver enzymes (hepatotoxicity) and bone-marrow suppression/ megaloblastic changes - without reducing methotrexate''s effectiveness in RA, and so improves tolerance and adherence. It is usually given as 5 mg once weekly or more (often on days other than the methotrexate day); daily 5 mg as in his prescription is also used in some centres.', null, '[{"point": "4. Relieve pain and stiffness, achieve remission or low disease activity (treat-to-target, DAS28), prevent joint damage/ deformity, maintain function and quality of life, minimise drug toxicity, manage comorbidities", "marks": 3}, {"point": "5. Disease-Modifying Anti-Rheumatic Drugs", "marks": 1}, {"point": "5. Suppress the underlying immune/ inflammatory process (cytokines, lymphocyte proliferation) to slow or stop joint destruction, unlike NSAIDs; slow onset (weeks-months); methotrexate - dihydrofolate reductase inhibition, adenosine release", "marks": 2}, {"point": "5. Hydroxychloroquine and sulfasalazine", "marks": 2}, {"point": "6. Methotrexate is a folate antagonist; folic acid reduces adverse effects - mouth ulcers, GI upset, hepatotoxicity, myelosuppression (megaloblastic changes) - without reducing efficacy; improves adherence; usually given on non-methotrexate days (5 mg weekly or more)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 11,
    1188, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2018-case1', 2, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.5, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Penjor, a 57 year old man was diagnosed as a case of Rheumatoid Arthritis (RA) 3 years ago. He is also hypertensive. His current medications include the following:
a. Methotrexate 15mg PO once weekly
b. Folic acid 5mg PO once daily
c. Hydroxychloroquine 200mg PO once daily
d. Prednisolone 5mg PO once daily
e. Hydrochlorthiazide 25mg once daily
f. Omeprazole 20mg once daily
During his recent review by the rheumatologist, his symptoms were found to have flared up. Following are some of his the recent laboratory results (normal range in brackets):
Haemoglobin 13g/dL (13.0-18.0)
WBC 7.8 x 10^3/µL (4.0 – 11 x 10^3)
Platelets 219 x 10^3/L (150 – 450 x 10^3)
Plasma sodium 142mEq/L (135 -145)
Plasma potassium 4.5mEq/L (3.5 – 4.5)
Plasma urea 8mg/dL (15 – 45)
Plasma creatinine 0.9mg/dL (0.8 – 1.4)
Plasma glucose (random) 131mg/dL (110 - 160)
C-reactive protein 44mg/dL (<10)
Erythrocyte sed. rate 80mm/hr (0 – 20)
His new prescription reads as follows:
a. Prednisolone 30mg PO once daily for 1 week; 20mg PO once daily for 1 week; 10mg PO once daily for 1 week; 5mg PO once daily to be continued
b. Omeprazole 20mg PO twice daily
c. Methotrexate 15mg PO once weekly
d. Folic acid 5mg PO once daily
e. Hydroxychloroquine 200mg PO once daily
f. Sulfasalazine 500mg PO twice daily

7. Penjor was prescribed a high dose prednisolone with the guidance to taper to maintenance dose of 5mg daily. Why does use of high dose steroid require tapering? (2)
8. Discuss the adverse effects associated with long term use of steroids and the measures to address each adverse effect. (5)
9. Why do you think sulfasalazine was added to the prescription? Discuss how its dose titration is to be carried out. (2 + 3) (12 marks)', '7. High-dose glucocorticoids suppress the hypothalamic-pituitary-adrenal (HPA) axis, reducing ACTH and causing the adrenal cortex to stop producing cortisol (atrophy with prolonged use). Stopping suddenly may cause acute adrenal insufficiency (weakness, hypotension, hypoglycaemia, collapse) and a rebound flare of RA. Tapering gradually reduces exposure while allowing the HPA axis to recover and the disease to stay controlled. 8. Long-term steroid adverse effects and measures: osteoporosis and fractures - calcium and vitamin D, a bisphosphonate (alendronate) for prolonged use, bone density scans, weight-bearing exercise; hyperglycaemia/ diabetes - monitor blood glucose and treat; hypertension and fluid retention - monitor BP, salt restriction (note thiazide use); peptic ulcer and GI bleeding - gastroprotection with a PPI (omeprazole was increased), especially with NSAIDs; infections - use the lowest dose, vaccinate (influenza, pneumococcal; avoid live vaccines), screen and watch for TB; weight gain and Cushingoid features - diet advice; cataracts and glaucoma - regular eye checks; proximal myopathy - exercise, lowest dose; mood changes, insomnia and psychosis - give the dose in the morning, counsel; skin thinning and easy bruising; adrenal suppression - lowest effective dose for the shortest time, steroid card and sick-day rules. 9. Sulfasalazine was added because Penjor''s RA has flared (raised CRP 44 and ESR 80) despite methotrexate and hydroxychloroquine, so treatment is stepped up to ''triple therapy'' (methotrexate + sulfasalazine + hydroxychloroquine), which is more effective than methotrexate alone, while the steroid controls the flare until the DMARD works. Dose titration: start with 500 mg once daily (enteric-coated) for a week, then increase by 500 mg each week - 500 mg twice daily, then 1 g in the morning and 500 mg at night, then 1 g twice daily - to a usual maintenance dose of 2 g/day (maximum 3 g/day) in divided doses with food. Slow titration reduces nausea and GI upset. Monitor full blood count and liver function every 2 weeks for 3 months, then less often; stop if rash, blood dyscrasia or hepatitis develops; warn about orange discolouration of urine and soft contact lenses.', null, '[{"point": "7. Exogenous steroid suppresses the HPA axis (adrenal atrophy); abrupt stop → adrenal insufficiency/ crisis and disease flare; tapering lets adrenal function recover", "marks": 2}, {"point": "8. Adverse effects with measures: osteoporosis (calcium + vitamin D, bisphosphonate, DEXA); hyperglycaemia (monitor glucose); hypertension/ fluid retention (BP checks); peptic ulcer (PPI, especially with NSAID); infections (vaccination, screening TB/ HBV); weight gain/ Cushingoid; cataract/ glaucoma (eye checks); myopathy; mood changes/ insomnia (morning dose); skin thinning; adrenal suppression (lowest dose, steroid card, sick-day rules)", "marks": 5}, {"point": "9. Added because of active disease flare (high CRP/ ESR) despite methotrexate + HCQ - escalate to triple DMARD therapy (methotrexate + sulfasalazine + HCQ)", "marks": 2}, {"point": "9. Titration: start 500 mg once daily for 1 week, increase by 500 mg/day weekly to 2-3 g/day in divided doses (1 g twice daily); enteric-coated, with food; monitor FBC and LFTs (every 2-4 weeks for 3 months); stop if rash/ blood disorder", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2018-case1', 3, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Penjor, a 57 year old man was diagnosed as a case of Rheumatoid Arthritis (RA) 3 years ago. He is also hypertensive. His current medications include the following:
a. Methotrexate 15mg PO once weekly
b. Folic acid 5mg PO once daily
c. Hydroxychloroquine 200mg PO once daily
d. Prednisolone 5mg PO once daily
e. Hydrochlorthiazide 25mg once daily
f. Omeprazole 20mg once daily
During his recent review by the rheumatologist, his symptoms were found to have flared up. Following are some of his the recent laboratory results (normal range in brackets):
Haemoglobin 13g/dL (13.0-18.0)
WBC 7.8 x 10^3/µL (4.0 – 11 x 10^3)
Platelets 219 x 10^3/L (150 – 450 x 10^3)
Plasma sodium 142mEq/L (135 -145)
Plasma potassium 4.5mEq/L (3.5 – 4.5)
Plasma urea 8mg/dL (15 – 45)
Plasma creatinine 0.9mg/dL (0.8 – 1.4)
Plasma glucose (random) 131mg/dL (110 - 160)
C-reactive protein 44mg/dL (<10)
Erythrocyte sed. rate 80mm/hr (0 – 20)
His new prescription reads as follows:
a. Prednisolone 30mg PO once daily for 1 week; 20mg PO once daily for 1 week; 10mg PO once daily for 1 week; 5mg PO once daily to be continued
b. Omeprazole 20mg PO twice daily
c. Methotrexate 15mg PO once weekly
d. Folic acid 5mg PO once daily
e. Hydroxychloroquine 200mg PO once daily
f. Sulfasalazine 500mg PO twice daily

10. Sulfazalazine is chemically composed of two distinct chemical entitties linked by an azo bond, one of which is sulfapyridine. What is the other component? Which of the two is responsible for the pharmacological activity? Describe how and where the cleaving of the azo bond occurs. (1 + 1 + 3)
11. Hydroxychloroquine was primarily developed as an antimalarial agent. What is the current strength of evidence for use its use in RA? What are the concerns surrounding its long term use? What is the maximum maintenance dose of hydroxychloroquine that can be considered in RA? (2 + 2 +1) (10 marks)', '10. The other component is 5-aminosalicylic acid (5-ASA, mesalazine). In rheumatoid arthritis the sulfapyridine moiety, which is absorbed systemically, is considered mainly responsible for the antirheumatic (immunomodulatory) activity, whereas in ulcerative colitis 5-ASA acts locally on the colonic mucosa. Cleavage: most of an oral dose passes through the stomach and small intestine intact (only about 10-30% is absorbed unchanged). In the colon, azoreductase enzymes produced by resident colonic bacteria reduce the azo (-N=N-) bond, releasing sulfapyridine and 5-ASA. Sulfapyridine is well absorbed, acetylated in the liver (slow acetylators have more toxicity) and excreted in urine; most 5-ASA stays in the colon and is excreted in faeces. Antibiotics that reduce gut flora can reduce this cleavage. 11. Evidence: randomised trials show that hydroxychloroquine has modest efficacy in mild or early RA; on its own it is weaker than methotrexate and does not clearly slow radiographic damage, but it is effective as part of combination therapy (e.g. methotrexate + sulfasalazine + hydroxychloroquine, which performed well in trials such as O''Dell''s) and is well tolerated and inexpensive; it also has favourable effects on lipids and glucose. Concerns with long-term use: retinal toxicity (bull''s-eye maculopathy), risk rising with dose above 5 mg/kg/day, duration over 5 years and kidney disease - baseline eye exam and annual screening (OCT, visual fields) after 5 years; rare cardiomyopathy and QT prolongation; hypoglycaemia; skin hyperpigmentation, rash; GI upset; caution in G6PD deficiency. Maximum maintenance dose: not more than 5 mg/kg of actual body weight per day, usually up to 400 mg/day (often 200-400 mg).', null, '[{"point": "10. 5-aminosalicylic acid (mesalazine)", "marks": 1}, {"point": "10. In RA, sulfapyridine (absorbed) is mainly responsible for the antirheumatic effect; in ulcerative colitis 5-ASA acts locally in the colon", "marks": 1}, {"point": "10. Azo bond is reduced by azoreductase enzymes of colonic bacteria in the colon; little intact drug absorbed in small intestine; sulfapyridine absorbed (acetylated - slow acetylators get more toxicity), 5-ASA stays mostly in colon", "marks": 3}, {"point": "11. Evidence: RCTs show modest efficacy in mild/ early RA - weaker than methotrexate when used alone, effective in combination (triple therapy, O''Dell); does not prevent radiographic progression on its own", "marks": 2}, {"point": "11. Concerns: retinal toxicity (bull''s-eye maculopathy) - baseline and annual eye screening after 5 years; cardiomyopathy/ QT prolongation; hypoglycaemia; skin pigmentation; GI upset; dose by body weight", "marks": 2}, {"point": "11. Maximum maintenance dose ≤ 5 mg/kg actual body weight/day (generally up to 400 mg/day)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2018-case1', 4, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Penjor, a 57 year old man was diagnosed as a case of Rheumatoid Arthritis (RA) 3 years ago. He is also hypertensive. His current medications include the following:
a. Methotrexate 15mg PO once weekly
b. Folic acid 5mg PO once daily
c. Hydroxychloroquine 200mg PO once daily
d. Prednisolone 5mg PO once daily
e. Hydrochlorthiazide 25mg once daily
f. Omeprazole 20mg once daily
During his recent review by the rheumatologist, his symptoms were found to have flared up. Following are some of his the recent laboratory results (normal range in brackets):
Haemoglobin 13g/dL (13.0-18.0)
WBC 7.8 x 10^3/µL (4.0 – 11 x 10^3)
Platelets 219 x 10^3/L (150 – 450 x 10^3)
Plasma sodium 142mEq/L (135 -145)
Plasma potassium 4.5mEq/L (3.5 – 4.5)
Plasma urea 8mg/dL (15 – 45)
Plasma creatinine 0.9mg/dL (0.8 – 1.4)
Plasma glucose (random) 131mg/dL (110 - 160)
C-reactive protein 44mg/dL (<10)
Erythrocyte sed. rate 80mm/hr (0 – 20)
His new prescription reads as follows:
a. Prednisolone 30mg PO once daily for 1 week; 20mg PO once daily for 1 week; 10mg PO once daily for 1 week; 5mg PO once daily to be continued
b. Omeprazole 20mg PO twice daily
c. Methotrexate 15mg PO once weekly
d. Folic acid 5mg PO once daily
e. Hydroxychloroquine 200mg PO once daily
f. Sulfasalazine 500mg PO twice daily

12. Discuss other therapeutic options available for treatment of RA. (5) (5 marks)', 'Other options: (1) Other conventional synthetic DMARDs - leflunomide (pyrimidine synthesis inhibitor, an alternative to or with methotrexate); older agents such as azathioprine, ciclosporin and injectable gold are now rarely used. (2) Symptomatic drugs - NSAIDs or COX-2 inhibitors (with gastroprotection), and intra-articular corticosteroid injections for single inflamed joints. (3) Biologic DMARDs, used when disease stays active despite conventional DMARDs: TNF-alpha inhibitors (etanercept, infliximab, adalimumab, golimumab, certolizumab pegol), the IL-6 receptor blocker tocilizumab (sarilumab), abatacept (blocks T-cell co-stimulation), rituximab (B-cell depletion via CD20) and anakinra (IL-1 antagonist); usually combined with methotrexate; screen for TB and hepatitis B before starting; biosimilars lower cost. (4) Targeted synthetic DMARDs - Janus kinase inhibitors tofacitinib, baricitinib and upadacitinib (oral; monitor for infections, herpes zoster, thrombosis and cardiovascular risk). (5) Non-drug and surgical options - physiotherapy and exercise, occupational therapy and splints, weight control, stopping smoking, patient education, and surgery (synovectomy, tendon repair, joint replacement) for damaged joints.', null, '[{"point": "Other conventional DMARDs: leflunomide, (gold, azathioprine, ciclosporin - rarely); NSAIDs/ COX-2 inhibitors for symptoms; intra-articular steroids", "marks": 1.5}, {"point": "Biologic DMARDs: TNF inhibitors (etanercept, infliximab, adalimumab, golimumab, certolizumab), IL-6 inhibitor tocilizumab, abatacept (T-cell co-stimulation), rituximab (anti-CD20), anakinra; biosimilars", "marks": 2}, {"point": "Targeted synthetic DMARDs: JAK inhibitors (tofacitinib, baricitinib, upadacitinib); non-drug - physiotherapy, occupational therapy, exercise, surgery (joint replacement, synovectomy)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2018-case1', 5, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Aum Dema, a 68 year old woman was admitted to the Emergency Department with dizziness, palpitation and shortness of breath. She had been having dizziness and palpitation for last 5 days. Her previous medical history include hypertension and heart failure (ejection fraction <40%). She is also hypertensive. Her current medication includes the following:
i. Enalapril 2.5mg PO twice daily
ii. Metoprolol 25mg PO once daily
iii. Aspirin 75mg PO once daily
iv. Furosemide 20mg PO one each in the morning
On examination, her blood pressure was found to be 130/80mmHg. Her pulse was 88 beats per minute and irregularly irregular. The diagnosis of atrial fibrillation (AF) was confirmed with ECG. Her laboratory tests including the complete blood count, live function tests, electrolytes and renal function tests were found to be normal.
She was transferred to the medical ward where her AF was confirmed as persistent AF. It was decided to continue her ventricular rate control with metoprolol. Assessment of risk of stroke was done using CHADSs score and the decision was made to put her on thromboprophylaxis.

1. What is atrial fibrillation (AF)? What are the common symptoms of AF? (2 + 3)
2. Discuss the goals of treatment for Aum Dema. (3)
3. Ventricular rate control has been opted as the treatment strategy to treat AF for the patient. What factors in this patient do you think would have influenced this choice? (2) (10 marks)', '1. Atrial fibrillation is a supraventricular arrhythmia in which disorganised, rapid electrical activity in the atria (about 350-600 impulses per minute) replaces normal sinus rhythm, so the atria quiver instead of contracting effectively and the ventricles respond irregularly. ECG: absent P waves, fibrillatory baseline and irregularly irregular RR intervals. It may be paroxysmal, persistent or permanent. Common symptoms: palpitations, dizziness or light-headedness, shortness of breath, fatigue and reduced exercise tolerance, chest discomfort, and occasionally fainting; some patients have no symptoms. It causes thrombus formation in the left atrial appendage (stroke risk) and can worsen heart failure. 2. Goals for Aum Dema: control the ventricular rate (resting heart rate below about 110 per minute, or below 80 if symptoms persist) to relieve palpitations, dizziness and breathlessness; prevent stroke and systemic embolism with appropriate anticoagulation while limiting bleeding; optimise treatment of her heart failure and hypertension; prevent tachycardia-induced cardiomyopathy and hospital admissions; and improve quality of life. 3. Factors favouring rate control: she is older (68) with persistent AF; she has structural heart disease (heart failure with EF below 40%), in which AF is likely to recur after cardioversion and most antiarrhythmics (class Ic, sotalol, dronedarone) are unsafe; she is haemodynamically stable (BP 130/80, rate 88) and already on metoprolol, which is also indicated for her heart failure; and trials such as AFFIRM and AF-CHF showed no survival advantage of rhythm control over rate control.', null, '[{"point": "1. Supraventricular arrhythmia with chaotic, uncoordinated atrial electrical activity (350-600/min), no effective atrial contraction, irregularly irregular ventricular response; ECG - no P waves, irregular RR", "marks": 2}, {"point": "1. Symptoms: palpitations, dizziness/ light-headedness, breathlessness, fatigue, chest pain, reduced exercise tolerance, syncope, may be asymptomatic; complications - stroke, worsening HF", "marks": 3}, {"point": "2. Goals: control ventricular rate (resting HR < 110, or < 80 if symptomatic), relieve symptoms, prevent stroke/ thromboembolism with anticoagulation, optimise heart failure and BP treatment, prevent tachycardia-induced cardiomyopathy and admissions, improve quality of life", "marks": 3}, {"point": "3. Older age (68), persistent AF, structural heart disease/ HF with EF < 40% (rhythm drugs limited, AF likely to recur), haemodynamically stable with HR 88 on metoprolol, already on beta-blocker; trials (AFFIRM/ AF-CHF) show rate control is as good as rhythm control", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2018-case2', 1, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Aum Dema, a 68 year old woman was admitted to the Emergency Department with dizziness, palpitation and shortness of breath. She had been having dizziness and palpitation for last 5 days. Her previous medical history include hypertension and heart failure (ejection fraction <40%). She is also hypertensive. Her current medication includes the following:
i. Enalapril 2.5mg PO twice daily
ii. Metoprolol 25mg PO once daily
iii. Aspirin 75mg PO once daily
iv. Furosemide 20mg PO one each in the morning
On examination, her blood pressure was found to be 130/80mmHg. Her pulse was 88 beats per minute and irregularly irregular. The diagnosis of atrial fibrillation (AF) was confirmed with ECG. Her laboratory tests including the complete blood count, live function tests, electrolytes and renal function tests were found to be normal.
She was transferred to the medical ward where her AF was confirmed as persistent AF. It was decided to continue her ventricular rate control with metoprolol. Assessment of risk of stroke was done using CHADSs score and the decision was made to put her on thromboprophylaxis.

4. Rhythm control is another strategy employed for treatment of AF. Discuss various strategies employed for restoration and maintenance of sinus rhythm and the scenario in which each strategy is employed. (5)
5. Give the classification of antiarrhythmics according to Vaughan-Williams classification with suitable examples. (5) (10 marks)', '4. Rhythm-control strategies: (a) Electrical (DC synchronised) cardioversion - immediate in haemodynamically unstable AF (hypotension, shock, acute heart failure, ischaemia); elective in stable persistent AF. If AF has lasted more than 48 hours (or unknown duration) the patient must be anticoagulated for at least 3 weeks before (or a transoesophageal echo must exclude thrombus) and for at least 4 weeks after. (b) Pharmacological cardioversion - flecainide or propafenone in patients without structural or ischaemic heart disease (also as ''pill-in-the-pocket'' for infrequent paroxysmal AF); intravenous amiodarone in patients with structural heart disease or heart failure; vernakalant or ibutilide where available. (c) Maintenance of sinus rhythm with antiarrhythmics - amiodarone (the choice in heart failure, but with thyroid, lung, liver and eye toxicity), dronedarone (not in severe/ recent decompensated HF), sotalol (QT monitoring), flecainide/ propafenone (only with normal hearts). (d) Catheter ablation (pulmonary vein isolation) - for symptomatic paroxysmal or persistent AF when drugs fail or are not tolerated, or as first line in selected patients; it improves outcomes in AF with HFrEF (CASTLE-AF). (e) Surgical maze procedure during other cardiac surgery. Upstream therapy (ACEI, statins, risk-factor control) also helps. 5. Vaughan-Williams classification: Class I - sodium channel blockers: Ia (moderate block, prolong action potential) - quinidine, procainamide, disopyramide; Ib (weak block, shorten AP) - lidocaine, mexiletine, phenytoin; Ic (strong block, no AP change) - flecainide, propafenone. Class II - beta-adrenoceptor blockers: propranolol, metoprolol, atenolol, esmolol, bisoprolol. Class III - potassium channel blockers that prolong repolarisation and refractory period: amiodarone, sotalol, dofetilide, ibutilide, dronedarone. Class IV - non-dihydropyridine calcium channel blockers: verapamil, diltiazem. Others not in the original scheme: digoxin, adenosine, magnesium sulphate, ivabradine.', null, '[{"point": "4. Electrical (DC) cardioversion - haemodynamically unstable AF (emergency), or elective for persistent AF; anticoagulate ≥ 3 weeks before (or TOE) and ≥ 4 weeks after if AF > 48 h", "marks": 2}, {"point": "4. Pharmacological cardioversion: flecainide/ propafenone (''pill in the pocket'') if no structural heart disease; amiodarone if structural disease/ HF; maintenance - amiodarone (HF), dronedarone, sotalol, flecainide (no structural disease)", "marks": 2}, {"point": "4. Catheter ablation (pulmonary vein isolation) - symptomatic AF despite/ intolerant of drugs, AF with HFrEF (CASTLE-AF); surgical maze during cardiac surgery", "marks": 1}, {"point": "5. Class I Na channel blockers: Ia quinidine, procainamide, disopyramide; Ib lidocaine, mexiletine, phenytoin; Ic flecainide, propafenone", "marks": 2}, {"point": "5. Class II beta-blockers (propranolol, metoprolol, esmolol); Class III K channel blockers - prolong repolarisation (amiodarone, sotalol, dofetilide, dronedarone); Class IV non-DHP CCBs (verapamil, diltiazem); others - digoxin, adenosine, magnesium", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2018-case2', 2, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Aum Dema, a 68 year old woman was admitted to the Emergency Department with dizziness, palpitation and shortness of breath. She had been having dizziness and palpitation for last 5 days. Her previous medical history include hypertension and heart failure (ejection fraction <40%). She is also hypertensive. Her current medication includes the following:
i. Enalapril 2.5mg PO twice daily
ii. Metoprolol 25mg PO once daily
iii. Aspirin 75mg PO once daily
iv. Furosemide 20mg PO one each in the morning
On examination, her blood pressure was found to be 130/80mmHg. Her pulse was 88 beats per minute and irregularly irregular. The diagnosis of atrial fibrillation (AF) was confirmed with ECG. Her laboratory tests including the complete blood count, live function tests, electrolytes and renal function tests were found to be normal.
She was transferred to the medical ward where her AF was confirmed as persistent AF. It was decided to continue her ventricular rate control with metoprolol. Assessment of risk of stroke was done using CHADSs score and the decision was made to put her on thromboprophylaxis.

6. How is atrial flutter different from atrial fibrillation? Discuss the treatment strategies involved in atrial flutter. (2 + 3)
7. Discuss the need for thromboprophylaxis in patients with AF. How is CHADS2 score useful in assessing the need for thromboprophylaxis? (3 + 2) (10 marks)', '6. Atrial flutter is an organised macro-re-entrant atrial arrhythmia, usually around the tricuspid annulus through the cavotricuspid isthmus in the right atrium, with an atrial rate of about 250-350 per minute; the ECG shows regular ''saw-tooth'' flutter waves (best in II, III, aVF) and usually a regular ventricular rate with fixed block (2:1 block gives about 150/min). AF is disorganised activity with no distinct P or flutter waves and an irregularly irregular ventricular rate. Treatment of flutter: rate control with beta-blockers, verapamil/ diltiazem or digoxin (often harder to achieve than in AF); rhythm control by DC cardioversion (very effective at low energy), overdrive atrial pacing or antiarrhythmics (amiodarone, ibutilide; class Ic only with an AV-nodal blocker because of 1:1 conduction risk); catheter ablation of the cavotricuspid isthmus is curative in over 90% and is often first-line for recurrent typical flutter; anticoagulation follows the same rules as AF. 7. Need for thromboprophylaxis: in AF the atria do not contract effectively, so blood stagnates, especially in the left atrial appendage, forming thrombi that may embolise to the brain (ischaemic stroke) or elsewhere. AF increases stroke risk about five-fold and AF strokes are larger and more disabling. Oral anticoagulation (warfarin or a DOAC) reduces stroke by about two-thirds and mortality, while aspirin gives little protection with similar bleeding risk, so it is no longer recommended for stroke prevention. The benefit must be weighed against bleeding risk (HAS-BLED). CHADS2 score: Congestive heart failure 1, Hypertension 1, Age 75 or over 1, Diabetes 1, prior Stroke/ TIA 2 (maximum 6). Score 0 = low risk (no anticoagulation), 1 = moderate (consider anticoagulation), 2 or more = high risk (oral anticoagulant recommended); annual stroke risk rises with each point. Aum Dema has heart failure and hypertension, so CHADS2 = 2 - anticoagulation indicated (the newer CHA2DS2-VASc score, now preferred, gives her 4: HF, hypertension, age 65-74, female).', null, '[{"point": "6. Flutter: organised macro-re-entrant circuit (usually right atrium, cavotricuspid isthmus), atrial rate ~250-350, regular ''saw-tooth'' F waves, often regular ventricular rate (2:1 block ~150/min); AF disorganised, no P waves, irregularly irregular", "marks": 2}, {"point": "6. Treatment: rate control (beta-blocker, CCB, digoxin - harder than AF); cardioversion (DC very effective at low energy), overdrive pacing; catheter ablation of cavotricuspid isthmus - curative first line; anticoagulation as for AF", "marks": 3}, {"point": "7. Need: stasis in fibrillating left atrial appendage → thrombus → ischaemic stroke/ systemic embolism (AF raises stroke risk ~5-fold, strokes more severe); anticoagulation reduces stroke by ~64% (warfarin), aspirin is not effective enough; balance with bleeding risk (HAS-BLED)", "marks": 3}, {"point": "7. CHADS2: CHF 1, Hypertension 1, Age ≥ 75 1, Diabetes 1, prior Stroke/TIA 2; score 0 low - none, 1 - consider, ≥ 2 - oral anticoagulant; Aum Dema: CHF + HTN = 2 → anticoagulate (CHA2DS2-VASc now preferred: = 4 with age 65-74 and female)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2018-case2', 3, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Aum Dema, a 68 year old woman was admitted to the Emergency Department with dizziness, palpitation and shortness of breath. She had been having dizziness and palpitation for last 5 days. Her previous medical history include hypertension and heart failure (ejection fraction <40%). She is also hypertensive. Her current medication includes the following:
i. Enalapril 2.5mg PO twice daily
ii. Metoprolol 25mg PO once daily
iii. Aspirin 75mg PO once daily
iv. Furosemide 20mg PO one each in the morning
On examination, her blood pressure was found to be 130/80mmHg. Her pulse was 88 beats per minute and irregularly irregular. The diagnosis of atrial fibrillation (AF) was confirmed with ECG. Her laboratory tests including the complete blood count, live function tests, electrolytes and renal function tests were found to be normal.
She was transferred to the medical ward where her AF was confirmed as persistent AF. It was decided to continue her ventricular rate control with metoprolol. Assessment of risk of stroke was done using CHADSs score and the decision was made to put her on thromboprophylaxis.

8. Describe warfarin as the drug choice for long term thromboprophylaxis in AF. Why is monitoring of INR required in patients receiving warfarin? (3+ 2)
9. Assuming that Aum Dema is being dispensed warfarin for the first time, discuss the counselling points that you would include in the counselling session. (5) (10 marks)', '8. Warfarin is an oral vitamin K antagonist: it inhibits vitamin K epoxide reductase (VKORC1), preventing regeneration of reduced vitamin K needed for gamma-carboxylation of clotting factors II, VII, IX and X (and the anticoagulant proteins C and S). In AF, adjusted-dose warfarin (target INR 2.0-3.0) reduces stroke by about 64% and mortality by about 26% compared with no treatment and is superior to aspirin. Advantages: long experience, low cost and wide availability (it is the anticoagulant on most essential medicine lists), once-daily dosing, reversible with vitamin K, prothrombin complex concentrate or fresh frozen plasma, and the only choice in AF with mechanical heart valves or moderate-severe mitral stenosis, and usable in advanced kidney disease. Disadvantages: slow onset (needs bridging when rapid anticoagulation is required), narrow therapeutic window and need for monitoring. INR monitoring is needed because warfarin has a narrow therapeutic index and its response varies greatly between and within patients due to genetic polymorphisms (CYP2C9, VKORC1), dietary vitamin K, illness, liver function, adherence and many drug interactions (e.g. antibiotics, amiodarone, fluconazole raise INR; rifampicin, carbamazepine lower it). The INR standardises the prothrombin time; below 2 the patient is unprotected against stroke, above 3-4 bleeding risk rises sharply, so the dose is adjusted according to regular INR results (frequently at the start, then every 4-12 weeks when stable). 9. Counselling points: what warfarin is for (prevent clots and stroke) and the target INR (2-3); take it once daily at the same time, usually in the evening, exactly as prescribed - note tablet strength/ colour; if a dose is missed take it the same day if remembered, otherwise skip it and never double; attend all INR tests and bring the anticoagulant record book; report bleeding - gums, nose, blood in urine, black or bloody stools, coughing or vomiting blood, unusual bruising, heavy periods, severe headache or after a fall/ head injury; keep a consistent diet - do not suddenly increase or decrease green leafy vegetables (rich in vitamin K), limit alcohol; do not start or stop any medicines, including OTC painkillers (aspirin, ibuprofen), herbal or traditional medicines and supplements, without asking the pharmacist or doctor; tell every doctor, dentist and pharmacist she takes warfarin and carry an alert card; avoid activities with high injury risk and use a soft toothbrush; it causes birth defects (relevant for women of childbearing age); store safely away from children.', null, '[{"point": "8. Warfarin: vitamin K antagonist - inhibits VKORC1, reducing synthesis of factors II, VII, IX, X (and proteins C, S); proven to reduce stroke ~64% in AF; cheap, widely available, reversible with vitamin K; preferred in mechanical valves and moderate-severe mitral stenosis; slow onset, target INR 2-3", "marks": 3}, {"point": "8. INR monitoring: narrow therapeutic index, large inter-/ intra-individual variability (genetics CYP2C9/ VKORC1, diet vitamin K, illness), many drug interactions; INR < 2 → stroke risk, > 3-4 → bleeding; adjust dose", "marks": 2}, {"point": "9. Counselling: purpose and target INR, take once daily at same time (evening), tablet strength/ colour, missed dose (do not double); regular INR tests and record book; bleeding signs to report (gum/ nose bleed, black stools, blood in urine, bruising, severe headache); consistent vitamin K diet (green leafy vegetables), limit alcohol; avoid OTC NSAIDs/ aspirin and herbal products, tell all health workers; pregnancy - teratogen; carry alert card; falls/ injury precautions", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2018-case2', 4, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Aum Dema, a 68 year old woman was admitted to the Emergency Department with dizziness, palpitation and shortness of breath. She had been having dizziness and palpitation for last 5 days. Her previous medical history include hypertension and heart failure (ejection fraction <40%). She is also hypertensive. Her current medication includes the following:
i. Enalapril 2.5mg PO twice daily
ii. Metoprolol 25mg PO once daily
iii. Aspirin 75mg PO once daily
iv. Furosemide 20mg PO one each in the morning
On examination, her blood pressure was found to be 130/80mmHg. Her pulse was 88 beats per minute and irregularly irregular. The diagnosis of atrial fibrillation (AF) was confirmed with ECG. Her laboratory tests including the complete blood count, live function tests, electrolytes and renal function tests were found to be normal.
She was transferred to the medical ward where her AF was confirmed as persistent AF. It was decided to continue her ventricular rate control with metoprolol. Assessment of risk of stroke was done using CHADSs score and the decision was made to put her on thromboprophylaxis.

10. Discuss the current evidence on use of novel oral anticoagulants for thromboprophylaxis in AF. Enlist the advantages of their use over warfarin. (3 + 2)
11. Given the new diagnosis of AF, do you think any change is required in Aum Dema’s current prescription? If yes, justify. (2 + 3) (10 marks)', '10. Evidence: four large randomised trials compared direct oral anticoagulants (DOACs) with warfarin in non-valvular AF - RE-LY (dabigatran, a direct thrombin inhibitor), ROCKET-AF (rivaroxaban), ARISTOTLE (apixaban) and ENGAGE AF-TIMI 48 (edoxaban), the last three being factor Xa inhibitors. All were at least non-inferior to warfarin for preventing stroke and systemic embolism (dabigatran 150 mg and apixaban superior), with about half the rate of intracranial haemorrhage and a modest reduction in all-cause mortality; apixaban also caused less major bleeding. Current guidelines therefore recommend DOACs in preference to warfarin for eligible patients with non-valvular AF; they are not used with mechanical valves or moderate-severe mitral stenosis, and doses are adjusted for kidney function, age and weight. Advantages over warfarin: fixed doses without routine INR monitoring; rapid onset and offset (no bridging); fewer interactions with food and drugs; lower risk of intracranial bleeding; more predictable effect; specific reversal agents (idarucizumab for dabigatran, andexanet alfa for factor Xa inhibitors). Drawbacks: higher cost, dependence on kidney function and short action if doses are missed. 11. Yes, changes are needed. (a) Add an oral anticoagulant because her stroke risk is high (CHADS2 = 2, CHA2DS2-VASc = 4): warfarin with target INR 2-3, or a DOAC such as apixaban 5 mg twice daily (renal function normal). (b) Stop aspirin once anticoagulation starts: aspirin adds bleeding risk without useful stroke protection in AF and she has no stated coronary stent or recent ACS. (c) Optimise rate control and heart failure therapy: increase metoprolol gradually (preferably metoprolol succinate, an evidence-based HF beta-blocker) to bring the resting rate below 110 (ideally about 80) while watching BP; add digoxin if rate control remains inadequate. (d) Titrate enalapril towards the HF target dose (10-20 mg twice daily) as BP and kidney function allow, and consider adding a mineralocorticoid antagonist and SGLT2 inhibitor for HFrEF; keep furosemide at the lowest dose that controls congestion. Monitor INR/ renal function, electrolytes, heart rate and BP.', null, '[{"point": "10. Evidence: RE-LY (dabigatran), ROCKET-AF (rivaroxaban), ARISTOTLE (apixaban), ENGAGE AF (edoxaban) - non-inferior or superior to warfarin for stroke/ embolism, ~50% less intracranial bleeding, lower mortality; guidelines now prefer DOACs over warfarin in non-valvular AF; not for mechanical valves/ moderate-severe mitral stenosis", "marks": 3}, {"point": "10. Advantages: fixed dose, no routine INR monitoring, rapid onset/ offset (no bridging), fewer food and drug interactions, less intracranial haemorrhage; specific reversal (idarucizumab, andexanet)", "marks": 2}, {"point": "11. Yes - change needed: add oral anticoagulant (warfarin with INR 2-3 or DOAC such as apixaban 5 mg twice daily) for stroke prevention (CHADS2 = 2)", "marks": 2}, {"point": "11. Stop aspirin when anticoagulant started (no added benefit, more bleeding) unless recent ACS/ stent; uptitrate metoprolol (to succinate/ evidence-based beta-blocker) for rate control and HF; optimise enalapril dose towards target; review furosemide; consider digoxin if rate not controlled; monitor", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Pharmacy", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2018-case2', 5, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Patients taking doxycycline capsules are told to swallow them with a full glass of water while sitting or standing upright mainly to prevent', null, 'A capsule lodged in the oesophagus causes local ulceration; stay upright for at least 30 minutes after the dose.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'kidney damage', false, 1), ('B', 'tooth discolouration', false, 2), ('C', 'photosensitivity', false, 3), ('D', 'oesophageal irritation and ulceration', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Rituximab, used in non-Hodgkin lymphoma and rheumatoid arthritis, is a monoclonal antibody against', null, 'Rituximab depletes CD20-positive B cells; TNF-alpha is targeted by infliximab/ adalimumab, IL-6 receptor by tocilizumab, CD52 by alemtuzumab.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'CD20 on B lymphocytes', true, 1), ('B', 'CD52 on lymphocytes', false, 2), ('C', 'tumour necrosis factor-alpha', false, 3), ('D', 'the interleukin-6 receptor', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the WHO-UMC causality assessment of a suspected adverse drug reaction, a reaction with a plausible time relationship that stops on withdrawal and reappears on rechallenge is classed as', null, 'WHO-UMC ''certain'' needs plausible timing, no other explanation, a positive dechallenge and (if done) a positive rechallenge.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: WHO-UMC, The use of the WHO-UMC system for standardised case causality assessment https://who-umc.org/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Unassessable', false, 1), ('B', 'Certain', true, 2), ('C', 'Unlikely', false, 3), ('D', 'Possible', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under Good Manufacturing Practice, the written step-by-step instruction for carrying out a routine operation such as cleaning a tablet press is called a', null, 'SOPs describe how routine tasks are done; batch records document what was actually done for one batch.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Certificate of analysis', false, 1), ('B', 'Site master file', false, 2), ('C', 'Standard operating procedure', true, 3), ('D', 'Batch manufacturing record', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
commit;

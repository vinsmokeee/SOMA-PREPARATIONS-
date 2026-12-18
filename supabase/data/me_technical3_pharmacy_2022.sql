-- ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'pharmacy', 'Pharmacy' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'pharmacy') is null then raise exception 'unknown specialisation pharmacy'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A genotyping of HLA-B*1502 is beneficial in preventing a severe drug allergy such as SJS (Steven Johnson Syndrome) while initiating:', null, 'HLA-B*1502 (common in Asian populations) predicts carbamazepine SJS/TEN; allopurinol is HLA-B*5801 and abacavir HLA-B*5701.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Abacavir', false, 1), ('B', 'Warfarin', false, 2), ('C', 'Allopurinol', false, 3), ('D', 'Carbamazepine', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Select the correct order of nephrotoxicity from most toxic to least toxic caused by aminoglycosides antibiotics.', null, 'Usual ranking: (neomycin >) gentamicin ≥ tobramycin ≥ amikacin ≥ streptomycin, streptomycin being least nephrotoxic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gentamycin ≥ tobramycin ≥ amikacin ≥ streptomycin', true, 1), ('B', 'Gentamycin ≥ amikacin ≥ tobramycin ≥ streptomycin', false, 2), ('C', 'Tobramycin ≥ gentamycin ≥ amikacin ≥ streptomycin', false, 3), ('D', 'Tobramycin ≥ amikacin ≥ gentamycin ≥ streptomycin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Morphine has a highest affinity towards _________________ opiate receptor.', null, 'Morphine is a mu-receptor agonist; mu mediates analgesia, euphoria and respiratory depression.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Delta', false, 1), ('B', 'Kappa', false, 2), ('C', 'Nicotinic', false, 3), ('D', 'Mu', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following drug possess the highest affinity towards serum albumin?', null, 'Warfarin is about 99% bound to albumin, more than phenytoin (~90%), valproate (~90%) or ceftriaxone (~85-95%).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Valproic acid', false, 1), ('B', 'Ceftriaxone', false, 2), ('C', 'Warfarin', true, 3), ('D', 'Phenytoin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The clinical benefit of NAT-2 (n-acetyl transferase-2) genotyping guides the dose selection of:', null, 'Slow NAT2 acetylators accumulate isoniazid (hepatotoxicity, neuropathy); genotype-guided dosing adjusts the dose.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Abacavir', false, 1), ('B', 'Codeine', false, 2), ('C', 'Efavirenz', false, 3), ('D', 'Isoniazid', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Use of cotrimoxazole 960mg poq8 hourly in people living with HIV until CD4 cell count is stable over 200 cells/mm3 is recommended as a prophylaxis against:', null, 'Cotrimoxazole prophylaxis prevents Pneumocystis jirovecii pneumonia (also toxoplasmosis); the standard prophylactic dose is 960 mg once daily.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'PJP (Pneumocystis jiroveci pneumonia)', true, 1), ('B', 'Candidiasis', false, 2), ('C', 'TB (tuberculosis)', false, 3), ('D', 'MAC (Mycobacterium avium complex)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A drug of choice for the treatment-resistant schizophrenia is', null, 'Clozapine is the only antipsychotic proven better in treatment-resistant schizophrenia (needs blood count monitoring).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Quetiapine', false, 1), ('B', 'Clozapine', true, 2), ('C', 'Aripiprazole', false, 3), ('D', 'Olanzapine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Carbapenem antibiotics has the widest spectrum of activity including Gram-negatives, Gram-positive and anaerobes EXCEPT', null, 'Carbapenems do not cover MRSA (altered PBP2a); meropenem/ imipenem cover Pseudomonas, ESBL producers and many Acinetobacter.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pseudomonas aeruginosa', false, 1), ('B', 'Acinetobacter', false, 2), ('C', 'MRSA', true, 3), ('D', 'ESBL (extended spectrum beta-lactamase)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a correct antidote for benzodiazepine toxicity?', null, 'Flumazenil is a competitive benzodiazepine receptor antagonist (use with care - may cause seizures).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Naloxone', false, 1), ('B', 'N-acetylcysteine', false, 2), ('C', 'Atropine', false, 3), ('D', 'Flumazenil', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A drug of choice for the treatment of staphylococcal endocarditis due to MRSA (Methicillin-Resistant Staphylococcus aureus) is:', null, 'Vancomycin (or daptomycin) is the drug of choice for MRSA endocarditis; beta-lactams do not cover MRSA.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Meropenem', false, 1), ('B', 'Gentamycin', false, 2), ('C', 'Vancomycin', true, 3), ('D', 'Piperacillin/tazobactam', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A second dose of antibiotics as a surgical prophylaxis may be considered in all of the following conditions EXCEPT', null, 'Redosing is for long operations (beyond two half-lives) or major blood loss; poor technique is not an indication.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Significant delay (60 minutes) in starting the operation after initial dose given', false, 1), ('B', 'Poor surgical technique', true, 2), ('C', 'Excessive blood loss (≥1500ml) during operation', false, 3), ('D', 'Operation is prolonged beyond 3 hours (for cephazolin)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A drug of choice for the treatment of bipolar disorder is:', null, 'Lithium is the classic first-line mood stabiliser for bipolar disorder (prevents mania and depression, reduces suicide).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fluoxetine', false, 1), ('B', 'Quetiapine', false, 2), ('C', 'Lithium', true, 3), ('D', 'Chlorpromazine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following antibiotic is contraindicated in neonates (<28days) for the treatment of UTI (urinary tract infection)?', null, 'Nitrofurantoin is contraindicated in infants under 1 month because immature enzyme systems risk haemolytic anaemia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ciprofloxacin', false, 1), ('B', 'Amoxicillin', false, 2), ('C', 'Nitrofurantoin', true, 3), ('D', 'Gentamicin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Therapeutic drug monitoring is recommended for all of the following drugs EXCEPT', null, 'Gabapentin has a wide therapeutic range and predictable kinetics; tacrolimus, vancomycin and phenytoin need TDM.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vancomycin', false, 1), ('B', 'Gabapentin', true, 2), ('C', 'Phenytoin', false, 3), ('D', 'Tacrolimus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following hepatic CYP450 enzymes are involved in metabolism of warfarin EXCEPT', null, 'S-warfarin is metabolised by CYP2C9, R-warfarin by CYP1A2, CYP3A4 and CYP2C19; CYP2D6 has no important role.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'CYP2C19', false, 1), ('B', 'CYP2D6', true, 2), ('C', 'CYP1A2', false, 3), ('D', 'CYP2C9', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Intravenous thrombolysis with alteplase in acute ischemic stroke (AIS) is recommended up to________________after onset.', null, 'IV alteplase is recommended within 4.5 hours of stroke onset in eligible patients.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6 hours', false, 1), ('B', '3 hours', false, 2), ('C', '2.5 hours', false, 3), ('D', '4.5 hours', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Inhibition of dihydrofolate reductase, thereby blocking the production of tetrahydro-folic acid from dihydro-folic acid is the mechanism of action of:', null, 'Trimethoprim inhibits bacterial dihydrofolate reductase; sulfamethoxazole inhibits dihydropteroate synthase.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Trimethoprim', true, 1), ('B', 'Levofloxacin', false, 2), ('C', 'Piperacillin/tazobactam', false, 3), ('D', 'Sulfamethoxazole', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An adverse drug reaction caused by ergotamine + caffeine includes:', null, 'The ergotamine-caffeine label lists localized edema and itching among allergic reactions; ergotism (vasospasm) is the serious risk.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Localized edema and itching.', true, 1), ('B', 'Thrombocytopenia.', false, 2), ('C', 'Hypoglycemia.', false, 3), ('D', 'TEN (toxic epidural necrosis).', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Among the calcium supplements listed below, which possess is the highest concentration of elemental calcium?', null, 'Calcium carbonate is about 40% elemental calcium (citrate 21%, lactate 13%, gluconate 9%).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Calcium citrate', false, 1), ('B', 'Calcium carbonate', true, 2), ('C', 'Calcium lactate', false, 3), ('D', 'Calcium gluconate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following drug is a LAMA (Long-Acting Muscarinic Agent) used in the treatment of asthma?', null, 'Tiotropium is a long-acting muscarinic antagonist; ipratropium is short-acting, salmeterol a LABA, budesonide an ICS.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tiotropium', true, 1), ('B', 'Budesonide', false, 2), ('C', 'Ipratropium', false, 3), ('D', 'Salmeterol', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A correct combination of “Triple Therapy” recommended for the treatment of H. pylori is:', null, 'Standard triple therapy: amoxicillin 1 g + clarithromycin 500 mg + PPI twice daily for 14 days.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Amoxycillin 500mg + clarithromycin 500mg + omeprazole 20mg poq12hourly for 14 days.', false, 1), ('B', 'Amoxycillin 1gram + clarithromycin 500mg + omeprazole 20mg poq12hourly for 14 days', true, 2), ('C', 'Amoxycillin 1gram + clarithromycin 250mg + omeprazole 20mg poq12hourly for 14 days.', false, 3), ('D', 'Amoxycillin 650mg + clarithromycin 500mg + omeprazole 20mg poq12hourly for 14 days.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following drug is associated with extrapyramidal symptoms (akathisia, dystonia and muscle stiffness)?', null, 'Haloperidol, a potent D2 blocker, commonly causes acute dystonia, akathisia and parkinsonism.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Haloperidol', true, 1), ('B', 'Diazepam', false, 2), ('C', 'Amitriptyline', false, 3), ('D', 'Fluoxetine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Among the following benzodiazepines, identify the one with the longest duration of action.', null, 'Diazepam and its active metabolite desmethyldiazepam give the longest action (half-life up to 100 h).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Diazepam', true, 1), ('B', 'Alprazolam', false, 2), ('C', 'Midazolam', false, 3), ('D', 'Lorazepam', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the clinical benefits of levodopa-carbidopa combination.', 'Levodopa is the precursor of dopamine and crosses the blood-brain barrier, but given alone about 95-99% is decarboxylated to dopamine in the gut wall, liver and blood, so very large doses are needed and peripheral dopamine causes nausea, vomiting, postural hypotension and cardiac arrhythmias. Carbidopa is a peripheral dopa decarboxylase inhibitor that does not enter the brain. In combination: (1) much more levodopa reaches the brain, so the daily dose can be cut by about 75%; (2) peripheral side effects, especially nausea and vomiting and cardiovascular effects, are greatly reduced; (3) the therapeutic response is quicker and smoother and the dose is easier to titrate; (4) pyridoxine (which speeds peripheral decarboxylation) no longer cancels the effect of levodopa; (5) fixed-dose tablets (e.g. 100/25 or 250/25) simplify treatment and improve adherence. Central effects such as dyskinesia and on-off fluctuations still occur.', null, '[{"point": "Carbidopa inhibits peripheral dopa decarboxylase (does not cross the BBB), so less levodopa is converted to dopamine outside the brain", "marks": 1.5}, {"point": "More levodopa reaches the brain → levodopa dose can be reduced by about 75%", "marks": 1}, {"point": "Fewer peripheral side effects (nausea, vomiting, hypotension, arrhythmias)", "marks": 1.5}, {"point": "Faster, smoother response; pyridoxine no longer reverses levodopa effect; better compliance with fixed-dose tablets", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Discuss on three pillars of evidence-based medicine (EBM).', 'Evidence-based medicine is the conscientious, explicit and judicious use of current best evidence in making decisions about the care of individual patients (Sackett). It rests on three pillars: (1) Best research evidence - valid, clinically relevant research, especially systematic reviews and meta-analyses of randomised controlled trials at the top of the evidence hierarchy, then cohort and case-control studies; the evidence must be critically appraised for validity, results and applicability. (2) Clinical expertise - the clinician''s or pharmacist''s knowledge, skills and experience used to assess the patient, judge how the evidence applies, and recognise risks and benefits for that individual. (3) Patient values and preferences - the patient''s concerns, expectations, beliefs, culture and circumstances (e.g. cost, access in rural areas), which must be respected in shared decision-making. Good decisions integrate all three, following the steps ask a focused question (PICO), acquire evidence, appraise it, apply it to the patient and assess the outcome.', null, '[{"point": "Best available research evidence (systematic reviews, RCTs, hierarchy of evidence, critical appraisal)", "marks": 1.5}, {"point": "Clinical expertise (practitioner''s skills and experience, patient assessment)", "marks": 1.5}, {"point": "Patient values, preferences and circumstances", "marks": 1.5}, {"point": "Integration of the three in decision-making (EBM steps: ask, acquire, appraise, apply, assess)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the methods involved in safe handling of cytotoxic agents in the hospital.', 'Cytotoxic drugs are mutagenic, carcinogenic and teratogenic, so exposure of staff must be minimised at every step. (1) Policies and personnel: written SOPs; only trained, designated staff handle them; pregnant or breastfeeding staff are excluded; regular health surveillance. (2) Preparation: in a centralised unit using a Class II biological safety cabinet or a pharmaceutical isolator in a negative-pressure room; aseptic technique with Luer-lock syringes, closed-system transfer devices, venting needles and absorbent plastic-backed mats; avoid crushing tablets or opening capsules. (3) Personal protective equipment: two pairs of chemotherapy-tested powder-free gloves changed regularly, long-sleeved impermeable gowns with cuffs, eye and face protection and masks/ respirators when there is a risk of aerosols. (4) Labelling and transport: clear cytotoxic warning labels; transported in sealed, leak-proof, shock-resistant containers by trained staff. (5) Administration: PPE, primed lines, check connections, dispose of sets intact. (6) Spills: spill kits available in all areas; contain, clean and document spills. (7) Waste and excreta: all contaminated items placed in labelled rigid cytotoxic waste bins (purple or yellow) and destroyed by high-temperature incineration; patients'' urine, faeces, vomit and linen are handled with gloves and gowns for at least 48 hours after a dose.', null, '[{"point": "Policies, training and staff health: trained designated staff, exclude pregnant/ breastfeeding staff, health surveillance", "marks": 1}, {"point": "Engineering controls: centralised preparation in a Class II biological safety cabinet or isolator, negative-pressure clean room, closed-system transfer devices, Luer-lock syringes", "marks": 1.5}, {"point": "PPE: double chemotherapy-tested gloves, impermeable gowns, eye/ face protection, masks/ respirators", "marks": 1}, {"point": "Labelling, transport (sealed leak-proof containers), administration precautions, spill kits and spill management", "marks": 1}, {"point": "Waste and excreta: cytotoxic waste in labelled (purple/ yellow) containers, high-temperature incineration; handle patient excreta with gloves for 48 h", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Discuss the clinical significance of half-life (t1/2), volume of distribution (vd) and protein bound of medicine.', 'Half-life (t1/2) is the time taken for the plasma concentration (or amount in the body) to fall by 50%; t1/2 = 0.693 × Vd/CL. Clinical significance: it decides the dosing interval (short t1/2 drugs need frequent dosing or modified-release forms); steady state is reached after about 4-5 half-lives, and the drug is almost eliminated 4-5 half-lives after stopping; for long half-life drugs (amiodarone, digoxin) a loading dose is needed for a quick effect; half-life lengthens in renal or hepatic impairment and the elderly, needing dose adjustment. Volume of distribution (Vd) is the apparent volume into which the drug would have to distribute to give the measured plasma concentration (Vd = amount in body/ plasma concentration). A small Vd (e.g. warfarin, aminoglycosides) means the drug stays in plasma/ extracellular fluid; a large Vd (digoxin, chloroquine) means extensive tissue binding. It is used to calculate the loading dose (LD = Vd × target concentration), predicts poor removal by haemodialysis for large-Vd drugs, and changes in obesity, oedema, ascites and dehydration. Protein binding: drugs bind mainly to albumin (acidic drugs) or alpha-1 acid glycoprotein (basic drugs); only the unbound fraction is pharmacologically active, distributed, metabolised and excreted. Highly bound drugs (warfarin, phenytoin, sulfonylureas) can be displaced by other drugs, raising the free fraction transiently; hypoalbuminaemia (malnutrition, liver or kidney disease) increases free drug, so total phenytoin levels must be corrected; bound drugs act as a reservoir prolonging action and are poorly removed by dialysis.', null, '[{"point": "Half-life: time for plasma concentration to fall by half (t1/2 = 0.693 Vd/CL); decides dosing interval, time to steady state (4-5 t1/2) and time to elimination; prolonged in renal/ hepatic impairment; need for loading dose with long t1/2", "marks": 2}, {"point": "Vd: apparent volume relating amount in body to plasma concentration (Vd = dose/ C0); determines loading dose (LD = Vd × Cp), large Vd = tissue distribution and poor removal by dialysis; changes in obesity, oedema, elderly", "marks": 1.5}, {"point": "Protein binding: only free drug is active, distributed and eliminated; displacement interactions (warfarin), hypoalbuminaemia raises free fraction (phenytoin correction), highly bound drugs poorly dialysed", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Mrs. Tshomo, a 60-year-old Bhutanese woman visited a tertiary clinic with a chief complaint of wheezing and dyspnea. She was diagnosed with asthma one year ago and was well controlled with salbutamol MDI 200mcg as required and Beclomethasone dipropionate - hydrofluoroalkane (BDP-HFA) MDI 80mcg twice daily (160mcg/day). She had a severe asthma attack 7 days before her visit to the hospital and persisted for several days. She was previously diagnosed with hypertension and hyperlipidemia. She smokes about 4-5 sticks per day and is an occasional drinker.
Her vitals were; SpO2, 94%; heart rate, 74bpm; body temperature, 36.6°C; blood pressure, 138/88 mmHg; respiration rate, 25/min. She is currently on following medications;
• Salbutamol 100mcg MDI (2 puffs when required)
• Beclomethasone 80mcg MDI (2 puffs twice daily)
• Hydrochlorothiazide 25mg poq24 hourly
• Losartan 25mg poq12 hourly
• Atorvastatin 20mg poq24 (HS)
• Aspirin 75mg poq24 hourly
• Omeprazole 20mg poq12 hourly

1. What are the risk factors of asthma? (2 Marks)
2. Explain the mechanism of action of salbutamol and why it is recommended to be used as and when required in asthma attack? (2+2 Marks)
3. What are the differences between BDP-HFA and BDP-CFC? (3 Marks) (9 marks)', '1. Risk factors: atopy and a family history of asthma or allergy; exposure to allergens (house dust mite, pollen, mould, animal dander, cockroach); tobacco smoke - active smoking as in Mrs Tshomo, or passive; indoor smoke from wood fires and outdoor air pollution; occupational dusts and chemicals; respiratory viral infections; obesity; drugs such as beta-blockers and NSAIDs/ aspirin in sensitive patients. 2. Salbutamol is a short-acting beta2 agonist: it stimulates beta2 receptors on bronchial smooth muscle, activating Gs protein and adenylyl cyclase; the rise in cAMP activates protein kinase A, which lowers intracellular calcium and relaxes airway smooth muscle (bronchodilation); it also inhibits mediator release from mast cells. It is used ''as and when required'' because its onset is within about 5 minutes and its action lasts only 4-6 hours, ideal for relieving acute symptoms; it does not treat the underlying inflammation, regular use can cause tolerance (receptor down-regulation), and the number of reliever doses used is a marker of control - needing it more than twice a week means asthma is not controlled. 3. BDP-CFC used chlorofluorocarbon propellant, which damages the ozone layer and was phased out under the Montreal Protocol; BDP-HFA uses hydrofluoroalkane. The HFA product (e.g. Qvar) is a solution aerosol with extra-fine particles (about 1.1 µm vs 3.5-4 µm), giving much greater lung deposition (about 50% vs under 10%), so roughly half the microgram dose of CFC-BDP gives the same effect (2:1 dose conversion); the spray is warmer and softer (less ''cold-Freon'' effect) and has more consistent dosing.', null, '[{"point": "1. Atopy/ family history, allergens (house dust mite, pollen, animals), tobacco smoke (she smokes), air pollution/ occupational exposure, viral infections, obesity", "marks": 2}, {"point": "2. Short-acting beta2 agonist: stimulates beta2 receptors → Gs → adenylyl cyclase → ↑cAMP → PKA → bronchial smooth muscle relaxation; also stabilises mast cells", "marks": 2}, {"point": "Rapid onset (within 5 min) and short action (4-6 h) make it a reliever; regular use gives no anti-inflammatory control, tolerance, and increasing use signals poor control", "marks": 2}, {"point": "3. HFA: ozone-friendly propellant (CFC phased out under Montreal Protocol), solution aerosol with extra-fine particles (~1 µm) → greater lung deposition (about 50% vs 5-10%), so about half the dose (2:1 equivalence) gives the same effect; softer, warmer spray", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2022-case1', 1, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Mrs. Tshomo, a 60-year-old Bhutanese woman visited a tertiary clinic with a chief complaint of wheezing and dyspnea. She was diagnosed with asthma one year ago and was well controlled with salbutamol MDI 200mcg as required and Beclomethasone dipropionate - hydrofluoroalkane (BDP-HFA) MDI 80mcg twice daily (160mcg/day). She had a severe asthma attack 7 days before her visit to the hospital and persisted for several days. She was previously diagnosed with hypertension and hyperlipidemia. She smokes about 4-5 sticks per day and is an occasional drinker.
Her vitals were; SpO2, 94%; heart rate, 74bpm; body temperature, 36.6°C; blood pressure, 138/88 mmHg; respiration rate, 25/min. She is currently on following medications;
• Salbutamol 100mcg MDI (2 puffs when required)
• Beclomethasone 80mcg MDI (2 puffs twice daily)
• Hydrochlorothiazide 25mg poq24 hourly
• Losartan 25mg poq12 hourly
• Atorvastatin 20mg poq24 (HS)
• Aspirin 75mg poq24 hourly
• Omeprazole 20mg poq12 hourly

4. In a pharmacological management goal of asthma, what are seven treatment outcomes of “Complete Control” of asthma? (7 Marks)
5. Since Mrs. Tshomo’s symptoms were not well controlled by salbutamol MDI and beclomethasone MDI, mention the name of the drug, category and recommended daily dose of metered-dose inhaler as an initial add-on therapy. (4 Marks) (11 marks)', '4. ''Complete control'' (GINA/ GOAL study definition) means, over the assessment period: (1) no daytime asthma symptoms; (2) no night-time awakenings due to asthma; (3) no need for rescue/ reliever medication; (4) no asthma exacerbations; (5) no emergency visits or hospital admissions; (6) no treatment-related adverse events (and no limitation of daily activities including exercise); (7) normal lung function - morning peak expiratory flow (or FEV1) of 80% or more of predicted or personal best every day. 5. Initial add-on: a long-acting beta2 agonist (LABA), e.g. salmeterol MDI 25 mcg per puff, 2 puffs twice daily (50 mcg twice daily = 100 mcg/day), or formoterol 12 mcg twice daily (24 mcg/day). It must always be given together with the inhaled corticosteroid - ideally as a single combination inhaler (e.g. fluticasone/ salmeterol or budesonide/ formoterol) - and never as monotherapy, because LABA alone increases the risk of severe attacks and death. Current GINA also allows budesonide-formoterol as both maintenance and reliever therapy.', null, '[{"point": "4. No daytime symptoms; no night-time awakenings; no need for rescue (reliever) medication; no exacerbations; no emergency visits/ hospital admissions; no treatment-related adverse effects (and no activity limitation); normal lung function (PEF/ FEV1 ≥80% predicted) - 1 mark each", "marks": 7}, {"point": "5. Salmeterol (or formoterol) (1), long-acting beta2 agonist (LABA) (1), salmeterol 50 mcg twice daily = 100 mcg/day (formoterol 12 mcg twice daily) (1), given with the ICS, preferably as one combination inhaler, never alone (1)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 11,
    1188, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2022-case1', 2, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.5, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Mrs. Tshomo, a 60-year-old Bhutanese woman visited a tertiary clinic with a chief complaint of wheezing and dyspnea. She was diagnosed with asthma one year ago and was well controlled with salbutamol MDI 200mcg as required and Beclomethasone dipropionate - hydrofluoroalkane (BDP-HFA) MDI 80mcg twice daily (160mcg/day). She had a severe asthma attack 7 days before her visit to the hospital and persisted for several days. She was previously diagnosed with hypertension and hyperlipidemia. She smokes about 4-5 sticks per day and is an occasional drinker.
Her vitals were; SpO2, 94%; heart rate, 74bpm; body temperature, 36.6°C; blood pressure, 138/88 mmHg; respiration rate, 25/min. She is currently on following medications;
• Salbutamol 100mcg MDI (2 puffs when required)
• Beclomethasone 80mcg MDI (2 puffs twice daily)
• Hydrochlorothiazide 25mg poq24 hourly
• Losartan 25mg poq12 hourly
• Atorvastatin 20mg poq24 (HS)
• Aspirin 75mg poq24 hourly
• Omeprazole 20mg poq12 hourly

6. Discuss the pharmacotherapy of inadequate (poor control after increasing the dose of inhaled steroids to the maximum daily dose) control of asthma? (4 Marks)
7. Provide clinical justification on combination of inhaled corticosteroids with long-acting beta agonist? (3 Marks)
8. Provide detailed patient education on use of MDI and specify the adverse effect of steroid inhalers? (3+2 Marks) (12 marks)', '6. Before adding drugs, check adherence, inhaler technique, ongoing exposure (her smoking), and comorbidities. Add-on options when control is poor on high-dose ICS: add a LABA (if not already), or switch to ICS-formoterol maintenance and reliever; add a leukotriene receptor antagonist (montelukast 10 mg at night); add a long-acting muscarinic antagonist (tiotropium 2.5 mcg x 2 puffs once daily via soft-mist inhaler); sustained-release theophylline with level monitoring; refer to a specialist for phenotyping; low-dose oral prednisolone as a last resort (side effects); biologic therapy (anti-IgE omalizumab, anti-IL-5 mepolizumab) for severe eosinophilic/ allergic asthma. 7. ICS and LABA act on different aspects of asthma: the ICS suppresses airway inflammation and hyper-responsiveness while the LABA keeps the airways open for 12 hours. They act synergistically - corticosteroids increase beta2-receptor numbers and prevent their down-regulation, and LABAs help activate glucocorticoid receptors. Adding a LABA gives better symptom control, lung function and fewer exacerbations than doubling the ICS dose, so it is steroid-sparing; giving both in one inhaler ensures the LABA is never used alone (safety) and improves adherence. 8. MDI technique: remove the cap and check the mouthpiece; shake the inhaler well; breathe out fully away from the inhaler; put the mouthpiece between the lips (or use a spacer); start breathing in slowly and deeply and press the canister once at the same time; continue to breathe in, then hold the breath for about 10 seconds; wait 30-60 seconds before a second puff; replace the cap; rinse the mouth and spit after a steroid inhaler; clean the actuator weekly and check the dose counter and expiry; take the preventer daily even when well; carry the reliever. Adverse effects of steroid inhalers: oral thrush (candidiasis), hoarse voice (dysphonia), sore throat and cough; at high doses for long periods - adrenal suppression, reduced bone density, cataract and glaucoma, easy bruising, and growth slowing in children.', null, '[{"point": "6. First check adherence, inhaler technique, triggers and comorbidities; then add-on options: LABA (if not used), leukotriene receptor antagonist (montelukast 10 mg at night), LAMA (tiotropium), sustained-release theophylline; refer to specialist; lowest-dose oral corticosteroid; biologics (omalizumab, mepolizumab) for severe asthma", "marks": 4}, {"point": "7. Complementary actions (ICS treats inflammation, LABA gives prolonged bronchodilation); synergy (steroids increase beta2-receptor expression, LABA enhances steroid receptor action); better control and fewer exacerbations than doubling ICS; steroid-sparing; LABA never alone - combination inhaler improves safety and adherence", "marks": 3}, {"point": "8. MDI technique: remove cap, shake, breathe out fully, seal lips, press once while starting a slow deep breath, hold breath 10 s, wait 30-60 s before next puff, use spacer; rinse mouth after steroid; clean and check counter/ expiry", "marks": 3}, {"point": "Steroid inhaler ADRs: oral candidiasis, hoarseness/ dysphonia, throat irritation/ cough; at high doses adrenal suppression, osteoporosis, cataract/ glaucoma, skin bruising", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2022-case1', 3, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Mrs. Tshomo, a 60-year-old Bhutanese woman visited a tertiary clinic with a chief complaint of wheezing and dyspnea. She was diagnosed with asthma one year ago and was well controlled with salbutamol MDI 200mcg as required and Beclomethasone dipropionate - hydrofluoroalkane (BDP-HFA) MDI 80mcg twice daily (160mcg/day). She had a severe asthma attack 7 days before her visit to the hospital and persisted for several days. She was previously diagnosed with hypertension and hyperlipidemia. She smokes about 4-5 sticks per day and is an occasional drinker.
Her vitals were; SpO2, 94%; heart rate, 74bpm; body temperature, 36.6°C; blood pressure, 138/88 mmHg; respiration rate, 25/min. She is currently on following medications;
• Salbutamol 100mcg MDI (2 puffs when required)
• Beclomethasone 80mcg MDI (2 puffs twice daily)
• Hydrochlorothiazide 25mg poq24 hourly
• Losartan 25mg poq12 hourly
• Atorvastatin 20mg poq24 (HS)
• Aspirin 75mg poq24 hourly
• Omeprazole 20mg poq12 hourly

9. What is an exercise induced asthma and mention its preventative treatment? (2+2 Marks)
10. What are the specific indications of aspirin and omeprazole for this patient and enlist the CYP450 enzyme involved in metabolism omeprazole? (2+1 Marks)
11. Explain why atorvastatin is advised to be taken as HS (at night)? (2 Marks) (9 marks)', '9. Exercise-induced asthma (exercise-induced bronchoconstriction) is a temporary narrowing of the airways that starts during or 5-15 minutes after vigorous exercise and resolves within 30-60 minutes; breathing large volumes of cold, dry air cools and dries the airway lining, causing mast cell mediator release and smooth-muscle contraction. Prevention: inhale a short-acting beta2 agonist (salbutamol 2 puffs) 10-15 minutes before exercise, or low-dose ICS-formoterol; if it happens often, improve overall control with a regular ICS; montelukast or a cromone are alternatives; warm up gradually and cover the nose and mouth in cold weather. 10. Aspirin 75 mg: low-dose antiplatelet therapy to reduce cardiovascular risk in a smoker with hypertension and hyperlipidaemia (primary prevention, which should be reviewed; note that aspirin can provoke bronchospasm in aspirin-exacerbated respiratory disease, so it must be used with caution in asthma). Omeprazole: gastroprotection against aspirin-induced peptic ulcer and bleeding (20 mg once daily is usually enough; twice daily is a treatment dose). Omeprazole is metabolised mainly by CYP2C19, with CYP3A4 as a minor pathway. 11. HMG-CoA reductase activity and hepatic cholesterol synthesis peak during the night (when dietary cholesterol intake is low), so statins with short half-lives (simvastatin, lovastatin, pravastatin) work best taken in the evening or at bedtime. Atorvastatin has a long half-life (about 14 hours, active metabolites up to 30 hours), so it is effective whenever taken; bedtime dosing is a habit, not a necessity.', null, '[{"point": "9. Transient bronchoconstriction during or after (5-15 min) exercise caused by cooling/ drying of the airways and mediator release (2); prevention: SABA 10-15 min before exercise (or ICS-formoterol), regular ICS if frequent, LTRA/ cromones, warm-up, cover mouth in cold air (2)", "marks": 4}, {"point": "10. Aspirin: low-dose antiplatelet for cardiovascular prevention (hypertension, hyperlipidaemia, smoker) - caution, may trigger aspirin-sensitive asthma; omeprazole: gastroprotection against aspirin-induced ulcer/ bleeding (2); CYP2C19 (major) and CYP3A4 (1)", "marks": 3}, {"point": "11. Cholesterol synthesis (HMG-CoA reductase activity) is highest at night, so evening dosing of short-acting statins is most effective; atorvastatin''s long half-life means it can actually be taken at any time of day", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2022-case1', 4, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Mrs. Tshomo, a 60-year-old Bhutanese woman visited a tertiary clinic with a chief complaint of wheezing and dyspnea. She was diagnosed with asthma one year ago and was well controlled with salbutamol MDI 200mcg as required and Beclomethasone dipropionate - hydrofluoroalkane (BDP-HFA) MDI 80mcg twice daily (160mcg/day). She had a severe asthma attack 7 days before her visit to the hospital and persisted for several days. She was previously diagnosed with hypertension and hyperlipidemia. She smokes about 4-5 sticks per day and is an occasional drinker.
Her vitals were; SpO2, 94%; heart rate, 74bpm; body temperature, 36.6°C; blood pressure, 138/88 mmHg; respiration rate, 25/min. She is currently on following medications;
• Salbutamol 100mcg MDI (2 puffs when required)
• Beclomethasone 80mcg MDI (2 puffs twice daily)
• Hydrochlorothiazide 25mg poq24 hourly
• Losartan 25mg poq12 hourly
• Atorvastatin 20mg poq24 (HS)
• Aspirin 75mg poq24 hourly
• Omeprazole 20mg poq12 hourly

12. Explain the mechanism of action of losartan and hydrochlorothiazide? (2+2 Marks)
13. Discuss the non-pharmacologic management of asthma? (5 Marks) (9 marks)', '12. Losartan is an angiotensin II receptor blocker: it selectively blocks AT1 receptors, preventing angiotensin II from constricting arterioles, releasing aldosterone, stimulating sympathetic activity and promoting sodium retention; blood pressure falls by vasodilation and reduced volume, without the bradykinin-mediated cough of ACE inhibitors. Hydrochlorothiazide is a thiazide diuretic: it inhibits the Na+/Cl- co-transporter in the early distal convoluted tubule, increasing sodium and water excretion; plasma volume falls initially, and with long-term use peripheral vascular resistance falls. (It also causes potassium loss, which adds to salbutamol-induced hypokalaemia - monitor potassium.) 13. Non-pharmacological management: stop smoking (counselling, nicotine replacement) - the most important step for Mrs Tshomo; avoid triggers - dust mites (wash bedding in hot water, reduce carpets), smoke from wood stoves and incense, cold air, pollen, pets, strong odours and pollution; follow a written asthma action plan and monitor peak flow; learn correct inhaler technique and take preventer medicine regularly; get annual influenza and pneumococcal vaccination; maintain a healthy weight and regular physical activity, with breathing exercises; limit alcohol; avoid drugs that worsen asthma (non-selective beta-blockers, NSAIDs/ aspirin if sensitive); attend regular follow-up.', null, '[{"point": "12. Losartan: selective AT1 receptor blocker → blocks angiotensin II vasoconstriction and aldosterone release → vasodilation, less Na/ water retention (2); HCTZ: inhibits Na+/Cl- cotransporter in the distal convoluted tubule → natriuresis, lower plasma volume, later reduced peripheral resistance (2)", "marks": 4}, {"point": "13. Smoking cessation (key for her); avoid triggers/ allergens (dust mite, smoke, cold air, pollution); written asthma action plan and self-monitoring (PEF); inhaler technique and adherence education; vaccination (influenza, pneumococcal); weight control, physical activity, breathing exercises; avoid aggravating drugs (NSAIDs, beta-blockers); regular review", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2022-case1', 5, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 75-year-old woman admitted at medical ward suddenly develops shortness of breath and hemoptysis. She has a past medical history of type-2 diabetes mellitus (T2DM), for which she takes metformin 500 mg poq8 hourly and glipizide 5mg poq12 hourly. She is also a smoker of 10 cigarettes per day and she had been treated recently for lower limb cellulitis with cloxacillin 500mg poq6 hourly for 5 days. From initial assessment, she is in respiratory distress with SpO2 of 84%, arterial blood gas shows a PaO2 of 6.5kPa and a PaCO of 3.8KPa. Her chest X-ray shows cardiomegaly and there was a tachycardia of 120bpm with poor R wave progression on her ECG. Respiratory distress and hypoxemia necessitate emergent intubation and ventilatory support. She became severely hypotensive post-induction requiring fluid boluses and commencement of peripheral adrenaline infusion. She was thrombolyzed for suspected pulmonary embolus, started on a heparin infusion and transferred to ICU. During her stay at ICU, she received following medications;
• Metformin 500mg po q8 hourly
• Glipizide 5mg po q12 hourly
• Omeprazole 20mg po q12 hourly
• Meropenem 500mg IV q8 hourly
• Adrenaline 0.05mcg/kg/minute IV infusion
• Heparin 12units/kg/hr IV infusion
Her current vitals, laboratory investigation and physical examination reports are as follows;
SpO2, 83%; BP, 75/55; RR, 27/minute; HR, 55bpm; temperature, 38.3°C; BW, 80kg; height, 155cm.
Test - Result - Reference range
Total cholesterol - 320 - <200 mg/dL
Triglycerides - 189 - <200 mg/dL
HDL - 44 - >35 mg/dL
LDL - 156 - <130 mg/dL
AST - 18 - 5 – 40 IU/L
Alkaline phosphatase - 10 - 5 – 40 IU/L
Urea - 16 - 15 – 45 mg/dL
Creatinine - 1.4 - 0.6 – 1.2 mg/dL
Sodium - 141 - 133 – 146 mEq/L
Potassium - 4.0 - 3.8 – 5.4 mEq/L
RBC - 3.84 - 3.76 – 4.84 10^6/ul
Hemoglobin - 8.5 - 11.3 – 14.9 g/dL
FBS - 148 - 70 – 110 mg/dL
PPBS - 280 - 120 – 130 mg/dL
HbA1C - 8.5 - 4 – 5.6 %
WBC - 11,000 - 5,000 – 10,000/mm3
Neut/Gran% - 6.5 - 40 – 60 %

1. Define septic shock? (2 Marks)
2. Enlist the types of HAI (healthcare associated infections) and explain the risk factor and type of HAI in the above case? (3+2 Marks)
3. Discuss the spectrum of activity of cloxacillin and meropenem? (2+3 Marks) (12 marks)', '1. Septic shock (Sepsis-3, 2016) is a subset of sepsis - life-threatening organ dysfunction caused by a dysregulated host response to infection - in which there is persistent hypotension needing vasopressors to maintain a mean arterial pressure of 65 mmHg or more, and a serum lactate above 2 mmol/L, despite adequate fluid resuscitation; mortality exceeds 40%. 2. Types of healthcare-associated infections: hospital-acquired and ventilator-associated pneumonia (HAP/ VAP), central line-associated bloodstream infection (CLABSI), catheter-associated urinary tract infection (CAUTI), surgical site infection (SSI), and Clostridioides difficile infection (also infections spread in health facilities such as MRSA). In this case the patient was intubated and ventilated in ICU and now has fever (38.3 °C), raised WBC, worsening hypoxaemia and shock, so ventilator-associated pneumonia is the most likely HAI, with a possible line-related bloodstream infection from peripheral/ central lines. Risk factors: age 75, poorly controlled diabetes (HbA1c 8.5%), smoking, intubation and mechanical ventilation, intravascular lines, recent antibiotic exposure (cloxacillin) selecting resistant organisms, acid suppression (omeprazole), critical illness and ICU stay. 3. Cloxacillin is a narrow-spectrum, penicillinase-resistant (anti-staphylococcal) penicillin: active against methicillin-sensitive Staphylococcus aureus and streptococci (used for cellulitis), but not against MRSA, enterococci or Gram-negative bacteria. Meropenem is a carbapenem with one of the broadest spectra: Gram-positive cocci (streptococci, MSSA - but not MRSA or Enterococcus faecium), Gram-negative bacilli including Pseudomonas aeruginosa, ESBL- and AmpC-producing Enterobacterales and many Acinetobacter, and anaerobes such as Bacteroides; it does not cover atypical organisms, Stenotrophomonas maltophilia or carbapenemase-producing bacteria.', null, '[{"point": "1. Sepsis (life-threatening organ dysfunction from dysregulated response to infection) with persistent hypotension needing vasopressors to keep MAP ≥65 mmHg and serum lactate >2 mmol/L despite adequate fluids (Sepsis-3)", "marks": 2}, {"point": "2. Types: ventilator-associated pneumonia (VAP)/ hospital-acquired pneumonia, central line-associated bloodstream infection (CLABSI), catheter-associated UTI (CAUTI), surgical site infection, C. difficile infection", "marks": 3}, {"point": "In this case: likely VAP/ HAP (intubation and ventilation, ICU stay) ± line-related bloodstream infection; risk factors - age 75, diabetes (HbA1c 8.5), smoking, invasive devices, recent antibiotics, prolonged hospital stay", "marks": 2}, {"point": "3. Cloxacillin: narrow-spectrum penicillinase-resistant penicillin - MSSA and streptococci; no MRSA, enterococci or Gram-negatives", "marks": 2}, {"point": "Meropenem: very broad - most Gram-positives (not MRSA, E. faecium), Gram-negatives including Pseudomonas, ESBL/ AmpC producers, many Acinetobacter, and anaerobes; not atypicals, Stenotrophomonas or carbapenemase producers", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2022-case2', 1, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 75-year-old woman admitted at medical ward suddenly develops shortness of breath and hemoptysis. She has a past medical history of type-2 diabetes mellitus (T2DM), for which she takes metformin 500 mg poq8 hourly and glipizide 5mg poq12 hourly. She is also a smoker of 10 cigarettes per day and she had been treated recently for lower limb cellulitis with cloxacillin 500mg poq6 hourly for 5 days. From initial assessment, she is in respiratory distress with SpO2 of 84%, arterial blood gas shows a PaO2 of 6.5kPa and a PaCO of 3.8KPa. Her chest X-ray shows cardiomegaly and there was a tachycardia of 120bpm with poor R wave progression on her ECG. Respiratory distress and hypoxemia necessitate emergent intubation and ventilatory support. She became severely hypotensive post-induction requiring fluid boluses and commencement of peripheral adrenaline infusion. She was thrombolyzed for suspected pulmonary embolus, started on a heparin infusion and transferred to ICU. During her stay at ICU, she received following medications;
• Metformin 500mg po q8 hourly
• Glipizide 5mg po q12 hourly
• Omeprazole 20mg po q12 hourly
• Meropenem 500mg IV q8 hourly
• Adrenaline 0.05mcg/kg/minute IV infusion
• Heparin 12units/kg/hr IV infusion
Her current vitals, laboratory investigation and physical examination reports are as follows;
SpO2, 83%; BP, 75/55; RR, 27/minute; HR, 55bpm; temperature, 38.3°C; BW, 80kg; height, 155cm.
Test - Result - Reference range
Total cholesterol - 320 - <200 mg/dL
Triglycerides - 189 - <200 mg/dL
HDL - 44 - >35 mg/dL
LDL - 156 - <130 mg/dL
AST - 18 - 5 – 40 IU/L
Alkaline phosphatase - 10 - 5 – 40 IU/L
Urea - 16 - 15 – 45 mg/dL
Creatinine - 1.4 - 0.6 – 1.2 mg/dL
Sodium - 141 - 133 – 146 mEq/L
Potassium - 4.0 - 3.8 – 5.4 mEq/L
RBC - 3.84 - 3.76 – 4.84 10^6/ul
Hemoglobin - 8.5 - 11.3 – 14.9 g/dL
FBS - 148 - 70 – 110 mg/dL
PPBS - 280 - 120 – 130 mg/dL
HbA1C - 8.5 - 4 – 5.6 %
WBC - 11,000 - 5,000 – 10,000/mm3
Neut/Gran% - 6.5 - 40 – 60 %

4. Discuss on empiric and targeted therapy in the above case? (2+3 Marks)
5. What is the indication of adrenaline and calculate the MAP (mean arterial pressure)? (1+2 Marks)
6. Calculate the creatinine clearance of the patient using Cockcroft-Gault equation? (3 Marks) (11 marks)', '4. Empiric therapy is the treatment started before the organism is known, aimed at the most likely pathogens. In this ventilated, septic patient: take blood cultures and an endotracheal aspirate first, then start broad-spectrum IV antibiotics within one hour, guided by the local ICU antibiogram - an anti-pseudomonal beta-lactam such as meropenem (or piperacillin-tazobactam), with vancomycin added if MRSA is likely - at full, renally adjusted doses. Targeted (definitive) therapy follows the culture and sensitivity results at 48-72 hours: de-escalate to the narrowest effective antibiotic (e.g. cloxacillin for MSSA, ceftriaxone or ciprofloxacin for a sensitive Gram-negative), stop agents that are not needed, switch IV to oral when she is stable, control the source, and limit the duration (about 7 days for VAP) - this reduces toxicity, cost and resistance. 5. Adrenaline is given as a vasopressor and inotrope to raise blood pressure and cardiac output in shock after fluid resuscitation (in septic shock noradrenaline is first-line and adrenaline an alternative or add-on). MAP = (systolic + 2 × diastolic)/3 = (75 + 2 × 55)/3 = 185/3 ≈ 61.7 mmHg, below the target of 65 mmHg, so vasopressor support must be increased. 6. Cockcroft-Gault for a woman: CrCl = [(140 - age) × weight (kg)] / (72 × serum creatinine mg/dL) × 0.85 = (65 × 80)/(72 × 1.4) × 0.85 = 5200/100.8 × 0.85 = 51.6 × 0.85 ≈ 43.9 mL/min using actual weight. Because she is obese (BMI about 33; ideal body weight about 47.9 kg), many references use adjusted body weight (IBW + 0.4 × (actual - IBW) ≈ 60.7 kg), giving about 33 mL/min. Either way she has moderate renal impairment.', null, '[{"point": "4. Empiric: start broad-spectrum IV antibiotics within 1 hour after taking blood and tracheal cultures, based on likely VAP pathogens and local antibiogram - e.g. meropenem (or piperacillin-tazobactam) ± vancomycin if MRSA risk, adequate (renally adjusted) dose", "marks": 2}, {"point": "Targeted: review at 48-72 h with culture and sensitivity → de-escalate to the narrowest effective agent (e.g. MSSA → cloxacillin; sensitive Gram-negative → ceftriaxone/ ciprofloxacin), stop unnecessary drugs, set duration (about 7 days for VAP), IV to oral when stable, source control", "marks": 3}, {"point": "5. Adrenaline: vasopressor/ inotrope for hypotension in shock (noradrenaline is first-line) (1); MAP = (SBP + 2 DBP)/3 = (75 + 110)/3 ≈ 61.7 mmHg - below the 65 mmHg target (2)", "marks": 3}, {"point": "6. CrCl (female) = (140 - age) × weight × 0.85 / (72 × SCr) = (65 × 80 × 0.85)/(72 × 1.4) ≈ 43.9 mL/min (using adjusted body weight ~60.7 kg because she is obese: ≈ 33 mL/min)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 11,
    1188, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2022-case2', 2, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 75-year-old woman admitted at medical ward suddenly develops shortness of breath and hemoptysis. She has a past medical history of type-2 diabetes mellitus (T2DM), for which she takes metformin 500 mg poq8 hourly and glipizide 5mg poq12 hourly. She is also a smoker of 10 cigarettes per day and she had been treated recently for lower limb cellulitis with cloxacillin 500mg poq6 hourly for 5 days. From initial assessment, she is in respiratory distress with SpO2 of 84%, arterial blood gas shows a PaO2 of 6.5kPa and a PaCO of 3.8KPa. Her chest X-ray shows cardiomegaly and there was a tachycardia of 120bpm with poor R wave progression on her ECG. Respiratory distress and hypoxemia necessitate emergent intubation and ventilatory support. She became severely hypotensive post-induction requiring fluid boluses and commencement of peripheral adrenaline infusion. She was thrombolyzed for suspected pulmonary embolus, started on a heparin infusion and transferred to ICU. During her stay at ICU, she received following medications;
• Metformin 500mg po q8 hourly
• Glipizide 5mg po q12 hourly
• Omeprazole 20mg po q12 hourly
• Meropenem 500mg IV q8 hourly
• Adrenaline 0.05mcg/kg/minute IV infusion
• Heparin 12units/kg/hr IV infusion
Her current vitals, laboratory investigation and physical examination reports are as follows;
SpO2, 83%; BP, 75/55; RR, 27/minute; HR, 55bpm; temperature, 38.3°C; BW, 80kg; height, 155cm.
Test - Result - Reference range
Total cholesterol - 320 - <200 mg/dL
Triglycerides - 189 - <200 mg/dL
HDL - 44 - >35 mg/dL
LDL - 156 - <130 mg/dL
AST - 18 - 5 – 40 IU/L
Alkaline phosphatase - 10 - 5 – 40 IU/L
Urea - 16 - 15 – 45 mg/dL
Creatinine - 1.4 - 0.6 – 1.2 mg/dL
Sodium - 141 - 133 – 146 mEq/L
Potassium - 4.0 - 3.8 – 5.4 mEq/L
RBC - 3.84 - 3.76 – 4.84 10^6/ul
Hemoglobin - 8.5 - 11.3 – 14.9 g/dL
FBS - 148 - 70 – 110 mg/dL
PPBS - 280 - 120 – 130 mg/dL
HbA1C - 8.5 - 4 – 5.6 %
WBC - 11,000 - 5,000 – 10,000/mm3
Neut/Gran% - 6.5 - 40 – 60 %

7. Comment on the dosing adjustment of meropenem in renal impairment and in above patient? (2+2 Marks)
8. Explain the importance of AWaRe (A, access; Wa, watch; Re, reserve) classification of antibiotics with examples? (5 Marks) (9 marks)', '7. Meropenem is eliminated mainly unchanged by the kidneys, so the dose interval and/or dose is adjusted by creatinine clearance (product label): CrCl above 50 mL/min - usual dose (e.g. 1 g) every 8 hours; 26-50 mL/min - usual dose every 12 hours; 10-25 mL/min - half the usual dose every 12 hours; below 10 mL/min - half the dose every 24 hours (given after dialysis). This patient''s CrCl is about 33-44 mL/min, so the recommended regimen is the usual dose every 12 hours; because she has septic shock and probable VAP, 1 g every 12 hours is appropriate. The prescribed 500 mg every 8 hours gives a lower total dose (1.5 g/day) than intended for severe infection; renal function must be rechecked daily because it can change quickly in shock. 8. The WHO AWaRe classification groups antibiotics by their importance and resistance risk. Access: first- or second-choice antibiotics for common infections with lower resistance potential, which should be widely available - e.g. amoxicillin, amoxicillin-clavulanate, cloxacillin, benzylpenicillin, gentamicin, doxycycline, metronidazole, cotrimoxazole, cefalexin. Watch: broader-spectrum antibiotics with higher resistance potential, recommended only for specific indications and targeted by stewardship - e.g. ceftriaxone, cefotaxime, ciprofloxacin, azithromycin, clarithromycin, piperacillin-tazobactam, meropenem, vancomycin. Reserve: last-resort antibiotics for confirmed or suspected multidrug-resistant infections, to be protected - e.g. colistin, polymyxin B, linezolid, tigecycline, ceftazidime-avibactam, fosfomycin IV. Importance: it gives a simple tool for antimicrobial stewardship, for monitoring national and hospital consumption, for designing the NEML, treatment guidelines and procurement, and for setting targets - WHO''s target is that at least 60% of total antibiotic use is from the Access group (raised to 70% by the 2024 UN political declaration on AMR) - helping to slow antimicrobial resistance.', null, '[{"point": "7. Meropenem is renally excreted: CrCl >50 usual dose q8h; 26-50 usual dose q12h; 10-25 half dose q12h; <10 half dose q24h (2)", "marks": 2}, {"point": "Patient (CrCl about 33-44 mL/min): give the usual dose every 12 h - for severe sepsis/ VAP 1 g q12h; the current 500 mg q8h is a low dose for septic shock - adjust and monitor renal function daily (2)", "marks": 2}, {"point": "8. WHO AWaRe groups: Access - first/ second choice for common infections, narrow spectrum, low resistance potential (amoxicillin, cloxacillin, gentamicin, doxycycline, metronidazole, cotrimoxazole); Watch - higher resistance potential, priority for stewardship (ceftriaxone, ciprofloxacin, azithromycin, meropenem, vancomycin, piperacillin-tazobactam); Reserve - last resort for MDR infections (colistin, linezolid, tigecycline, ceftazidime-avibactam)", "marks": 3}, {"point": "Importance: tool for stewardship, monitoring consumption, guiding NEML/ guidelines and procurement; WHO target at least 60% (UN 2024: 70%) of use from Access group; slows AMR", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2022-case2', 3, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 75-year-old woman admitted at medical ward suddenly develops shortness of breath and hemoptysis. She has a past medical history of type-2 diabetes mellitus (T2DM), for which she takes metformin 500 mg poq8 hourly and glipizide 5mg poq12 hourly. She is also a smoker of 10 cigarettes per day and she had been treated recently for lower limb cellulitis with cloxacillin 500mg poq6 hourly for 5 days. From initial assessment, she is in respiratory distress with SpO2 of 84%, arterial blood gas shows a PaO2 of 6.5kPa and a PaCO of 3.8KPa. Her chest X-ray shows cardiomegaly and there was a tachycardia of 120bpm with poor R wave progression on her ECG. Respiratory distress and hypoxemia necessitate emergent intubation and ventilatory support. She became severely hypotensive post-induction requiring fluid boluses and commencement of peripheral adrenaline infusion. She was thrombolyzed for suspected pulmonary embolus, started on a heparin infusion and transferred to ICU. During her stay at ICU, she received following medications;
• Metformin 500mg po q8 hourly
• Glipizide 5mg po q12 hourly
• Omeprazole 20mg po q12 hourly
• Meropenem 500mg IV q8 hourly
• Adrenaline 0.05mcg/kg/minute IV infusion
• Heparin 12units/kg/hr IV infusion
Her current vitals, laboratory investigation and physical examination reports are as follows;
SpO2, 83%; BP, 75/55; RR, 27/minute; HR, 55bpm; temperature, 38.3°C; BW, 80kg; height, 155cm.
Test - Result - Reference range
Total cholesterol - 320 - <200 mg/dL
Triglycerides - 189 - <200 mg/dL
HDL - 44 - >35 mg/dL
LDL - 156 - <130 mg/dL
AST - 18 - 5 – 40 IU/L
Alkaline phosphatase - 10 - 5 – 40 IU/L
Urea - 16 - 15 – 45 mg/dL
Creatinine - 1.4 - 0.6 – 1.2 mg/dL
Sodium - 141 - 133 – 146 mEq/L
Potassium - 4.0 - 3.8 – 5.4 mEq/L
RBC - 3.84 - 3.76 – 4.84 10^6/ul
Hemoglobin - 8.5 - 11.3 – 14.9 g/dL
FBS - 148 - 70 – 110 mg/dL
PPBS - 280 - 120 – 130 mg/dL
HbA1C - 8.5 - 4 – 5.6 %
WBC - 11,000 - 5,000 – 10,000/mm3
Neut/Gran% - 6.5 - 40 – 60 %

9. Explain the mechanism of action of metformin and glipizide? (2+2 Marks)
10. What is the clinical significance of HbA1C and LDL? (2+2 Marks) (8 marks)', '9. Metformin (a biguanide) mainly reduces hepatic glucose output by inhibiting gluconeogenesis (through mitochondrial complex I inhibition and AMP-activated protein kinase activation); it also increases insulin sensitivity and glucose uptake in muscle and reduces intestinal glucose absorption. It does not stimulate insulin release, so alone it does not cause hypoglycaemia (it should be stopped in this shocked, hypoxic patient because of the risk of lactic acidosis). Glipizide (a second-generation sulfonylurea) binds the SUR1 subunit of ATP-sensitive potassium channels on pancreatic beta cells and closes them; the cell membrane depolarises, voltage-gated calcium channels open and calcium influx triggers insulin release - so it can cause hypoglycaemia, especially in the elderly and in renal impairment. 10. HbA1c is haemoglobin with glucose attached; because red cells live about 120 days, it reflects average blood glucose over the previous 2-3 months. It is used to diagnose diabetes (≥6.5%), monitor control and adjust therapy (target usually below 7%, less strict in frail elderly); her 8.5% means poor control and a higher risk of micro- and macrovascular complications and infection (note: anaemia can affect HbA1c accuracy). LDL cholesterol is the main atherogenic lipoprotein and the primary target of lipid-lowering treatment; high LDL increases the risk of coronary heart disease and stroke. Her LDL of 156 mg/dL (total cholesterol 320) in a diabetic smoker means she needs a statin and lifestyle measures once stable (target LDL below 100, or 70 mg/dL in very high risk).', null, '[{"point": "9. Metformin: biguanide - activates AMPK, reduces hepatic gluconeogenesis, increases peripheral insulin sensitivity/ glucose uptake, reduces intestinal glucose absorption; no hypoglycaemia (2). Glipizide: sulfonylurea - blocks ATP-sensitive K+ channels (SUR1) on beta cells → depolarisation → Ca2+ influx → insulin release (2)", "marks": 4}, {"point": "10. HbA1c: glycated haemoglobin reflects average glucose over 2-3 months; target usually <7%; her 8.5% = poor control, higher complication risk (2). LDL: main atherogenic lipoprotein and primary target of lipid-lowering therapy; 156 mg/dL is high in a diabetic → statin indicated (2)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2022-case2', 4, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 75-year-old woman admitted at medical ward suddenly develops shortness of breath and hemoptysis. She has a past medical history of type-2 diabetes mellitus (T2DM), for which she takes metformin 500 mg poq8 hourly and glipizide 5mg poq12 hourly. She is also a smoker of 10 cigarettes per day and she had been treated recently for lower limb cellulitis with cloxacillin 500mg poq6 hourly for 5 days. From initial assessment, she is in respiratory distress with SpO2 of 84%, arterial blood gas shows a PaO2 of 6.5kPa and a PaCO of 3.8KPa. Her chest X-ray shows cardiomegaly and there was a tachycardia of 120bpm with poor R wave progression on her ECG. Respiratory distress and hypoxemia necessitate emergent intubation and ventilatory support. She became severely hypotensive post-induction requiring fluid boluses and commencement of peripheral adrenaline infusion. She was thrombolyzed for suspected pulmonary embolus, started on a heparin infusion and transferred to ICU. During her stay at ICU, she received following medications;
• Metformin 500mg po q8 hourly
• Glipizide 5mg po q12 hourly
• Omeprazole 20mg po q12 hourly
• Meropenem 500mg IV q8 hourly
• Adrenaline 0.05mcg/kg/minute IV infusion
• Heparin 12units/kg/hr IV infusion
Her current vitals, laboratory investigation and physical examination reports are as follows;
SpO2, 83%; BP, 75/55; RR, 27/minute; HR, 55bpm; temperature, 38.3°C; BW, 80kg; height, 155cm.
Test - Result - Reference range
Total cholesterol - 320 - <200 mg/dL
Triglycerides - 189 - <200 mg/dL
HDL - 44 - >35 mg/dL
LDL - 156 - <130 mg/dL
AST - 18 - 5 – 40 IU/L
Alkaline phosphatase - 10 - 5 – 40 IU/L
Urea - 16 - 15 – 45 mg/dL
Creatinine - 1.4 - 0.6 – 1.2 mg/dL
Sodium - 141 - 133 – 146 mEq/L
Potassium - 4.0 - 3.8 – 5.4 mEq/L
RBC - 3.84 - 3.76 – 4.84 10^6/ul
Hemoglobin - 8.5 - 11.3 – 14.9 g/dL
FBS - 148 - 70 – 110 mg/dL
PPBS - 280 - 120 – 130 mg/dL
HbA1C - 8.5 - 4 – 5.6 %
WBC - 11,000 - 5,000 – 10,000/mm3
Neut/Gran% - 6.5 - 40 – 60 %

11. What are the drivers of antimicrobial resistance and explain the mechanism of resistance against beta-lactam, aminoglycosides, macrolides and fluoroquinolone antibiotics? (2+8 Marks) (10 marks)', 'Drivers of antimicrobial resistance: overuse and misuse of antibiotics in humans - prescribing for viral infections, over-the-counter sales without prescription, broad-spectrum use when narrow would do, wrong dose and duration, poor adherence; heavy use in animals, poultry, fish farming and agriculture; poor infection prevention and control in hospitals, poor water, sanitation and hygiene; substandard and falsified medicines; lack of laboratory diagnosis and surveillance; and international travel and trade that spread resistant strains. Mechanisms: Beta-lactams - (1) beta-lactamase enzymes hydrolyse the beta-lactam ring: penicillinases of S. aureus, ESBLs and AmpC in Enterobacterales, carbapenemases (KPC, NDM, OXA-48); (2) altered penicillin-binding proteins with low affinity, e.g. PBP2a coded by mecA in MRSA and mosaic PBPs in penicillin-resistant pneumococci; (3) reduced entry through porin loss and efflux in Gram-negatives. Aminoglycosides - (1) aminoglycoside-modifying enzymes (acetyltransferases, phosphotransferases, nucleotidyltransferases) inactivate the drug; (2) 16S rRNA methyltransferases alter the ribosomal binding site and give high-level resistance to all aminoglycosides; (3) reduced uptake (anaerobes lack the oxygen-dependent transport) and efflux pumps. Macrolides - (1) erm genes methylate the 23S rRNA so macrolides, lincosamides and streptogramin B cannot bind (MLSB phenotype); (2) efflux pumps such as mef (M phenotype) and msr; (3) ribosomal mutations and drug-inactivating esterases/ phosphotransferases. Fluoroquinolones - (1) point mutations in the quinolone resistance-determining regions of DNA gyrase (gyrA, gyrB) and topoisomerase IV (parC, parE) reduce drug binding; (2) increased efflux and reduced porins; (3) plasmid-mediated resistance - Qnr proteins protect the gyrase, and the aac(6'')-Ib-cr enzyme acetylates ciprofloxacin.', null, '[{"point": "Drivers: overuse and misuse of antibiotics (no prescription sales, viral infections, wrong dose/ duration), use in animals/ agriculture, poor infection prevention and sanitation, poor-quality medicines, lack of diagnostics/ surveillance, patient non-adherence, hospital spread", "marks": 2}, {"point": "Beta-lactams: beta-lactamases (penicillinases, ESBL, AmpC, carbapenemases), altered PBPs (PBP2a in MRSA, altered PBPs in pneumococci), porin loss and efflux", "marks": 2}, {"point": "Aminoglycosides: aminoglycoside-modifying enzymes (acetyl-, phospho-, adenylyl-transferases), 16S rRNA methylases, reduced uptake/ efflux", "marks": 2}, {"point": "Macrolides: target modification by erm methylation of 23S rRNA (MLSB), efflux pumps (mef/ msr), ribosomal mutations, esterases", "marks": 2}, {"point": "Fluoroquinolones: mutations in DNA gyrase (gyrA) and topoisomerase IV (parC), efflux pumps, porin loss, plasmid qnr proteins and aac(6'')-Ib-cr enzyme", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Pharmacy", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2022-case2', 5, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When dolutegravir is given with rifampicin in a patient with HIV and TB, the dolutegravir dose is increased to 50 mg twice daily because rifampicin', null, 'Rifampicin is a strong enzyme inducer; doubling dolutegravir (50 mg every 12 hours) overcomes the faster metabolism.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: WHO Consolidated guidelines on HIV prevention, testing, treatment, service delivery and monitoring (2021) https://www.who.int/publications/i/item/9789240031593"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'displaces dolutegravir from plasma proteins', false, 1), ('B', 'increases dolutegravir renal excretion', false, 2), ('C', 'inhibits dolutegravir absorption by chelation', false, 3), ('D', 'induces UGT1A1 and CYP3A4, lowering dolutegravir levels', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A strict pregnancy prevention programme (contraception and pregnancy tests) is required for women of childbearing potential prescribed oral', null, 'Isotretinoin is a potent teratogen (craniofacial, cardiac and CNS defects); pregnancy must be excluded before, during and for a month after treatment.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: FDA label, isotretinoin (iPLEDGE REMS) https://dailymed.nlm.nih.gov/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'paracetamol', false, 1), ('B', 'isotretinoin', true, 2), ('C', 'amoxicillin', false, 3), ('D', 'levothyroxine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following diuretics is most likely to cause hyperkalaemia?', null, 'Spironolactone blocks aldosterone receptors and retains potassium; loop, thiazide and carbonic anhydrase inhibitor diuretics lower potassium.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Acetazolamide', false, 1), ('B', 'Hydrochlorothiazide', false, 2), ('C', 'Spironolactone', true, 3), ('D', 'Furosemide', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dose-related ankle oedema is a common adverse effect of', null, 'Dihydropyridine calcium channel blockers dilate arterioles more than venules, raising capillary pressure and causing ankle swelling.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'hydrochlorothiazide', false, 1), ('B', 'enalapril', false, 2), ('C', 'amlodipine', true, 3), ('D', 'atenolol', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main dose-limiting toxicity of zidovudine is', null, 'Zidovudine causes macrocytic anaemia and neutropenia; tenofovir affects the kidney, efavirenz the CNS, abacavir causes HLA-B*5701 hypersensitivity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'renal tubular dysfunction', false, 1), ('B', 'bone marrow suppression (anaemia and neutropenia)', true, 2), ('C', 'vivid dreams and dizziness', false, 3), ('D', 'hypersensitivity linked to HLA-B*5701', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ceftriaxone should be avoided in jaundiced (hyperbilirubinaemic) neonates because it', null, 'Ceftriaxone is highly protein bound and displaces bilirubin; cefotaxime is preferred in neonates.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: FDA label, ceftriaxone for injection (contraindications in neonates) https://dailymed.nlm.nih.gov/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'is not active against neonatal pathogens', false, 1), ('B', 'causes neonatal hypoglycaemia', false, 2), ('C', 'cannot be given intravenously to neonates', false, 3), ('D', 'displaces bilirubin from albumin, risking kernicterus', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Codeine produces most of its analgesic effect only after it is converted to morphine by', null, 'Codeine is a prodrug; poor CYP2D6 metabolisers get little pain relief and ultra-rapid metabolisers risk morphine toxicity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: FDA Drug Safety Communication on codeine and ultra-rapid CYP2D6 metabolism https://www.fda.gov/drugs/drug-safety-and-availability"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2022, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'CYP2D6', true, 1), ('B', 'CYP1A2', false, 2), ('C', 'CYP2C9', false, 3), ('D', 'CYP3A4', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
insert into public.question_appearances (question_id, year, note) select q.id, 2022, 'Also asked in BCSE 2022 Main Examination, Technical Paper III, Pharmacy (2022 MCQ 22)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'Among the following ARV (anti-retroviral) agents, select an agent') > 0 on conflict do nothing;
commit;

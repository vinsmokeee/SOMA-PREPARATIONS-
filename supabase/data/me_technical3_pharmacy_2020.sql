-- ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'pharmacy', 'Pharmacy' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'pharmacy') is null then raise exception 'unknown specialisation pharmacy'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following type of COVID-19 vaccine is produced by Pfizer-BioNTech?', null, 'Comirnaty (Pfizer-BioNTech) is a lipid-nanoparticle mRNA vaccine coding for the spike protein.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Viral subunit', false, 1), ('B', 'Viral vector', false, 2), ('C', 'Live attenuated', false, 3), ('D', 'mRNA', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As per the Anatomical Therapeutic Chemical (ATC) system, which of the following code represent antibacterials for systemic use?', null, 'ATC J01 = antibacterials for systemic use (J02 antimycotics, J04 antimycobacterials, J05 antivirals).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'J03', false, 1), ('B', 'J02', false, 2), ('C', 'J04', false, 3), ('D', 'J01', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All the following causes discolouration of urine EXCEPT', null, 'Rifampicin (orange-red), sulfasalazine (orange-yellow) and senna (yellow-brown/ red in alkaline urine) colour urine; lactulose does not.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lactulose', true, 1), ('B', 'Rifampicin', false, 2), ('C', 'Sulfasalazine', false, 3), ('D', 'Senna', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following DMARDs does not require monitoring of renal function?', null, 'Hydroxychloroquine needs eye (retinal) screening, not routine renal monitoring; methotrexate, leflunomide and sulfasalazine are monitored with creatinine/ eGFR.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Leflunomide', false, 1), ('B', 'Hydroxychloroquine', true, 2), ('C', 'Sulfasalazine', false, 3), ('D', 'Methotrexate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All the following about cyclosporine are true, EXCEPT', null, 'Ciclosporin is a P-glycoprotein and CYP3A4 substrate and INHIBITOR, not an inducer.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It is used to prevent graft rejection in organ transplant recipients.', false, 1), ('B', 'It is associated with increased risk for development of lymphomas.', false, 2), ('C', 'It suppresses the cellular and humoral immunity through inhibition of calcineurin.', false, 3), ('D', 'It is an inducer of p-glycoprotein.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following tyrosine kinase inhibitors is NOT used for treatment of Chronic Myeloid Leukemia?', null, 'Lenvatinib is used for thyroid, renal and liver cancers; imatinib, dasatinib and nilotinib are BCR-ABL inhibitors for CML.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dasatinib', false, 1), ('B', 'Nilotinib', false, 2), ('C', 'Lenvatinib', true, 3), ('D', 'Imatinib', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following bisphosphonates is suitable for once a month dosing?', null, 'Oral ibandronate 150 mg is given once a month; alendronate weekly, zoledronic acid yearly IV, pamidronate IV infusions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Zoledronic acid', false, 1), ('B', 'Alendronate', false, 2), ('C', 'Ibandronate', true, 3), ('D', 'Pamidronate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following retinoid has a role in treatment of psoriasis?', null, 'Acitretin is an oral retinoid for severe psoriasis; adapalene, tretinoin and isotretinoin are acne retinoids.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Acitretin', true, 1), ('B', 'Adapalene', false, 2), ('C', 'Tretinoin', false, 3), ('D', 'Isotretinoin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following antipsychotics is LEAST likely to cause weight gain?', null, 'Ziprasidone (like aripiprazole) is weight-neutral; olanzapine causes the most weight gain.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Olanzepine', false, 1), ('B', 'Ziprasidone', true, 2), ('C', 'Risperidone', false, 3), ('D', 'Quetiapine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fluconazole has activity against all the following species of fungi, EXCEPT', null, 'Fluconazole has no useful activity against Aspergillus (use voriconazole/ amphotericin B).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Histoplasma sp', false, 1), ('B', 'Aspergillus sp', true, 2), ('C', 'Candida sp', false, 3), ('D', 'Blastomyces sp', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'R-CHOP is a chemotherapy combination used to treat non-Hodgkin’s lymphoma. What does the letter ‘C’ in the abbreviation stands for?', null, 'R-CHOP = rituximab, cyclophosphamide, hydroxydaunorubicin (doxorubicin), Oncovin (vincristine), prednisolone.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cyclophosphamide', true, 1), ('B', 'Cisplatin', false, 2), ('C', 'Cytarabine', false, 3), ('D', 'Carmustine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Trastuzumab is a monoclonal antibody used to treat breast cancer. Which receptor does it target?', null, 'Trastuzumab binds HER2 (human epidermal growth factor receptor 2).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Estrogen receptor', false, 1), ('B', 'Human epidermal growth factor receptor 1', false, 2), ('C', 'Human epidermal growth factor receptor 2', true, 3), ('D', 'Vascular endothelial growth factor receptor', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following agents is used for treatment and prophylaxis of neutropenia in patients undergoing chemotherapy?', null, 'Granulocyte colony-stimulating factor (filgrastim/ pegfilgrastim) prevents and treats chemotherapy-induced neutropenia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'NK1 inhibitor', false, 1), ('B', 'G-CSF', true, 2), ('C', 'TPO-RA', false, 3), ('D', 'ESA', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following leukaemias is the gene BCR-ABL implicated?', null, 'The Philadelphia chromosome t(9;22) forms the BCR-ABL fusion gene of chronic myeloid leukaemia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chronic lymphocytic leukaemia', false, 1), ('B', 'Chronic myeloid leukaemia', true, 2), ('C', 'Acute lymphoblastic leukaemia', false, 3), ('D', 'Acute myeloblastic leukaemia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All the following are indications of GnRH analogues, EXCEPT', null, 'Acromegaly is treated with somatostatin analogues (octreotide), not GnRH analogues.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Medical castration', false, 1), ('B', 'Endometriosis', false, 2), ('C', 'Acromegaly', true, 3), ('D', 'Uterine fibroid', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following about latanoprost is NOT TRUE?', null, 'Latanoprost 0.005% is used ONCE daily in the evening; more frequent use lowers its effect. Unopened bottles are kept at 2-8 °C.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It is commercially available as 0.005% eye drop.', false, 1), ('B', 'It requires to be stored at 2 – 8 °C.', false, 2), ('C', 'It needs to be administered at least twice a day.', true, 3), ('D', 'It is a prostaglandin analogue used to treat glaucoma.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the maximum daily dose of pioglitazone?', null, 'Pioglitazone 15-30 mg daily, maximum 45 mg once daily.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '30mg', false, 1), ('B', '45mg', true, 2), ('C', '15mg', false, 3), ('D', '60mg', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What type of liver injury is caused by paracetamol?', null, 'Paracetamol overdose causes centrilobular hepatocellular necrosis through the metabolite NAPQI.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hepatocellular necrosis', true, 1), ('B', 'Granulomatous hepatitis', false, 2), ('C', 'Fibrosis', false, 3), ('D', 'Fatty liver', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If a constant amount of a drug is being eliminated each hour, which type of eliminations kinetics is being followed?', null, 'Zero-order elimination: a constant AMOUNT per unit time (e.g. ethanol, high-dose phenytoin).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Zero order', true, 1), ('B', 'Second order', false, 2), ('C', 'First order', false, 3), ('D', 'Non-linear kinetics', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following trimesters of pregnancy are NSAIDs not recommended?', null, 'NSAIDs are avoided in the third trimester (premature closure of ductus arteriosus, oligohydramnios, prolonged labour); current advice is to avoid from 20 weeks.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'First', false, 2), ('C', 'Second', false, 3), ('D', 'Third', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following equation is used to calculate pH of the pharmaceutical buffer system?', null, 'Henderson-Hasselbalch: pH = pKa + log [salt]/[acid].', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Michaelis-Menten equation', false, 1), ('B', 'Briggs-Haldane equation', false, 2), ('C', 'Henderson-Hesselbalch equation', true, 3), ('D', 'Arrhenius equation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following mill is suitable for micronization?', null, 'Fluid energy (jet) mills reduce particles to below about 5 micrometres (micronisation).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ball mill', false, 1), ('B', 'Cutter mill', false, 2), ('C', 'Fluid energy mill', true, 3), ('D', 'Hammer mill', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following test is used for identification of anthraquinone glycoside?', null, 'Borntrager''s (and modified Borntrager''s with hydrolysis) test gives a pink-red colour with anthraquinones.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Keller-Kiliani test', false, 1), ('B', 'Salkowaski test', false, 2), ('C', 'Vanillin hydrochloride test', false, 3), ('D', 'Modified Borntrager test', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Following are the statements about Kurchi:
I. It consist of dried stem bark of Halarrhena antidysenterica
II. It is used as stomachic and astringent
III. Conimine is the main chemical constituent
Which of the above statements about Kurchi are correct?', null, 'Kurchi is the stem bark of Holarrhena antidysenterica, used as an antidysenteric, astringent and stomachic; the main alkaloid is conessine (conimine is minor).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'I & II', true, 1), ('B', 'II & III', false, 2), ('C', 'I, II & III', false, 3), ('D', 'I & III', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Following are the botanical names of plants:
I. Colchicum autumnale
II. Strychnos nux-vomica
III. Thevetia nerofolia
IV. Vinca rosacea
Which of the above plants’ seeds are the main biological sources of drugs?', null, 'Seeds are the official sources of colchicum (with corm), nux-vomica and thevetia; Vinca (Catharanthus) uses the leaves/ whole plant.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'II, III & IV', false, 1), ('B', 'I, II & III', true, 2), ('C', 'I, III & IV', false, 3), ('D', 'I, II & IV', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Abridged registration is applicable to which of the following?', null, 'Abridged (reliance) registration is for products already approved by a reference/ stringent regulatory authority, with a shortened review.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "flag", "issues": ["Uncertain: a fact in this answer could not be confirmed from a reliable source; the subject expert must check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Products registered with reference regulatory agency', true, 1), ('B', 'All of the above', false, 2), ('C', 'Neutraceuticals', false, 3), ('D', 'New drug application', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Outcomes of which phase of clinical trial is the regulatory approval usually based on?', null, 'Marketing approval is normally based on Phase III confirmatory efficacy and safety trials.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Phase II', false, 1), ('B', 'Phase IV', false, 2), ('C', 'Phase I', false, 3), ('D', 'Phase III', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Immunotherapy is being explored as a therapeutic option for many of the diseases. Discuss the approach of immunotherapy and its role in treatment of cancers. (5 marks)', 'Immunotherapy treats disease by stimulating, restoring or redirecting the body''s own immune response. It may be active (making the immune system respond, e.g. vaccines) or passive (giving ready-made immune components such as antibodies or engineered cells). Approaches in cancer: (1) Monoclonal antibodies that target tumour antigens and kill cells through complement, antibody-dependent cytotoxicity or blocking growth signals - rituximab (CD20, lymphoma), trastuzumab (HER2, breast cancer), cetuximab (EGFR). (2) Immune checkpoint inhibitors that release the ''brakes'' on T cells - anti-PD-1 (pembrolizumab, nivolumab), anti-PD-L1 (atezolizumab) and anti-CTLA-4 (ipilimumab). (3) Adoptive cell therapy - CAR-T cells (e.g. tisagenlecleucel for B-cell leukaemia/ lymphoma). (4) Cancer vaccines - preventive (HPV, hepatitis B) and therapeutic (BCG instilled in the bladder for superficial bladder cancer). (5) Cytokines - interferon-alpha, interleukin-2. (6) Oncolytic viruses. Role: immunotherapy has given long-lasting responses in melanoma, lung, kidney and bladder cancers and lymphomas, and is used alone or combined with chemotherapy or radiotherapy. Limitations: only some patients respond (biomarkers such as PD-L1 help selection), immune-related adverse effects (colitis, hepatitis, thyroiditis, pneumonitis) need steroids, cytokine release syndrome with CAR-T, very high cost and cold-chain needs - pharmacists help with handling, monitoring and access.', null, '[{"point": "Concept: using or modifying the patient''s immune system to recognise and destroy disease (active vs passive)", "marks": 1}, {"point": "Approaches with examples: monoclonal antibodies (rituximab, trastuzumab), immune checkpoint inhibitors (PD-1/ PD-L1: pembrolizumab, nivolumab; CTLA-4: ipilimumab), CAR-T cell therapy, cancer vaccines (HPV, BCG for bladder cancer), cytokines (interferon, IL-2), oncolytic viruses", "marks": 2.5}, {"point": "Role/ limits in cancer: durable responses in melanoma, lung, lymphoma; used alone or with chemotherapy; immune-related adverse effects, cost, need for biomarkers", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In the context of drug utilization studies, what does the abbreviation ATC and DDD stand for? What is the main purpose of ATC/DDD methodology in drug utilization studies? How is DDD different from therapeutic dose? (2+2+1 marks)', 'ATC stands for the Anatomical Therapeutic Chemical classification system, in which drugs are grouped in five levels by organ/ system, therapeutic, pharmacological and chemical subgroups and the chemical substance (e.g. J01CA04 amoxicillin). DDD stands for Defined Daily Dose: the assumed average maintenance dose per day of a drug used for its main indication in adults, set by the WHO Collaborating Centre for Drug Statistics Methodology. Purpose: ATC/DDD gives a standard, internationally accepted unit to measure drug consumption so that use can be compared between hospitals, districts and countries and over time, regardless of differences in price, currency, pack size or strength. Results are expressed as DDDs per 1000 inhabitants per day (population use) or DDDs per 100 bed-days (hospital use); this supports drug utilisation research, antimicrobial consumption surveillance, evaluating interventions and planning. Difference: the DDD is only a technical unit of measurement and not a recommended dose; the therapeutic (prescribed) dose for an individual differs according to age, weight, kidney function, indication and severity, so prescribed daily doses often differ from the DDD.', null, '[{"point": "ATC = Anatomical Therapeutic Chemical classification; DDD = Defined Daily Dose (assumed average maintenance dose per day for the main indication in adults)", "marks": 2}, {"point": "Purpose: a standard international tool to measure and compare drug use (e.g. DDD/1000 inhabitants/day, DDD/100 bed-days) across places and time, independent of price and pack size; for drug utilisation research and quality of use", "marks": 2}, {"point": "DDD is a technical unit of measurement, not a recommended dose; the prescribed/ therapeutic dose varies with patient, indication and severity", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is Therapeutic Drug Monitoring (TDM)? Which drugs are suitable for monitoring? Describe the roles of pharmacists in TDM. (1+2+2 marks)', 'Therapeutic drug monitoring is the measurement of drug concentrations in a body fluid (usually plasma or serum) at defined times, interpreted with pharmacokinetic principles and the patient''s clinical condition, so that the dose can be individualised to keep the level within the therapeutic range. Suitable drugs: those with a narrow therapeutic index, wide variation in pharmacokinetics between patients (non-linear kinetics, organ impairment), a clear relationship between concentration and effect or toxicity, and where effect is hard to measure clinically. Examples: digoxin, lithium, phenytoin, carbamazepine, valproate, phenobarbital, aminoglycosides (gentamicin, amikacin), vancomycin, ciclosporin, tacrolimus, theophylline and methotrexate (high dose). Roles of pharmacists: identify patients who need TDM; advise the correct sampling time (steady state after 4-5 half-lives, trough before the next dose, peak after infusion) and record dose times; interpret results using pharmacokinetic calculations, considering renal/ hepatic function, protein binding and interactions; recommend dose or interval changes and the next sample; check adherence and look for signs of toxicity; educate doctors, nurses and patients; and document and audit TDM services.', null, '[{"point": "Definition: measuring drug concentrations in blood/ plasma at set times and using them, with clinical data, to individualise dosing", "marks": 1}, {"point": "Suitable drugs: narrow therapeutic index, large inter-patient PK variability, defined concentration-effect relationship, toxicity hard to tell from disease; e.g. digoxin, lithium, phenytoin, carbamazepine, valproate, aminoglycosides, vancomycin, ciclosporin/ tacrolimus, theophylline", "marks": 2}, {"point": "Pharmacist''s roles: decide need, advise sampling time (trough/ peak, steady state), interpret levels with PK, recommend dose changes, check adherence/ interactions, monitor toxicity, educate staff and patients, document", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Ms Tshomo is a 42 year old woman with diabetes mellitus who had come to see a physician for routine review. Her laboratory tests revealed a serum creatinine (SCr) of 1.5mg/dl and spot urine albumin-to-creatinine ratio (ACR) of 310mg albumin/gram of creatinine. These values were higher than her baseline of SCr 1.1 mg/dl and ACR of 220 mg/gram a year ago. Her urine analysis also showed 1+ glucose, 3+ protein and (+) ketones.
Her past medical histories other than diabetes mellitus include hypertension for last 5 years and hypercholesterolemia. She is currently on following medications:
a) Metformin 1g PO twice daily
b) Glipizide 5mg PO once daily
c) Hydrochlorothiazide 25mg PO once daily
d) Atorvastatin 20mg PO once daily
e) Ferrous sulphate + Folic acid (200mg+ 0.5mg) PO twice daily
Except for occasional dizziness, she had no other complaints. Her blood pressure was 155/89mmHg and her heart sounds were normal. Following are some of the recent laboratory test results (normal range in brackets):
Haemoglobin 11g/dL (13.0-18.0)
WBC 7.8 x 10^3/µL (4.0 – 11 x 10^3)
Platelets 140 x 10^3/L (150 – 450 x 10^3)
Plasma sodium 144mEq/L (135 -145)
Plasma potassium 4.8mEq/L (3.5 – 4.5)
Plasma urea 12mg/dL (15 – 45)
Plasma creatinine 1.5mg/dL (0.8 – 1.4)
Fasting glucose 131mg/dL (90-140)
Post-prandial glucose 192mg/dL (110 - 160)
HbA1C 6.9% (<6.5)
T. cholesterol 224mg/dL (<200mg/dL)
She was diagnosed as a case of diabetic nephropathy complicated by inadequately controlled co-morbidities.

1. What are the common symptoms of diabetic nephropathy? How does persistent hyperglycaemia lead to nephropathy? (2+3 marks)
2. Using Cockcroft-Gault equation, calculate her creatinine clearance (in mL/min) using the latest SCr value. Discuss whether the Cockcroft-Gault equation and the urine ACR give a fair estimate of the patient’s eGFR. (3+2 marks)
3. Going by her estimated eGFR, what stage of chronic kidney disease (CKD) is Ms Tshomo at? (2 marks) (12 marks)', '1. Diabetic nephropathy is silent early on and found by screening for albuminuria. Later symptoms: frothy urine from proteinuria, swelling of the ankles, legs and face, worsening blood pressure, tiredness, poor appetite, nausea, itching, and fewer insulin/ sulfonylurea needs with hypoglycaemia as kidney clearance falls. Persistent hyperglycaemia damages the kidney through glomerular hyperfiltration and raised intraglomerular pressure (afferent dilatation, angiotensin II-mediated efferent constriction); formation of advanced glycation end-products; activation of the polyol and protein kinase C pathways; oxidative stress and release of growth factors such as TGF-beta. These cause thickening of the glomerular basement membrane, mesangial expansion and nodular glomerulosclerosis (Kimmelstiel-Wilson lesions), loss of the filtration barrier (albuminuria), tubulointerstitial fibrosis and a progressive fall in GFR; hypertension speeds the damage. 2. Cockcroft-Gault for a woman: CrCl = [(140 - age) x weight (kg)] / (72 x SCr mg/dL) x 0.85. Her weight is not given, so a weight must be assumed and stated; with 60 kg: (140 - 42) x 60 / (72 x 1.5) x 0.85 = 5880/108 x 0.85 = 54.4 x 0.85 ≈ 46 mL/min. Fairness: Cockcroft-Gault estimates creatinine clearance, not true GFR; it was derived in men, depends on body weight, overestimates GFR because creatinine is also secreted by the tubules, and is less accurate in obesity, low muscle mass and unstable kidney function. Urine ACR does not estimate GFR at all; it measures kidney damage (albuminuria). The best estimate of eGFR is from the CKD-EPI (or MDRD) equation using standardised creatinine, and CKD is staged on both eGFR and ACR. 3. With an estimated GFR of about 46 mL/min (30-59), she has CKD stage G3 (G3a if 45-59, G3b if 30-44), with albuminuria category A3 (ACR above 300 mg/g, severely increased).', null, '[{"point": "1. Symptoms: early silent; later frothy urine (proteinuria), oedema of feet/ face, rising BP, fatigue, nausea, poor appetite, itching, reduced insulin need/ hypoglycaemia", "marks": 2}, {"point": "1. Mechanism: hyperglycaemia → glomerular hyperfiltration and raised intraglomerular pressure, advanced glycation end-products, polyol/ PKC pathways, oxidative stress, TGF-β → basement membrane thickening, mesangial expansion, glomerulosclerosis, albuminuria, falling GFR", "marks": 3}, {"point": "2. CrCl = (140 - age) x weight / (72 x SCr) x 0.85; weight not given - state an assumed weight (e.g. 60 kg): (98 x 60)/(72 x 1.5) x 0.85 ≈ 46 mL/min", "marks": 3}, {"point": "2. Cockcroft-Gault estimates creatinine clearance (overestimates GFR, affected by weight/ muscle mass, not standardised); ACR measures kidney damage (albuminuria), not GFR; eGFR best by CKD-EPI/ MDRD with ACR for staging", "marks": 2}, {"point": "3. GFR about 30-59 → CKD stage G3 (G3a 45-59 / G3b 30-44) with A3 albuminuria (ACR > 300 mg/g)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2020-case1', 1, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Ms Tshomo is a 42 year old woman with diabetes mellitus who had come to see a physician for routine review. Her laboratory tests revealed a serum creatinine (SCr) of 1.5mg/dl and spot urine albumin-to-creatinine ratio (ACR) of 310mg albumin/gram of creatinine. These values were higher than her baseline of SCr 1.1 mg/dl and ACR of 220 mg/gram a year ago. Her urine analysis also showed 1+ glucose, 3+ protein and (+) ketones.
Her past medical histories other than diabetes mellitus include hypertension for last 5 years and hypercholesterolemia. She is currently on following medications:
a) Metformin 1g PO twice daily
b) Glipizide 5mg PO once daily
c) Hydrochlorothiazide 25mg PO once daily
d) Atorvastatin 20mg PO once daily
e) Ferrous sulphate + Folic acid (200mg+ 0.5mg) PO twice daily
Except for occasional dizziness, she had no other complaints. Her blood pressure was 155/89mmHg and her heart sounds were normal. Following are some of the recent laboratory test results (normal range in brackets):
Haemoglobin 11g/dL (13.0-18.0)
WBC 7.8 x 10^3/µL (4.0 – 11 x 10^3)
Platelets 140 x 10^3/L (150 – 450 x 10^3)
Plasma sodium 144mEq/L (135 -145)
Plasma potassium 4.8mEq/L (3.5 – 4.5)
Plasma urea 12mg/dL (15 – 45)
Plasma creatinine 1.5mg/dL (0.8 – 1.4)
Fasting glucose 131mg/dL (90-140)
Post-prandial glucose 192mg/dL (110 - 160)
HbA1C 6.9% (<6.5)
T. cholesterol 224mg/dL (<200mg/dL)
She was diagnosed as a case of diabetic nephropathy complicated by inadequately controlled co-morbidities.

4. What are the other known causes of CKD? (3 marks)
5. What are the goals of pharmacotherapy for her current clinical conditions? (2 marks)
6. What drug therapy issues can you identify for Ms Tshomo? What changes would you recommend in her drug therapy, if any? (3+2 marks) (10 marks)', '4. Other causes of CKD: hypertension (hypertensive nephrosclerosis); primary glomerulonephritis (IgA nephropathy, membranous); polycystic kidney disease and other inherited diseases; obstruction (stones, enlarged prostate, tumours); chronic pyelonephritis and vesico-ureteric reflux; systemic diseases such as lupus and vasculitis; nephrotoxic drugs (long-term NSAIDs, aminoglycosides, lithium, some herbal products); and congenital anomalies; often unknown. 5. Goals: slow progression of kidney disease by reducing albuminuria and keeping BP below about 130/80 mmHg; achieve glycaemic control (HbA1c around 7%) without hypoglycaemia; control lipids and reduce cardiovascular risk; avoid nephrotoxic drugs and adjust doses to kidney function; correct anaemia and prevent other complications; maintain quality of life. 6. Drug therapy issues: (a) BP 155/89 and severe albuminuria are uncontrolled and she is not on an ACE inhibitor or ARB, the drugs of choice for diabetic nephropathy (needs additional/ different therapy). (b) Metformin 1 g twice daily (2 g/day) is too high for her reduced kidney function: review dose against eGFR (reduce to a maximum of 1 g/day when eGFR is 30-44, stop below 30). (c) Glipizide carries a hypoglycaemia risk as kidney function falls. (d) Hydrochlorothiazide becomes less effective as GFR falls and may contribute to dizziness and glucose/ lipid changes. (e) Potassium is slightly high (4.8) - must be watched when an ACEI/ARB is started. (f) Total cholesterol 224 mg/dL - statin dose suboptimal. (g) Low haemoglobin 11 g/dL despite iron - anaemia of CKD needs evaluation. Recommended changes: start an ACE inhibitor (e.g. enalapril 5 mg, titrate) or ARB (losartan) with creatinine and potassium checked in 1-2 weeks; adjust metformin to eGFR; add an SGLT2 inhibitor if available; increase atorvastatin to 40 mg; review thiazide (amlodipine as an alternative add-on); investigate anaemia (iron studies, consider erythropoiesis-stimulating agent per nephrologist).', null, '[{"point": "4. Hypertension, glomerulonephritis, polycystic kidney disease, obstructive uropathy (stones, prostate), recurrent pyelonephritis/ reflux, nephrotoxic drugs (NSAIDs, aminoglycosides, herbal), autoimmune (lupus), congenital", "marks": 3}, {"point": "5. Slow CKD progression (reduce albuminuria), BP < 130/80, HbA1c about 7% without hypoglycaemia, lipid control/ reduce CV risk, avoid nephrotoxins and adjust doses, treat anaemia", "marks": 2}, {"point": "6. Issues: uncontrolled BP and albuminuria without ACEI/ARB; metformin 2 g/day needs review at reduced GFR (max 1 g/day if eGFR 30-44); glipizide hypoglycaemia risk; HCTZ less effective as GFR falls, dizziness; K 4.8 high (watch with ACEI); anaemia; cholesterol not at goal on atorvastatin 20 mg", "marks": 3}, {"point": "6. Changes: start ACEI (e.g. enalapril/ lisinopril) or ARB titrated with K/ creatinine checks; reduce metformin per eGFR; consider SGLT2 inhibitor; increase atorvastatin to 40 mg; review diuretic; investigate anaemia", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2020-case1', 2, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Ms Tshomo is a 42 year old woman with diabetes mellitus who had come to see a physician for routine review. Her laboratory tests revealed a serum creatinine (SCr) of 1.5mg/dl and spot urine albumin-to-creatinine ratio (ACR) of 310mg albumin/gram of creatinine. These values were higher than her baseline of SCr 1.1 mg/dl and ACR of 220 mg/gram a year ago. Her urine analysis also showed 1+ glucose, 3+ protein and (+) ketones.
Her past medical histories other than diabetes mellitus include hypertension for last 5 years and hypercholesterolemia. She is currently on following medications:
a) Metformin 1g PO twice daily
b) Glipizide 5mg PO once daily
c) Hydrochlorothiazide 25mg PO once daily
d) Atorvastatin 20mg PO once daily
e) Ferrous sulphate + Folic acid (200mg+ 0.5mg) PO twice daily
Except for occasional dizziness, she had no other complaints. Her blood pressure was 155/89mmHg and her heart sounds were normal. Following are some of the recent laboratory test results (normal range in brackets):
Haemoglobin 11g/dL (13.0-18.0)
WBC 7.8 x 10^3/µL (4.0 – 11 x 10^3)
Platelets 140 x 10^3/L (150 – 450 x 10^3)
Plasma sodium 144mEq/L (135 -145)
Plasma potassium 4.8mEq/L (3.5 – 4.5)
Plasma urea 12mg/dL (15 – 45)
Plasma creatinine 1.5mg/dL (0.8 – 1.4)
Fasting glucose 131mg/dL (90-140)
Post-prandial glucose 192mg/dL (110 - 160)
HbA1C 6.9% (<6.5)
T. cholesterol 224mg/dL (<200mg/dL)
She was diagnosed as a case of diabetic nephropathy complicated by inadequately controlled co-morbidities.

7. Discuss pharmacotherapeutic alternatives for preventing renal disease progression and at the same time managing her diabetes mellitus, hypertension and dyslipdemia. (5 marks)
8. Taking into consideration her new diagnosis of diabetic nephropathy and the ongoing drug therapy issues, reproduce the revised prescription for Ms Tshomo. (5 marks) (10 marks)', '7. Renal protection and BP: an ACE inhibitor (enalapril, lisinopril, ramipril) or an ARB (losartan, telmisartan) is first line because it lowers intraglomerular pressure and albuminuria; titrate to the highest tolerated dose; do not combine ACEI with ARB. Add a dihydropyridine calcium channel blocker (amlodipine) or a diuretic (thiazide-like if eGFR adequate, loop diuretic at lower GFR) to reach the target of about 130/80 mmHg. In type 2 diabetes with albuminuria, the non-steroidal mineralocorticoid antagonist finerenone further reduces kidney and heart events. Diabetes: SGLT2 inhibitors (empagliflozin, dapagliflozin, canagliflozin) slow CKD progression and reduce heart failure independent of glucose lowering; GLP-1 receptor agonists (liraglutide, semaglutide) lower glucose and cardiovascular risk and reduce albuminuria; metformin is continued with dose adjusted to eGFR; DPP-4 inhibitors (linagliptin needs no renal adjustment) are safe; insulin when targets are not met. Avoid long-acting sulfonylureas. Dyslipidaemia: a moderate-to-high intensity statin (atorvastatin 40-80 mg, which needs no renal adjustment), adding ezetimibe if LDL remains high. 8. Revised prescription (doses to be confirmed by the physician): (1) Enalapril 5 mg PO once daily, titrate to 10-20 mg (or losartan 50 mg once daily), recheck creatinine and potassium in 1-2 weeks; (2) Metformin 500 mg PO twice daily (1 g/day maximum while eGFR 30-44; stop below 30); (3) Dapagliflozin 10 mg (or empagliflozin 10 mg) PO once daily; (4) Glipizide 5 mg PO once daily before breakfast - reduce or stop if hypoglycaemia occurs; (5) Atorvastatin 40 mg PO once daily; (6) Ferrous sulphate + folic acid (200 mg + 0.5 mg) PO twice daily, pending anaemia work-up; (7) Hydrochlorothiazide stopped; add amlodipine 5 mg PO once daily if BP stays above target after ACEI titration.', null, '[{"point": "7. Renal protection/ BP: ACEI or ARB first line (not both), add CCB (amlodipine) or diuretic to reach < 130/80; finerenone (non-steroidal MRA) in albuminuric T2DM", "marks": 2}, {"point": "7. Diabetes: SGLT2 inhibitor (empagliflozin, dapagliflozin) - kidney and heart protection; GLP-1 agonist; metformin dose-adjusted; DPP-4 inhibitor (linagliptin no adjustment); insulin if needed", "marks": 2}, {"point": "7. Lipids: moderate-high intensity statin (atorvastatin 40-80 mg), add ezetimibe if needed", "marks": 1}, {"point": "8. Revised Rx: enalapril 5 mg once daily (titrate) or losartan 50 mg; metformin 500 mg twice daily; dapagliflozin 10 mg / empagliflozin 10 mg once daily; glipizide 5 mg (reduce/ stop if hypoglycaemia); atorvastatin 40 mg at night; ferrous sulphate + folic acid continued; HCTZ stopped or replaced by amlodipine 5 mg if BP not at target", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2020-case1', 3, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Ms Tshomo is a 42 year old woman with diabetes mellitus who had come to see a physician for routine review. Her laboratory tests revealed a serum creatinine (SCr) of 1.5mg/dl and spot urine albumin-to-creatinine ratio (ACR) of 310mg albumin/gram of creatinine. These values were higher than her baseline of SCr 1.1 mg/dl and ACR of 220 mg/gram a year ago. Her urine analysis also showed 1+ glucose, 3+ protein and (+) ketones.
Her past medical histories other than diabetes mellitus include hypertension for last 5 years and hypercholesterolemia. She is currently on following medications:
a) Metformin 1g PO twice daily
b) Glipizide 5mg PO once daily
c) Hydrochlorothiazide 25mg PO once daily
d) Atorvastatin 20mg PO once daily
e) Ferrous sulphate + Folic acid (200mg+ 0.5mg) PO twice daily
Except for occasional dizziness, she had no other complaints. Her blood pressure was 155/89mmHg and her heart sounds were normal. Following are some of the recent laboratory test results (normal range in brackets):
Haemoglobin 11g/dL (13.0-18.0)
WBC 7.8 x 10^3/µL (4.0 – 11 x 10^3)
Platelets 140 x 10^3/L (150 – 450 x 10^3)
Plasma sodium 144mEq/L (135 -145)
Plasma potassium 4.8mEq/L (3.5 – 4.5)
Plasma urea 12mg/dL (15 – 45)
Plasma creatinine 1.5mg/dL (0.8 – 1.4)
Fasting glucose 131mg/dL (90-140)
Post-prandial glucose 192mg/dL (110 - 160)
HbA1C 6.9% (<6.5)
T. cholesterol 224mg/dL (<200mg/dL)
She was diagnosed as a case of diabetic nephropathy complicated by inadequately controlled co-morbidities.

9. Outline the clinical and laboratory parameters necessary to evaluate the outcomes of therapy for her. (2 marks)
10. Should she require insulin therapy, what information should be provided as part of the patient education to ensure treatment success and minimize the adverse effects? (3 marks)
11. SGLT2 inhibitors are being increasingly recommended by the international guidelines for management of diabetes mellitus. What is the evidence of their benefit in patients with CKD? Describe their mechanism of action. (3+2 marks) (10 marks)', '9. Clinical parameters: blood pressure at each visit (target about 130/80), body weight and oedema, symptoms of hypoglycaemia or hyperglycaemia, dizziness/ postural hypotension, adherence and adverse effects. Laboratory: serum creatinine and eGFR, urine ACR (aim to reduce by at least 30%), serum potassium (especially after starting ACEI/ARB), HbA1c every 3 months plus home glucose readings, fasting lipid profile, haemoglobin and iron studies. 10. Insulin education: how to draw up or dial the dose, inject subcutaneously into abdomen/ thigh and rotate sites to avoid lipohypertrophy; timing in relation to meals (e.g. soluble insulin 30 minutes before meals) and not skipping meals; storage of unopened insulin in a refrigerator at 2-8 °C (never frozen), in-use vial/ pen at room temperature for about 4 weeks; recognising hypoglycaemia (sweating, shaking, hunger, confusion) and treating it with 15 g of fast sugar, rechecking after 15 minutes, then a snack; self-monitoring of blood glucose and keeping a diary; sick-day rules (continue insulin, check glucose more often, seek help); safe disposal of needles; carrying a diabetes card and sugar; never stopping insulin without advice. 11. Evidence: large outcome trials in CKD - CREDENCE (canagliflozin, type 2 diabetes with albuminuric CKD), DAPA-CKD (dapagliflozin, with or without diabetes) and EMPA-KIDNEY (empagliflozin, wide range of eGFR) - showed about 30-40% reduction in the combined risk of kidney failure, sustained fall in eGFR, or renal/ cardiovascular death, and fewer hospital admissions for heart failure; benefits occurred on top of ACEI/ARB and even in people without diabetes, so guidelines (KDIGO, ADA) now recommend them for CKD with eGFR at least 20-25. Mechanism: they block sodium-glucose cotransporter 2 in the proximal convoluted tubule, which reabsorbs most filtered glucose, causing glycosuria (lower glucose, weight loss) and natriuresis. The increased sodium reaching the macula densa restores tubuloglomerular feedback, constricting the afferent arteriole and lowering intraglomerular pressure and albuminuria; they also lower BP and have metabolic and anti-inflammatory effects.', null, '[{"point": "9. Clinical: BP, weight, oedema, symptoms of hypo/ hyperglycaemia, dizziness; Lab: SCr/ eGFR, urine ACR, potassium, HbA1c and SMBG, lipid profile, haemoglobin", "marks": 2}, {"point": "10. Injection technique and site rotation, timing with meals, storage (2-8 °C; in-use at room temperature), recognising and treating hypoglycaemia (15 g fast sugar, rule of 15), self-monitoring of glucose, sick-day rules, never stop insulin, carry identification", "marks": 3}, {"point": "11. Evidence: CREDENCE (canagliflozin), DAPA-CKD (dapagliflozin), EMPA-KIDNEY (empagliflozin) - about 30-40% lower risk of kidney failure/ doubling of creatinine/ renal death, fewer CV deaths and HF admissions, benefit even without diabetes", "marks": 3}, {"point": "11. MOA: inhibit sodium-glucose cotransporter 2 in proximal tubule → glycosuria; natriuresis restores tubuloglomerular feedback → afferent constriction → lower intraglomerular pressure and albuminuria", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2020-case1', 4, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Ms Tshomo is a 42 year old woman with diabetes mellitus who had come to see a physician for routine review. Her laboratory tests revealed a serum creatinine (SCr) of 1.5mg/dl and spot urine albumin-to-creatinine ratio (ACR) of 310mg albumin/gram of creatinine. These values were higher than her baseline of SCr 1.1 mg/dl and ACR of 220 mg/gram a year ago. Her urine analysis also showed 1+ glucose, 3+ protein and (+) ketones.
Her past medical histories other than diabetes mellitus include hypertension for last 5 years and hypercholesterolemia. She is currently on following medications:
a) Metformin 1g PO twice daily
b) Glipizide 5mg PO once daily
c) Hydrochlorothiazide 25mg PO once daily
d) Atorvastatin 20mg PO once daily
e) Ferrous sulphate + Folic acid (200mg+ 0.5mg) PO twice daily
Except for occasional dizziness, she had no other complaints. Her blood pressure was 155/89mmHg and her heart sounds were normal. Following are some of the recent laboratory test results (normal range in brackets):
Haemoglobin 11g/dL (13.0-18.0)
WBC 7.8 x 10^3/µL (4.0 – 11 x 10^3)
Platelets 140 x 10^3/L (150 – 450 x 10^3)
Plasma sodium 144mEq/L (135 -145)
Plasma potassium 4.8mEq/L (3.5 – 4.5)
Plasma urea 12mg/dL (15 – 45)
Plasma creatinine 1.5mg/dL (0.8 – 1.4)
Fasting glucose 131mg/dL (90-140)
Post-prandial glucose 192mg/dL (110 - 160)
HbA1C 6.9% (<6.5)
T. cholesterol 224mg/dL (<200mg/dL)
She was diagnosed as a case of diabetic nephropathy complicated by inadequately controlled co-morbidities.

12. How is the blood pressure control target for patients with diabetes different from those with hypertension alone? Discuss at least two pharmacological categories of antihypertensives with compelling indication for diabetes. (2+3 marks)
13. Discuss the non-pharmacological interventions Ms Tshomo can consider to improve the outcomes of her current clinical conditions. (3 marks) (8 marks)', '12. In people with diabetes (especially with albuminuria/ CKD) the BP target is lower - generally below 130/80 mmHg - compared with below 140/90 mmHg for uncomplicated hypertension in many guidelines, because diabetes adds cardiovascular and kidney risk. Compelling categories: (a) ACE inhibitors (enalapril, lisinopril, ramipril) - reduce albuminuria, slow nephropathy and lower cardiovascular events; first choice in diabetes with albuminuria. (b) Angiotensin II receptor blockers (losartan, irbesartan, telmisartan) - proven renal protection in type 2 diabetic nephropathy; used when ACEI causes cough; never combine with ACEI. Add-on drugs: dihydropyridine calcium channel blockers (amlodipine) and thiazide-like diuretics are metabolically acceptable; beta-blockers when there is coronary disease or heart failure. 13. Non-drug measures: salt restriction (below 5 g salt/day; avoid salty ezay, pickles and processed food); moderate protein intake about 0.8 g/kg/day; diabetic diet rich in vegetables and whole grains, low in sugar and saturated fat; weight reduction if overweight; regular physical activity (about 150 minutes per week of brisk walking); no smoking and limited alcohol (doma and smoking cessation if applicable); avoid NSAIDs and unregulated herbal medicines; regular self-monitoring of glucose and BP; good adherence; foot care and yearly eye checks.', null, '[{"point": "12. Target in diabetes/ CKD with albuminuria lower: < 130/80 mmHg (vs < 140/90 for uncomplicated hypertension in many guidelines)", "marks": 2}, {"point": "12. Compelling indications: ACE inhibitors (renal and CV protection, reduce albuminuria) and ARBs (if ACEI cough); also CCBs/ thiazide-like as add-ons; beta-blockers if CAD", "marks": 3}, {"point": "13. Low-salt (< 5 g/day) diet, moderate protein (0.8 g/kg/day), diabetic diet low in saturated fat, weight control, 150 min/week exercise, stop smoking/ limit alcohol, avoid NSAIDs/ herbal nephrotoxins, foot and eye care, adherence/ self-monitoring", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2020-case1', 5, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 45-year-old security guard was found to be HIV positive through voluntary counselling. He was also found to have hepatitis B co-infection. He was initiated on Antiretroviral Therapy (ART) 6 months ago. He is on a fixed-dose combination tablet comprising of three antiretroviral agents (Tenofovir 300mg + Lamivudine 300mg + Dolutegravir 50mg).
He has come to the pharmacy for refill of medication after review by a physician. He looked healthy and has no new issues. His laboratory investigations revealed the following data (normal range in brackets):
Haemoglobin 15.5g/dL (13.0-18.0)
WBC 9.2 x 10^9/L (4.0 – 11 x 10^9)
Platelets 260 x 10^9/L (150 – 450 x 10^9)
Plasma sodium 142mmol/L (135 -145)
Plasma potassium 4.5mmol/L (3.5 – 4.5)
Plasma urea 6mmol/L (3.3 – 6)
Plasma creatinine 1.1mg/dL (0.8 – 1.4)
Plasma glucose (random) 131mg/dL (110 - 160)
Alkaline phosphatase 210IU/L (<140)
Alkaline aminotransferase 60IU/L (<59)
Bilirubin 62µmol/L (<59)
CD4 cell count 420 cells/mm3

1. What are the goals of ART in management of HIV? (2 marks)
2. Which class of the antiretroviral agents form the backbone of combination therapy? Describe how they are combined with other class of antiretroviral agents. (1+2 marks)
3. As per the latest National Guideline for Management of HIV in Adults and Children, initiation of treatment is recommended in all individuals with HIV regardless of CD4 cell count. What is the rationale behind “treat all policy”? (2 marks)
4. To which pharmacological category does lamivudine belong? Describe in brief its mechanism of action. (1+2 marks) (10 marks)', '1. Goals of ART: suppress HIV replication to an undetectable viral load for as long as possible; restore and preserve immune function (rise in CD4 count); reduce HIV-related illness, opportunistic infections and death; prevent transmission to partners and from mother to child (undetectable = untransmittable); prevent drug resistance; and improve quality of life. 2. The nucleoside/ nucleotide reverse transcriptase inhibitors (NRTIs) form the backbone: two NRTIs, e.g. tenofovir (TDF) + lamivudine (3TC) or emtricitabine, or abacavir + lamivudine, or zidovudine + lamivudine. The two NRTIs are combined with a third active drug from a different class: preferably an integrase strand transfer inhibitor (dolutegravir - as in this patient''s TLD), or a non-nucleoside reverse transcriptase inhibitor (efavirenz), or a ritonavir-boosted protease inhibitor (atazanavir/r, lopinavir/r, darunavir/r) in second line. Using three drugs from at least two classes attacks the virus at different steps and prevents resistance. 3. ''Treat all'' rationale: trials (START, TEMPRANO) showed that starting ART immediately, even at high CD4 counts, reduced serious AIDS and non-AIDS events and death; viral suppression prevents sexual transmission (HPTN 052 - treatment as prevention); early treatment limits immune damage and chronic inflammation; it simplifies programmes because CD4 testing is not needed before starting, and supports the 95-95-95 targets. 4. Lamivudine is a nucleoside reverse transcriptase inhibitor (NRTI), a cytidine analogue. It enters cells and is phosphorylated by cellular kinases to lamivudine triphosphate, which competes with natural deoxycytidine triphosphate for HIV reverse transcriptase. When incorporated into the growing viral DNA it ends the chain because it lacks a 3''-hydroxyl group, so viral DNA synthesis stops. It also inhibits the hepatitis B virus polymerase.', null, '[{"point": "1. Suppress viral load to undetectable, restore/ preserve immunity (CD4), reduce HIV-related illness and death, prevent transmission (U=U, PMTCT), prevent resistance, improve quality of life", "marks": 2}, {"point": "2. NRTIs (two NRTIs, e.g. TDF + 3TC/ FTC) form the backbone", "marks": 1}, {"point": "2. Combined with a third agent from another class: INSTI (dolutegravir - preferred), NNRTI (efavirenz) or boosted PI (atazanavir/r, lopinavir/r, darunavir/r)", "marks": 2}, {"point": "3. Earlier ART reduces illness and death (START, TEMPRANO trials), reduces transmission (treatment as prevention, HPTN 052), simplifies programmes, prevents immune damage and inflammation", "marks": 2}, {"point": "4. Nucleoside reverse transcriptase inhibitor (cytidine analogue)", "marks": 1}, {"point": "4. Phosphorylated intracellularly to lamivudine triphosphate; competes with dCTP, incorporated into viral DNA → chain termination (no 3''-OH); inhibits HIV reverse transcriptase and HBV polymerase", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2020-case2', 1, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 45-year-old security guard was found to be HIV positive through voluntary counselling. He was also found to have hepatitis B co-infection. He was initiated on Antiretroviral Therapy (ART) 6 months ago. He is on a fixed-dose combination tablet comprising of three antiretroviral agents (Tenofovir 300mg + Lamivudine 300mg + Dolutegravir 50mg).
He has come to the pharmacy for refill of medication after review by a physician. He looked healthy and has no new issues. His laboratory investigations revealed the following data (normal range in brackets):
Haemoglobin 15.5g/dL (13.0-18.0)
WBC 9.2 x 10^9/L (4.0 – 11 x 10^9)
Platelets 260 x 10^9/L (150 – 450 x 10^9)
Plasma sodium 142mmol/L (135 -145)
Plasma potassium 4.5mmol/L (3.5 – 4.5)
Plasma urea 6mmol/L (3.3 – 6)
Plasma creatinine 1.1mg/dL (0.8 – 1.4)
Plasma glucose (random) 131mg/dL (110 - 160)
Alkaline phosphatase 210IU/L (<140)
Alkaline aminotransferase 60IU/L (<59)
Bilirubin 62µmol/L (<59)
CD4 cell count 420 cells/mm3

5. Efavirenz has been replaced by dolutegravir in the fixed dose combination? What are the advantages of dolutegravir over efavirenz? (3 marks)
6. The patient also has Hepatitis B co-infection. Will he require a separate treatment for the co-infection? (2 marks)
7. Give the mechanism of action of dolutegravir. Enlist the adverse effects associated with it. (2+2 marks) (9 marks)', '5. Advantages of dolutegravir over efavirenz: a much higher genetic barrier to resistance and activity against NNRTI-resistant virus; faster and more durable viral suppression; better tolerability with fewer CNS and psychiatric effects (vivid dreams, dizziness, depression) and less rash; fewer drug interactions (efavirenz is a CYP inducer); small once-daily 50 mg dose that fits in a low-cost fixed-dose combination (TLD); and fewer treatment discontinuations - hence WHO made it the preferred first-line drug. 6. No separate treatment is needed: both tenofovir and lamivudine in his TLD tablet are active against hepatitis B, and tenofovir is a first-line HBV drug, so the ART regimen treats both infections. He must keep taking tenofovir-containing ART lifelong - stopping it can cause a severe hepatitis flare - and if ART is ever changed the new regimen must still contain tenofovir. Liver function and HBV markers should be monitored (his raised ALP, ALT and bilirubin need evaluation). 7. Dolutegravir is an integrase strand transfer inhibitor (INSTI). It binds the active site of HIV integrase, chelating the magnesium ions needed by the enzyme, and blocks the strand-transfer step that inserts viral DNA into the host chromosome, so the virus cannot establish infection in the cell. Adverse effects: insomnia and abnormal dreams, headache, dizziness, nausea and diarrhoea, weight gain, a small rise in serum creatinine (blocks tubular secretion via OCT2, not true kidney damage), rash/ hypersensitivity (rare), hepatotoxicity (more in hepatitis B/C co-infection), depression/ neuropsychiatric effects; an early signal of neural tube defects with use at conception was later found to be very small.', null, '[{"point": "5. Higher barrier to resistance, faster viral suppression, better tolerated (fewer CNS/ psychiatric effects, rash), fewer drug interactions, once daily low dose small pill, effective against NNRTI-resistant virus, low cost in FDC (TLD)", "marks": 3}, {"point": "6. No separate treatment needed: tenofovir and lamivudine in TLD are both active against HBV; must not stop them (risk of hepatitis flare); monitor LFTs; avoid 3TC-only HBV activity (resistance)", "marks": 2}, {"point": "7. MOA: integrase strand transfer inhibitor - binds the integrase active site (chelates Mg2+), blocks insertion of viral DNA into host genome", "marks": 2}, {"point": "7. ADRs: insomnia, headache, dizziness, weight gain, GI upset, raised creatinine (OCT2 inhibition, not true renal damage), hypersensitivity/ rash (rare), hepatotoxicity, neuropsychiatric effects; neural tube defect concern (later not confirmed)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2020-case2', 2, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 45-year-old security guard was found to be HIV positive through voluntary counselling. He was also found to have hepatitis B co-infection. He was initiated on Antiretroviral Therapy (ART) 6 months ago. He is on a fixed-dose combination tablet comprising of three antiretroviral agents (Tenofovir 300mg + Lamivudine 300mg + Dolutegravir 50mg).
He has come to the pharmacy for refill of medication after review by a physician. He looked healthy and has no new issues. His laboratory investigations revealed the following data (normal range in brackets):
Haemoglobin 15.5g/dL (13.0-18.0)
WBC 9.2 x 10^9/L (4.0 – 11 x 10^9)
Platelets 260 x 10^9/L (150 – 450 x 10^9)
Plasma sodium 142mmol/L (135 -145)
Plasma potassium 4.5mmol/L (3.5 – 4.5)
Plasma urea 6mmol/L (3.3 – 6)
Plasma creatinine 1.1mg/dL (0.8 – 1.4)
Plasma glucose (random) 131mg/dL (110 - 160)
Alkaline phosphatase 210IU/L (<140)
Alkaline aminotransferase 60IU/L (<59)
Bilirubin 62µmol/L (<59)
CD4 cell count 420 cells/mm3

8. What are the scenarios in which the use of NRTIs should be discontinued? Which are the other antiretroviral agents that can be used in such scenario? (3+2 marks)
9. What is purpose of pharmacokinetic boosting of Protease Inhibitors? (2 marks)
10. Discuss the drug interaction issues associated with each category of antiretrovirals? (5 marks) (12 marks)', '8. NRTIs should be stopped or switched when: serious toxicity occurs - symptomatic lactic acidosis or hepatic steatosis; severe anaemia or neutropenia with zidovudine; kidney impairment, Fanconi syndrome or bone loss with tenofovir disoproxil (eGFR below about 50 mL/min); abacavir hypersensitivity reaction (never rechallenge; screen HLA-B*5701); peripheral neuropathy or pancreatitis with older NRTIs (stavudine, didanosine); or when treatment fails with extensive NRTI resistance. Options: switch to a safer NRTI (e.g. TAF, abacavir) or use an NRTI-sparing regimen - integrase inhibitors (dolutegravir, raltegravir), ritonavir-boosted protease inhibitors (darunavir/r, lopinavir/r, atazanavir/r), NNRTIs (efavirenz, rilpivirine, etravirine), or entry/ fusion inhibitors (maraviroc, enfuvirtide) in specialist care (e.g. dolutegravir + darunavir/r). 9. Pharmacokinetic boosting: a low dose of ritonavir (or cobicistat) strongly inhibits CYP3A4 and P-glycoprotein, so the partner protease inhibitor is metabolised more slowly; this raises its peak and trough levels and prolongs its half-life, allowing a lower dose and once- or twice-daily dosing, fewer pills, better adherence and less chance of resistance. 10. Drug interactions: NRTIs are not metabolised by CYP450, so they have few metabolic interactions; tenofovir adds nephrotoxicity with aminoglycosides, NSAIDs, amphotericin; zidovudine adds bone-marrow suppression with ganciclovir, cotrimoxazole, chemotherapy. NNRTIs (efavirenz, nevirapine) induce CYP3A4/ 2B6, lowering levels of hormonal contraceptives (implants), methadone, artemether-lumefantrine and some antifungals; rifampicin lowers nevirapine levels. Protease inhibitors, especially boosted, are strong CYP3A4 inhibitors - they raise levels of simvastatin/ lovastatin (contraindicated), midazolam, ergotamine, some antiarrhythmics and steroids (inhaled fluticasone - Cushing''s), while rifampicin markedly lowers PI levels (contraindicated); atazanavir needs stomach acid (avoid PPIs). Integrase inhibitors: chelation with polyvalent cations (antacids, iron, calcium, zinc) - give dolutegravir 2 hours before or 6 hours after; rifampicin requires dolutegravir 50 mg twice daily; dolutegravir increases metformin levels (limit metformin dose); carbamazepine and phenytoin lower INSTI levels.', null, '[{"point": "8. Stop/ switch NRTI in: severe toxicity - lactic acidosis/ hepatic steatosis, severe anaemia/ neutropenia (zidovudine), renal impairment/ Fanconi (tenofovir), abacavir hypersensitivity (HLA-B*5701), peripheral neuropathy/ pancreatitis (stavudine, didanosine); treatment failure with NRTI resistance", "marks": 3}, {"point": "8. Alternatives: switch to another NRTI or NRTI-sparing regimens - INSTI (dolutegravir, raltegravir), boosted PI (darunavir/r, lopinavir/r), NNRTI (efavirenz, rilpivirine, etravirine), entry inhibitors (maraviroc, enfuvirtide)", "marks": 2}, {"point": "9. Low-dose ritonavir/ cobicistat inhibits CYP3A4 (and P-gp) → raises PI levels and half-life, allows lower dose/ less frequent dosing, reduces pill burden and resistance", "marks": 2}, {"point": "10. NRTIs: few CYP interactions; renal - tenofovir with nephrotoxic drugs; zidovudine with myelosuppressive drugs/ ganciclovir; NNRTIs: CYP3A4 inducers (efavirenz, nevirapine) lower levels of hormonal contraceptives, methadone, antimalarials; rifampicin lowers their levels", "marks": 2}, {"point": "10. PIs (boosted): strong CYP3A4 inhibitors - raise statins (simvastatin contraindicated), midazolam, ergots; rifampicin contraindicated; INSTIs: chelation with polyvalent cations (antacids, iron, calcium - space doses), rifampicin needs dolutegravir 50 mg twice daily, dolutegravir raises metformin levels", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2020-case2', 3, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 45-year-old security guard was found to be HIV positive through voluntary counselling. He was also found to have hepatitis B co-infection. He was initiated on Antiretroviral Therapy (ART) 6 months ago. He is on a fixed-dose combination tablet comprising of three antiretroviral agents (Tenofovir 300mg + Lamivudine 300mg + Dolutegravir 50mg).
He has come to the pharmacy for refill of medication after review by a physician. He looked healthy and has no new issues. His laboratory investigations revealed the following data (normal range in brackets):
Haemoglobin 15.5g/dL (13.0-18.0)
WBC 9.2 x 10^9/L (4.0 – 11 x 10^9)
Platelets 260 x 10^9/L (150 – 450 x 10^9)
Plasma sodium 142mmol/L (135 -145)
Plasma potassium 4.5mmol/L (3.5 – 4.5)
Plasma urea 6mmol/L (3.3 – 6)
Plasma creatinine 1.1mg/dL (0.8 – 1.4)
Plasma glucose (random) 131mg/dL (110 - 160)
Alkaline phosphatase 210IU/L (<140)
Alkaline aminotransferase 60IU/L (<59)
Bilirubin 62µmol/L (<59)
CD4 cell count 420 cells/mm3

11. What do you understand by the term opportunistic infection? What does opportunistic infection in patients with HIV indicate? (2+3 marks)
12. What is the level of CD4 count below which prophylaxis for Pneumocystis jerovici pneumonia (PCP) is initiated? Name the drug recommended for PCP prophlylaxis and give its dosage regime. (2+3 marks) (10 marks)', '11. An opportunistic infection (OI) is an infection caused by organisms that seldom cause disease in people with normal immunity but take the ''opportunity'' to cause disease, often severe, when the immune system is weakened - for example Pneumocystis jirovecii pneumonia, tuberculosis, cryptococcal meningitis, oesophageal candidiasis, cerebral toxoplasmosis, CMV retinitis and Mycobacterium avium complex. In a person with HIV, an OI indicates significant immunosuppression (low CD4 count, WHO clinical stage 3 or 4; many OIs are AIDS-defining). It may mean late diagnosis of HIV, or, in someone on ART, treatment failure from poor adherence, drug resistance or interactions, or immune reconstitution (IRIS) soon after starting ART. It calls for treatment of the OI, prophylaxis against others, starting ART (timed correctly, e.g. delayed in cryptococcal/ TB meningitis) or checking viral load and adherence and switching regimen. 12. PCP prophylaxis is started when the CD4 count is below 200 cells/mm3 (or with WHO stage 3/4 disease; WHO and many national programmes in resource-limited settings give cotrimoxazole at CD4 of 350 or less). The drug is cotrimoxazole (trimethoprim + sulfamethoxazole): adults 960 mg (160/800 mg, one double-strength tablet) orally once daily; children dosed by weight (about 4-5 mg/kg trimethoprim once daily). It also protects against toxoplasmosis and some bacterial infections. Continue until the CD4 count stays above 200 (or 350 per programme) for at least 3-6 months on effective ART. Alternative in sulfa allergy: dapsone 100 mg daily.', null, '[{"point": "11. Infection by organisms that rarely cause disease in healthy people but do so when immunity is weakened (e.g. PCP, TB, cryptococcal meningitis, candidiasis, toxoplasmosis, CMV)", "marks": 2}, {"point": "11. Indicates advanced immunosuppression (low CD4, WHO stage 3/4 - AIDS-defining), late diagnosis or treatment failure/ poor adherence/ resistance; need for OI treatment, prophylaxis, ART start/ switch, viral load test", "marks": 3}, {"point": "12. CD4 < 200 cells/mm3 (or WHO stage 3/4; many programmes use CD4 ≤ 350)", "marks": 2}, {"point": "12. Cotrimoxazole (trimethoprim-sulfamethoxazole) 960 mg (one DS tablet) once daily (adult); child dosing by weight; continue until CD4 > 200 (or >350) on ART for ≥ 6 months; alternative dapsone 100 mg daily", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "flag", "issues": ["Uncertain: a fact in this answer could not be confirmed from a reliable source; the subject expert must check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2020-case2', 4, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A 45-year-old security guard was found to be HIV positive through voluntary counselling. He was also found to have hepatitis B co-infection. He was initiated on Antiretroviral Therapy (ART) 6 months ago. He is on a fixed-dose combination tablet comprising of three antiretroviral agents (Tenofovir 300mg + Lamivudine 300mg + Dolutegravir 50mg).
He has come to the pharmacy for refill of medication after review by a physician. He looked healthy and has no new issues. His laboratory investigations revealed the following data (normal range in brackets):
Haemoglobin 15.5g/dL (13.0-18.0)
WBC 9.2 x 10^9/L (4.0 – 11 x 10^9)
Platelets 260 x 10^9/L (150 – 450 x 10^9)
Plasma sodium 142mmol/L (135 -145)
Plasma potassium 4.5mmol/L (3.5 – 4.5)
Plasma urea 6mmol/L (3.3 – 6)
Plasma creatinine 1.1mg/dL (0.8 – 1.4)
Plasma glucose (random) 131mg/dL (110 - 160)
Alkaline phosphatase 210IU/L (<140)
Alkaline aminotransferase 60IU/L (<59)
Bilirubin 62µmol/L (<59)
CD4 cell count 420 cells/mm3

13. “Immune Reconstitution Inflammatory Syndrome (IRIS) is seen in some patients after initiation of ART”. Who are the patients most likely to experience IRIS? Why is patient education on IRIS important in ensuring medication adherence? (2+3 marks)
14. Enlist the advantages of fixed-dose combinations over single formulation oral dosage forms. (4 marks) (9 marks)', '13. IRIS is most likely in patients who start ART with a very low CD4 count (below 50-100 cells/mm3) and high viral load, especially those with an active, subclinical or recently treated opportunistic infection such as tuberculosis, cryptococcal meningitis, CMV or MAC, and those who have a rapid rise in CD4 and fall in viral load after ART is started (usually within the first 2-12 weeks). Education matters because IRIS makes the patient feel worse (fever, swollen lymph nodes, worsening of the old infection) just after starting ART; without explanation, patients may believe the medicine is harmful and stop it, losing the benefit and risking resistance. Explaining beforehand that IRIS is a sign the immune system is recovering, that it is usually temporary and can be treated (anti-inflammatories, steroids, OI treatment) without stopping ART, and that they should report symptoms early, builds trust and keeps them adherent. 14. Advantages of fixed-dose combinations: fewer tablets and once-daily dosing - simpler regimen and better adherence; the drugs cannot be taken selectively, preventing functional monotherapy and resistance; simpler prescribing, dispensing and fewer errors; easier procurement, storage and stock management with fewer products; often lower cost and less packaging; and easier for patients to carry and store.', null, '[{"point": "13. High-risk: very low CD4 (< 50-100), high viral load, untreated or recently treated OI (TB, cryptococcus, CMV) when ART starts, rapid CD4 rise/ viral fall", "marks": 2}, {"point": "13. Education: patients may think ART is making them worse and stop it; explain that symptoms reflect immune recovery, are temporary and treatable, to continue ART and report early; improves trust and adherence", "marks": 3}, {"point": "14. Fewer pills/ simpler regimen → better adherence; prevents selective non-adherence/ monotherapy and resistance; easier supply chain and storage; lower cost; fewer dispensing errors", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Pharmacy", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-pharm2020-case2', 5, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which oral retinoid used for severe nodular acne is a potent teratogen and needs a pregnancy prevention programme?', null, 'Oral isotretinoin causes severe birth defects; women of child-bearing age need pregnancy tests and contraception during and 1 month after treatment.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Isotretinoin', true, 1), ('B', 'Clindamycin', false, 2), ('C', 'Benzoyl peroxide', false, 3), ('D', 'Minoxidil', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A concentrated suspension whose viscosity INCREASES as the rate of shear increases shows which type of flow?', null, 'Dilatant (shear-thickening) systems, e.g. suspensions with over about 50% deflocculated solids, become more viscous under stress.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Newtonian flow', false, 1), ('B', 'Dilatant flow', true, 2), ('C', 'Pseudoplastic flow', false, 3), ('D', 'Plastic flow', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Calcium carbonate supplements are best absorbed when taken', null, 'Calcium carbonate needs gastric acid for dissolution, so take it with food; separate it from iron, and acid suppression reduces its absorption (calcium citrate is preferred then).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'pharmacy'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Pharmacy): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'pharmacy'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'at the same time as an iron tablet', false, 1), ('B', 'together with a proton pump inhibitor', false, 2), ('C', 'on an empty stomach at bedtime', false, 3), ('D', 'with meals', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
update public.questions set flagged = true, flag_note = 'Uncertain fact: the subject expert must check the answer before publishing.' where id in (select id from me_q where key in ('M29', 'C2Q4'));
insert into public.question_appearances (question_id, year, note) select q.id, 2020, 'Also asked in BCSE 2020 Main Examination, Technical Paper III, Pharmacy (2020 MCQ 7)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2022' and strpos(q.stem, 'Among the calcium supplements listed below, which possess is the highest concentration') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2020, 'Also asked in BCSE 2020 Main Examination, Technical Paper III, Pharmacy (2020 short answer 4)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'pharmacy') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'Describe any three methods used in the quality testing of tablets.') > 0 on conflict do nothing;
commit;
